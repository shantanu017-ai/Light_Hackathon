import 'dart:async';
import 'dart:convert';
import 'dart:math';

import 'package:codex_01_client/codex_01_client.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Persisted offline-first local store so RestoreCrew works completely offline
/// on Android, iOS, Windows, and Chrome Web when no Serverpod server is reachable.
class LocalOfflineStore {
  LocalOfflineStore._();

  static final LocalOfflineStore instance = LocalOfflineStore._();

  static const _offlineModeKey = 'restore_crew_offline_mode';
  static const _accountsKey = 'restore_crew_offline_accounts';
  static const _currentEmailKey = 'restore_crew_offline_current_email';
  static const _roomsKey = 'restore_crew_offline_rooms';
  static const _codeAlphabet = 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789';

  final _random = Random.secure();
  final Map<String, StreamController<RoomSnapshot>> _controllers = {};
  final Map<String, List<String>> _eventsByCode = {};

  bool _isOfflineMode = false;
  String? _currentEmail;

  bool get isOfflineMode => _isOfflineMode;
  bool get isSignedIn => _currentEmail != null && _currentEmail!.isNotEmpty;

  /// Loads saved offline mode flag and signed-in offline user on app startup.
  Future<void> initialize() async {
    final prefs = await SharedPreferences.getInstance();
    _isOfflineMode = prefs.getBool(_offlineModeKey) ?? false;
    _currentEmail = prefs.getString(_currentEmailKey);
    await _ensureSeedMission(prefs);
  }

  /// Persists whether the app is operating in offline on-device mode.
  Future<void> setOfflineMode(bool enabled) async {
    _isOfflineMode = enabled;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_offlineModeKey, enabled);
    await _ensureSeedMission(prefs);
  }

  /// Registers an account in local device storage.
  Future<CrewProfile> register({
    required String fullName,
    required String email,
    required String password,
    required String bioRole,
  }) async {
    final cleanName = fullName.trim();
    final cleanEmail = email.trim().toLowerCase();
    final cleanRole = bioRole.trim().isEmpty ? 'Volunteer' : bioRole.trim();

    if (cleanName.isEmpty) {
      throw RestoreException(message: 'Full name cannot be empty.');
    }
    if (!cleanEmail.contains('@') ||
        !cleanEmail.contains('.') ||
        cleanEmail.length < 5) {
      throw RestoreException(message: 'Please enter a valid email address.');
    }
    if (password.length < 6) {
      throw RestoreException(
        message: 'Password must be at least 6 characters long.',
      );
    }

    final prefs = await SharedPreferences.getInstance();
    final accounts = _readAccounts(prefs);
    if (accounts.any((a) => a['email'] == cleanEmail)) {
      throw RestoreException(
        message:
            'An offline account for $cleanEmail already exists. Log in instead.',
      );
    }

    final now = DateTime.now().toUtc();
    accounts.add({
      'email': cleanEmail,
      'fullName': cleanName,
      'bioRole': cleanRole,
      'password': password,
      'createdAt': now.toIso8601String(),
    });
    await prefs.setString(_accountsKey, jsonEncode(accounts));

    return CrewProfile(
      email: cleanEmail,
      fullName: cleanName,
      bioRole: cleanRole,
      missionsJoined: 0,
      tasksCompleted: 0,
      totalImpact: 0,
      joinedAt: now,
    );
  }

  /// Logs in against local device storage.
  Future<void> login({
    required String email,
    required String password,
  }) async {
    final cleanEmail = email.trim().toLowerCase();
    if (cleanEmail.isEmpty || password.isEmpty) {
      throw RestoreException(
        message: 'Enter your registered email and password.',
      );
    }
    final prefs = await SharedPreferences.getInstance();
    final accounts = _readAccounts(prefs);
    final match = accounts.cast<Map<String, dynamic>?>().firstWhere(
      (a) => a?['email'] == cleanEmail,
      orElse: () => null,
    );
    if (match == null) {
      throw RestoreException(
        message: 'No offline account for $cleanEmail. Tap Register first.',
      );
    }
    if (match['password'] != password) {
      throw RestoreException(message: 'Incorrect password. Please try again.');
    }
    _currentEmail = cleanEmail;
    await prefs.setString(_currentEmailKey, cleanEmail);
  }

  Future<void> logout() async {
    _currentEmail = null;
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_currentEmailKey);
  }

  Future<CrewProfile> getMyProfile() async {
    final prefs = await SharedPreferences.getInstance();
    final account = _requireCurrentAccount(prefs);
    return _buildProfile(prefs, account);
  }

  Future<CrewProfile> updateProfile({
    required String fullName,
    required String bioRole,
  }) async {
    final cleanName = fullName.trim();
    if (cleanName.isEmpty) {
      throw RestoreException(message: 'Full name cannot be empty.');
    }
    final cleanRole = bioRole.trim().isEmpty ? 'Volunteer' : bioRole.trim();

    final prefs = await SharedPreferences.getInstance();
    final accounts = _readAccounts(prefs);
    final idx = accounts.indexWhere((a) => a['email'] == _currentEmail);
    if (idx < 0) {
      throw RestoreException(message: 'Please log in again.');
    }
    accounts[idx]['fullName'] = cleanName;
    accounts[idx]['bioRole'] = cleanRole;
    await prefs.setString(_accountsKey, jsonEncode(accounts));
    return _buildProfile(prefs, accounts[idx]);
  }

  Future<List<MissionSummary>> listActiveMissions() async {
    final prefs = await SharedPreferences.getInstance();
    await _ensureSeedMission(prefs);
    final snapshots = _readSnapshots(prefs);
    final sorted = snapshots.values.toList()
      ..sort((a, b) => b.room.createdAt.compareTo(a.room.createdAt));

    return sorted.map((snap) {
      final done = snap.tasks
          .where((t) => t.status == TaskStatus.completed)
          .length;
      return MissionSummary(
        room: snap.room,
        participantCount: snap.participants.length,
        completedTaskCount: done,
        totalTaskCount: snap.tasks.length,
      );
    }).toList();
  }

  Future<RoomSnapshot> createRoom({
    required String title,
    required String locationName,
    String? hostNickname,
  }) async {
    final cleanTitle = title.trim();
    final cleanLocation = locationName.trim();
    if (cleanTitle.isEmpty) {
      throw RestoreException(message: 'Mission title cannot be empty.');
    }
    if (cleanLocation.isEmpty) {
      throw RestoreException(message: 'Location cannot be empty.');
    }

    final prefs = await SharedPreferences.getInstance();
    final account = _requireCurrentAccount(prefs);
    final hostName = (hostNickname != null && hostNickname.trim().isNotEmpty)
        ? hostNickname.trim()
        : (account['fullName'] as String);

    final snapshots = _readSnapshots(prefs);
    String joinCode;
    do {
      joinCode = List.generate(
        5,
        (_) => _codeAlphabet[_random.nextInt(_codeAlphabet.length)],
      ).join();
    } while (snapshots.containsKey(joinCode));

    final now = DateTime.now().toUtc();
    final roomId = snapshots.length + 10;
    final room = MissionRoom(
      id: roomId,
      joinCode: joinCode,
      title: cleanTitle,
      locationName: cleanLocation,
      hostNickname: hostName,
      status: MissionStatus.waiting,
      createdAt: now,
    );

    final snapshot = RoomSnapshot(
      room: room,
      participants: [
        Participant(
          id: 1,
          roomId: roomId,
          nickname: hostName,
          isHost: true,
          tasksCompleted: 0,
          totalImpact: 0,
          joinedAt: now,
        ),
      ],
      tasks: _starterTasks(roomId, now),
      lastActivity: '$hostName created "$cleanTitle" (offline)',
      recentEvents: _recordEvent(
        joinCode,
        '$hostName created "$cleanTitle" (offline)',
      ),
    );

    snapshots[joinCode] = snapshot;
    await _saveSnapshots(prefs, snapshots);
    _emit(snapshot);
    return snapshot;
  }

  Future<RoomSnapshot> joinRoom({
    required String joinCode,
    String? nickname,
  }) async {
    final code = joinCode.trim().toUpperCase();
    if (code.isEmpty) {
      throw RestoreException(message: 'Please enter a room code.');
    }
    final prefs = await SharedPreferences.getInstance();
    await _ensureSeedMission(prefs);
    final account = _requireCurrentAccount(prefs);
    final cleanName = (nickname != null && nickname.trim().isNotEmpty)
        ? nickname.trim()
        : (account['fullName'] as String);

    final snapshots = _readSnapshots(prefs);
    final existing = snapshots[code];
    if (existing == null) {
      throw RestoreException(message: 'No offline mission found for "$code".');
    }

    final alreadyIn = existing.participants.any(
      (p) => p.nickname.trim().toLowerCase() == cleanName.toLowerCase(),
    );
    if (alreadyIn) return existing;

    if (existing.room.status == MissionStatus.ended) {
      throw RestoreException(message: 'Mission $code has already ended.');
    }

    final updated = existing.copyWith(
      participants: [
        ...existing.participants,
        Participant(
          id: existing.participants.length + 1,
          roomId: existing.room.id ?? 1,
          nickname: cleanName,
          isHost: false,
          tasksCompleted: 0,
          totalImpact: 0,
          joinedAt: DateTime.now().toUtc(),
        ),
      ],
      lastActivity: '$cleanName joined the crew',
      recentEvents: _recordEvent(code, '$cleanName joined the crew'),
    );
    snapshots[code] = updated;
    await _saveSnapshots(prefs, snapshots);
    _emit(updated);
    return updated;
  }

  Future<RoomSnapshot> startMission({
    required String joinCode,
    required String actorNickname,
  }) async {
    return _updateRoom(joinCode, (snap) {
      _requireHost(snap.room, actorNickname);
      if (snap.room.status == MissionStatus.ended) {
        throw RestoreException(message: 'This mission has already ended.');
      }
      return snap.copyWith(
        room: snap.room.copyWith(status: MissionStatus.live),
        lastActivity: '${snap.room.hostNickname} started the live blitz!',
        recentEvents: _recordEvent(
          snap.room.joinCode,
          '${snap.room.hostNickname} started the live blitz!',
        ),
      );
    });
  }

  Future<RoomSnapshot> endMission({
    required String joinCode,
    required String actorNickname,
  }) async {
    return _updateRoom(joinCode, (snap) {
      _requireHost(snap.room, actorNickname);
      return snap.copyWith(
        room: snap.room.copyWith(
          status: MissionStatus.ended,
          endedAt: DateTime.now().toUtc(),
        ),
        lastActivity: '${snap.room.hostNickname} wrapped up the mission!',
        recentEvents: _recordEvent(
          snap.room.joinCode,
          '${snap.room.hostNickname} wrapped up the mission!',
        ),
      );
    });
  }

  Future<RoomSnapshot> addTask({
    required String joinCode,
    required String actorNickname,
    required String zoneName,
    required String title,
    required String description,
    required TaskCategory category,
    required int targetCount,
    required String unit,
  }) async {
    return _updateRoom(joinCode, (snap) {
      _requireHost(snap.room, actorNickname);
      if (snap.room.status == MissionStatus.ended) {
        throw RestoreException(
          message: 'Cannot add tasks after the mission has ended.',
        );
      }
      final nextId =
          snap.tasks.fold<int>(0, (maxId, t) => max(maxId, t.id ?? 0)) + 1;
      final newTask = ConservationTask(
        id: nextId,
        roomId: snap.room.id ?? 1,
        zoneName: zoneName.trim(),
        title: title.trim(),
        description: description.trim(),
        category: category,
        targetCount: targetCount,
        completedCount: 0,
        unit: unit.trim(),
        status: TaskStatus.open,
        updatedAt: DateTime.now().toUtc(),
      );
      return snap.copyWith(
        tasks: [...snap.tasks, newTask],
        lastActivity: 'New task added in ${newTask.zoneName}: ${newTask.title}',
        recentEvents: _recordEvent(
          snap.room.joinCode,
          'New task added in ${newTask.zoneName}: ${newTask.title}',
        ),
      );
    });
  }

  Future<RoomSnapshot> deleteTask({
    required String joinCode,
    required int taskId,
    required String actorNickname,
  }) async {
    return _updateRoom(joinCode, (snap) {
      _requireHost(snap.room, actorNickname);
      final target = snap.tasks.firstWhere(
        (t) => t.id == taskId,
        orElse: () => throw RestoreException(message: 'Task not found.'),
      );
      if (target.status == TaskStatus.completed) {
        throw RestoreException(
          message: 'Completed tasks are kept in the impact log.',
        );
      }
      return snap.copyWith(
        tasks: snap.tasks.where((t) => t.id != taskId).toList(),
        lastActivity: '${snap.room.hostNickname} removed "${target.title}"',
        recentEvents: _recordEvent(
          snap.room.joinCode,
          '${snap.room.hostNickname} removed "${target.title}"',
        ),
      );
    });
  }

  Future<RoomSnapshot> claimTask({
    required String joinCode,
    required int taskId,
    required String nickname,
  }) async {
    return _updateRoom(joinCode, (snap) {
      _requireLive(snap.room);
      final updatedTasks = snap.tasks.map((t) {
        if (t.id != taskId) return t;
        if (t.status == TaskStatus.completed) {
          throw RestoreException(message: 'This task is already completed.');
        }
        return t.copyWith(
          status: TaskStatus.claimed,
          claimedByNickname: nickname,
          updatedAt: DateTime.now().toUtc(),
        );
      }).toList();
      final task = updatedTasks.firstWhere((t) => t.id == taskId);
      return snap.copyWith(
        tasks: updatedTasks,
        lastActivity: '$nickname claimed "${task.title}"',
        recentEvents: _recordEvent(
          snap.room.joinCode,
          '$nickname claimed "${task.title}"',
        ),
      );
    });
  }

  Future<RoomSnapshot> releaseTask({
    required String joinCode,
    required int taskId,
    required String nickname,
  }) async {
    return _updateRoom(joinCode, (snap) {
      _requireLive(snap.room);
      final updatedTasks = snap.tasks.map((t) {
        if (t.id != taskId) return t;
        return t.copyWith(
          status: TaskStatus.open,
          claimedByNickname: null,
          updatedAt: DateTime.now().toUtc(),
        );
      }).toList();
      final task = updatedTasks.firstWhere((t) => t.id == taskId);
      return snap.copyWith(
        tasks: updatedTasks,
        lastActivity: '$nickname reopened "${task.title}"',
        recentEvents: _recordEvent(
          snap.room.joinCode,
          '$nickname reopened "${task.title}"',
        ),
      );
    });
  }

  Future<RoomSnapshot> completeTask({
    required String joinCode,
    required int taskId,
    required String nickname,
    required int impactAmount,
    String? completionNote,
  }) async {
    if (impactAmount <= 0) {
      throw RestoreException(message: 'Impact amount must be at least 1.');
    }
    return _updateRoom(joinCode, (snap) {
      _requireLive(snap.room);
      final note = completionNote?.trim();
      late ConservationTask completed;
      final updatedTasks = snap.tasks.map((t) {
        if (t.id != taskId) return t;
        if (t.status == TaskStatus.completed) {
          throw RestoreException(message: 'This task is already completed.');
        }
        completed = t.copyWith(
          status: TaskStatus.completed,
          completedCount: impactAmount,
          claimedByNickname: t.claimedByNickname ?? nickname,
          completedByNickname: nickname,
          completionNote: (note != null && note.isNotEmpty) ? note : null,
          updatedAt: DateTime.now().toUtc(),
        );
        return completed;
      }).toList();

      final updatedParticipants = snap.participants.map((p) {
        if (p.nickname.trim().toLowerCase() != nickname.trim().toLowerCase()) {
          return p;
        }
        return p.copyWith(
          tasksCompleted: p.tasksCompleted + 1,
          totalImpact: p.totalImpact + impactAmount,
        );
      }).toList()..sort((a, b) => b.totalImpact.compareTo(a.totalImpact));

      final activity =
          '$nickname completed "${completed.title}" (+$impactAmount ${completed.unit})';
      return snap.copyWith(
        tasks: updatedTasks,
        participants: updatedParticipants,
        lastActivity: activity,
        recentEvents: _recordEvent(snap.room.joinCode, activity),
      );
    });
  }

  Stream<RoomSnapshot> watchRoom(String joinCode) async* {
    final code = joinCode.trim().toUpperCase();
    final prefs = await SharedPreferences.getInstance();
    await _ensureSeedMission(prefs);
    final snapshots = _readSnapshots(prefs);
    final initial = snapshots[code];
    if (initial == null) {
      throw RestoreException(message: 'Offline mission "$code" not found.');
    }
    yield initial;

    final controller = _controllers.putIfAbsent(
      code,
      () => StreamController<RoomSnapshot>.broadcast(),
    );
    yield* controller.stream;
  }

  Future<RoomSnapshot> _updateRoom(
    String joinCode,
    RoomSnapshot Function(RoomSnapshot current) updater,
  ) async {
    final code = joinCode.trim().toUpperCase();
    final prefs = await SharedPreferences.getInstance();
    final snapshots = _readSnapshots(prefs);
    final current = snapshots[code];
    if (current == null) {
      throw RestoreException(message: 'Offline mission "$code" not found.');
    }
    final next = updater(current);
    snapshots[code] = next;
    await _saveSnapshots(prefs, snapshots);
    _emit(next);
    return next;
  }

  void _emit(RoomSnapshot snapshot) {
    final code = snapshot.room.joinCode.toUpperCase();
    _controllers[code]?.add(snapshot);
  }

  List<String> _recordEvent(String joinCode, String event) {
    final list = _eventsByCode.putIfAbsent(joinCode, () => <String>[]);
    list.insert(0, event);
    if (list.length > 12) list.removeRange(12, list.length);
    return List<String>.from(list);
  }

  void _requireHost(MissionRoom room, String actorNickname) {
    if (room.hostNickname.trim().toLowerCase() !=
        actorNickname.trim().toLowerCase()) {
      throw RestoreException(
        message: 'Only the mission host (${room.hostNickname}) can do that.',
      );
    }
  }

  void _requireLive(MissionRoom room) {
    if (room.status == MissionStatus.waiting) {
      throw RestoreException(
        message: 'Waiting for ${room.hostNickname} to start the live mission.',
      );
    }
    if (room.status == MissionStatus.ended) {
      throw RestoreException(message: 'This mission has already ended.');
    }
  }

  Map<String, dynamic> _requireCurrentAccount(SharedPreferences prefs) {
    final accounts = _readAccounts(prefs);
    final match = accounts.cast<Map<String, dynamic>?>().firstWhere(
      (a) => a?['email'] == _currentEmail,
      orElse: () => null,
    );
    if (match == null) {
      throw RestoreException(message: 'Please log in to continue.');
    }
    return match;
  }

  CrewProfile _buildProfile(
    SharedPreferences prefs,
    Map<String, dynamic> account,
  ) {
    final target = (account['fullName'] as String).trim().toLowerCase();
    final snapshots = _readSnapshots(prefs);
    var missionsJoined = 0;
    var tasksCompleted = 0;
    var totalImpact = 0;
    for (final snap in snapshots.values) {
      for (final p in snap.participants) {
        if (p.nickname.trim().toLowerCase() == target) {
          missionsJoined++;
          tasksCompleted += p.tasksCompleted;
          totalImpact += p.totalImpact;
        }
      }
    }
    return CrewProfile(
      email: account['email'] as String,
      fullName: account['fullName'] as String,
      bioRole: account['bioRole'] as String,
      missionsJoined: missionsJoined,
      tasksCompleted: tasksCompleted,
      totalImpact: totalImpact,
      joinedAt: DateTime.parse(account['createdAt'] as String),
    );
  }

  List<Map<String, dynamic>> _readAccounts(SharedPreferences prefs) {
    final raw = prefs.getString(_accountsKey);
    if (raw == null || raw.isEmpty) return [];
    final list = jsonDecode(raw) as List<dynamic>;
    return list.cast<Map<String, dynamic>>();
  }

  Map<String, RoomSnapshot> _readSnapshots(SharedPreferences prefs) {
    final raw = prefs.getString(_roomsKey);
    if (raw == null || raw.isEmpty) return {};
    final decoded = jsonDecode(raw) as Map<String, dynamic>;
    return decoded.map(
      (k, v) => MapEntry(k, RoomSnapshot.fromJson(v as Map<String, dynamic>)),
    );
  }

  Future<void> _saveSnapshots(
    SharedPreferences prefs,
    Map<String, RoomSnapshot> snapshots,
  ) async {
    final encoded = snapshots.map((k, v) => MapEntry(k, v.toJson()));
    await prefs.setString(_roomsKey, jsonEncode(encoded));
  }

  Future<void> _ensureSeedMission(SharedPreferences prefs) async {
    final snapshots = _readSnapshots(prefs);
    if (snapshots.isNotEmpty) return;

    final now = DateTime.now().toUtc();
    const code = 'LOCAL';
    final room = MissionRoom(
      id: 1,
      joinCode: code,
      title: 'Park Conservation Offline Demo',
      locationName: 'North Sapling Grove & Lakeside',
      hostNickname: 'Maya (Demo)',
      status: MissionStatus.live,
      createdAt: now,
    );
    snapshots[code] = RoomSnapshot(
      room: room,
      participants: [
        Participant(
          id: 1,
          roomId: 1,
          nickname: 'Maya (Demo)',
          isHost: true,
          tasksCompleted: 1,
          totalImpact: 12,
          joinedAt: now,
        ),
      ],
      tasks: _starterTasks(1, now),
      lastActivity:
          'Offline demo mission ready — claim a zone or host your own!',
      recentEvents: [
        'Offline demo mission ready — claim a zone or host your own!',
      ],
    );
    await _saveSnapshots(prefs, snapshots);
  }

  List<ConservationTask> _starterTasks(int roomId, DateTime now) => [
    ConservationTask(
      id: 1,
      roomId: roomId,
      zoneName: 'Zone A · North Sapling Grove',
      title: 'Water & mulch young native saplings',
      description:
          'Give 2L of water per sapling and clear weeds around the root ring.',
      category: TaskCategory.waterSaplings,
      targetCount: 15,
      completedCount: 0,
      unit: 'saplings',
      status: TaskStatus.open,
      updatedAt: now,
    ),
    ConservationTask(
      id: 2,
      roomId: roomId,
      zoneName: 'Zone B · Lakeside Path',
      title: 'Collect & sort single-use plastic litter',
      description:
          'Gather bottles, wrappers, and fishing line into recyclable bags.',
      category: TaskCategory.clearPlastic,
      targetCount: 12,
      completedCount: 0,
      unit: 'kg',
      status: TaskStatus.open,
      updatedAt: now,
    ),
    ConservationTask(
      id: 3,
      roomId: roomId,
      zoneName: 'Zone C · Pollinator Meadow',
      title: 'Clear invasive Lantana & Parthenium patches',
      description:
          'Uproot invasive shrubs before seeding so native wildflowers recover.',
      category: TaskCategory.removeInvasive,
      targetCount: 10,
      completedCount: 0,
      unit: 'patches',
      status: TaskStatus.open,
      updatedAt: now,
    ),
    ConservationTask(
      id: 4,
      roomId: roomId,
      zoneName: 'Zone D · Herb & Shade Trail',
      title: 'Document native medicinal herbs & shade trees',
      description:
          'Tag healthy Neem, Tulsi, or Bamboo clusters for community care.',
      category: TaskCategory.mapNative,
      targetCount: 8,
      completedCount: 0,
      unit: 'species',
      status: TaskStatus.open,
      updatedAt: now,
    ),
  ];
}
