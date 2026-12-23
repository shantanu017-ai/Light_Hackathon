import 'dart:math';

import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';

import '../generated/protocol.dart';

/// Shared business logic for RestoreCrew rooms, authentication lookup,
/// authorization, seeding, and real-time Serverpod stream broadcasts.
class RestoreRoomService {
  RestoreRoomService._();

  static const _codeAlphabet = 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789';
  static final _random = Random.secure();
  static final Map<String, List<String>> _activityLogByCode = {};

  /// Returns the Serverpod message-bus channel name for a mission room.
  static String channelFor(String joinCode) =>
      'restore_crew_room_${normalizeCode(joinCode)}';

  /// Normalizes a user-entered join code.
  static String normalizeCode(String joinCode) => joinCode.trim().toUpperCase();

  /// Validates and trims a display nickname or text field.
  static String requireNonEmpty(String value, String fieldLabel) {
    final trimmed = value.trim();
    if (trimmed.isEmpty) {
      throw RestoreException(message: '$fieldLabel cannot be empty.');
    }
    return trimmed;
  }

  /// Resolves the authenticated [CrewAccount] for the current [session].
  static Future<CrewAccount> requireAccount(Session session) async {
    final authUserId = session.authenticated?.authUserId;
    if (authUserId == null) {
      throw RestoreException(message: 'Please log in to continue.');
    }
    final account = await CrewAccount.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(authUserId),
    );
    if (account == null) {
      throw RestoreException(
        message: 'Account record not found. Please register again.',
      );
    }
    return account;
  }

  /// Generates a unique 5-character join code not already present in the DB.
  static Future<String> generateUniqueJoinCode(Session session) async {
    for (var attempt = 0; attempt < 20; attempt++) {
      final code = List.generate(
        5,
        (_) => _codeAlphabet[_random.nextInt(_codeAlphabet.length)],
      ).join();
      final existing = await MissionRoom.db.findFirstRow(
        session,
        where: (t) => t.joinCode.equals(code),
      );
      if (existing == null) return code;
    }
    throw RestoreException(
      message: 'Could not allocate a unique room code. Please try again.',
    );
  }

  /// Looks up a room by join code or throws [RestoreException].
  static Future<MissionRoom> requireRoom(
    Session session,
    String joinCode, {
    Transaction? transaction,
  }) async {
    final normalized = normalizeCode(joinCode);
    if (normalized.isEmpty) {
      throw RestoreException(message: 'Please enter a room code.');
    }
    final room = await MissionRoom.db.findFirstRow(
      session,
      where: (t) => t.joinCode.equals(normalized),
      transaction: transaction,
    );
    if (room == null) {
      throw RestoreException(
        message: 'No mission found for code "$normalized".',
      );
    }
    return room;
  }

  /// Verifies that [nickname] is a registered participant in [roomId].
  static Future<Participant> requireParticipant(
    Session session,
    int roomId,
    String nickname, {
    Transaction? transaction,
  }) async {
    final cleanName = requireNonEmpty(nickname, 'Nickname');
    final participant = await findParticipantIgnoreCase(
      session,
      roomId,
      cleanName,
      transaction: transaction,
    );
    if (participant == null) {
      throw RestoreException(
        message: 'You are not registered in this mission room.',
      );
    }
    return participant;
  }

  /// Finds a participant by nickname (case-insensitive) inside [roomId].
  static Future<Participant?> findParticipantIgnoreCase(
    Session session,
    int roomId,
    String nickname, {
    Transaction? transaction,
  }) async {
    final target = nickname.trim().toLowerCase();
    final participants = await Participant.db.find(
      session,
      where: (t) => t.roomId.equals(roomId),
      transaction: transaction,
    );
    for (final p in participants) {
      if (p.nickname.trim().toLowerCase() == target) {
        return p;
      }
    }
    return null;
  }

  /// Verifies that [actorNickname] matches the room host.
  static void requireHost(MissionRoom room, String actorNickname) {
    if (room.hostNickname.trim().toLowerCase() !=
        actorNickname.trim().toLowerCase()) {
      throw RestoreException(
        message: 'Only the mission host (${room.hostNickname}) can do that.',
      );
    }
  }

  /// Records a recent event message for [joinCode].
  static List<String> recordActivity(String joinCode, String? activity) {
    final key = normalizeCode(joinCode);
    final list = _activityLogByCode.putIfAbsent(key, () => <String>[]);
    if (activity != null && activity.trim().isNotEmpty) {
      list.insert(0, activity.trim());
      if (list.length > 12) {
        list.removeRange(12, list.length);
      }
    }
    return List<String>.from(list);
  }

  /// Loads the full [RoomSnapshot] for [room].
  static Future<RoomSnapshot> loadSnapshot(
    Session session,
    MissionRoom room, {
    String? lastActivity,
  }) async {
    final roomId = room.id!;
    final participants = await Participant.db.find(
      session,
      where: (t) => t.roomId.equals(roomId),
      orderByList: (t) => [
        t.totalImpact.desc(),
        t.tasksCompleted.desc(),
        t.joinedAt.asc(),
      ],
    );
    final tasks = await ConservationTask.db.find(
      session,
      where: (t) => t.roomId.equals(roomId),
      orderBy: (t) => t.id.asc(),
    );
    final events = recordActivity(room.joinCode, lastActivity);
    return RoomSnapshot(
      room: room,
      participants: participants,
      tasks: tasks,
      lastActivity: lastActivity ?? (events.isNotEmpty ? events.first : null),
      recentEvents: events,
    );
  }

  /// Loads and broadcasts the latest [RoomSnapshot] to all subscribers.
  static Future<RoomSnapshot> broadcastRoom(
    Session session,
    MissionRoom room, {
    String? lastActivity,
  }) async {
    final snapshot = await loadSnapshot(
      session,
      room,
      lastActivity: lastActivity,
    );
    await session.messages.postMessage(channelFor(room.joinCode), snapshot);
    return snapshot;
  }

  /// Starter conservation tasks seeded for every new room so teams can begin
  /// immediately or customize from the Host panel.
  static List<ConservationTask> buildStarterTasks(int roomId) {
    final now = DateTime.now().toUtc();
    return [
      ConservationTask(
        roomId: roomId,
        zoneName: 'Zone A · North Sapling Grove',
        title: 'Water & mulch young native saplings',
        description:
            'Give 2L of water per sapling and clear weeds around the root ring.',
        category: TaskCategory.waterSaplings,
        targetCount: 15,
        unit: 'saplings',
        updatedAt: now,
      ),
      ConservationTask(
        roomId: roomId,
        zoneName: 'Zone B · Lakeside Path',
        title: 'Collect & sort single-use plastic litter',
        description:
            'Gather bottles, wrappers, and fishing line into recyclable bags.',
        category: TaskCategory.clearPlastic,
        targetCount: 12,
        unit: 'kg',
        updatedAt: now,
      ),
      ConservationTask(
        roomId: roomId,
        zoneName: 'Zone C · Pollinator Meadow',
        title: 'Clear invasive Lantana & Parthenium patches',
        description:
            'Uproot invasive shrubs before seeding so native wildflowers recover.',
        category: TaskCategory.removeInvasive,
        targetCount: 10,
        unit: 'patches',
        updatedAt: now,
      ),
      ConservationTask(
        roomId: roomId,
        zoneName: 'Zone D · Herb & Shade Trail',
        title: 'Document native medicinal herbs & shade trees',
        description:
            'Tag healthy Neem, Tulsi, or Bamboo clusters for community care.',
        category: TaskCategory.mapNative,
        targetCount: 8,
        unit: 'species',
        updatedAt: now,
      ),
      ConservationTask(
        roomId: roomId,
        zoneName: 'Zone E · Rainwater Swale',
        title: 'Clear leaves & plastic from rainwater inlets',
        description:
            'Keep bioswale channels open so monsoon runoff nourishes soil.',
        category: TaskCategory.clearPlastic,
        targetCount: 6,
        unit: 'inlets',
        updatedAt: now,
      ),
    ];
  }
}
