import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'restore_room_service.dart';

/// Manages authenticated RestoreCrew mission rooms, active mission discovery,
/// and live room state streaming.
class RoomEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  /// Lists recent and active conservation mission rooms so signed-in users
  /// can browse and join with one tap.
  Future<List<MissionSummary>> listActiveMissions(Session session) async {
    final rooms = await MissionRoom.db.find(
      session,
      orderBy: (t) => t.createdAt.desc(),
      limit: 12,
    );
    final summaries = <MissionSummary>[];
    for (final room in rooms) {
      final roomId = room.id!;
      final participants = await Participant.db.count(
        session,
        where: (t) => t.roomId.equals(roomId),
      );
      final totalTasks = await ConservationTask.db.count(
        session,
        where: (t) => t.roomId.equals(roomId),
      );
      final completedTasks = await ConservationTask.db.count(
        session,
        where: (t) =>
            t.roomId.equals(roomId) & t.status.equals(TaskStatus.completed),
      );
      summaries.add(
        MissionSummary(
          room: room,
          participantCount: participants,
          completedTaskCount: completedTasks,
          totalTaskCount: totalTasks,
        ),
      );
    }
    return summaries;
  }

  /// Creates a new conservation mission room with starter tasks and registers
  /// the authenticated user (or [hostNickname]) as host.
  Future<RoomSnapshot> createRoom(
    Session session, {
    required String title,
    required String locationName,
    String? hostNickname,
  }) async {
    final account = await RestoreRoomService.requireAccount(session);
    final cleanTitle = RestoreRoomService.requireNonEmpty(
      title,
      'Mission title',
    );
    final cleanLocation = RestoreRoomService.requireNonEmpty(
      locationName,
      'Park or campus location',
    );
    final cleanHost = (hostNickname != null && hostNickname.trim().isNotEmpty)
        ? hostNickname.trim()
        : account.fullName;
    final joinCode = await RestoreRoomService.generateUniqueJoinCode(session);
    final now = DateTime.now().toUtc();

    final createdRoom = await session.db.transaction((tx) async {
      final room = await MissionRoom.db.insertRow(
        session,
        MissionRoom(
          joinCode: joinCode,
          title: cleanTitle,
          locationName: cleanLocation,
          hostNickname: cleanHost,
          status: MissionStatus.waiting,
          createdAt: now,
        ),
        transaction: tx,
      );

      final roomId = room.id!;
      await Participant.db.insertRow(
        session,
        Participant(
          roomId: roomId,
          nickname: cleanHost,
          isHost: true,
          joinedAt: now,
        ),
        transaction: tx,
      );

      await ConservationTask.db.insert(
        session,
        RestoreRoomService.buildStarterTasks(roomId),
        transaction: tx,
      );

      return room;
    });

    return RestoreRoomService.loadSnapshot(
      session,
      createdRoom,
      lastActivity: '$cleanHost created "$cleanTitle"',
    );
  }

  /// Joins an existing room with [joinCode] using the authenticated user's
  /// profile name (or [nickname]).
  Future<RoomSnapshot> joinRoom(
    Session session, {
    required String joinCode,
    String? nickname,
  }) async {
    final account = await RestoreRoomService.requireAccount(session);
    final cleanNickname = (nickname != null && nickname.trim().isNotEmpty)
        ? nickname.trim()
        : account.fullName;
    final room = await RestoreRoomService.requireRoom(session, joinCode);
    final roomId = room.id!;

    final existing = await RestoreRoomService.findParticipantIgnoreCase(
      session,
      roomId,
      cleanNickname,
    );
    if (existing != null) {
      return RestoreRoomService.loadSnapshot(session, room);
    }

    if (room.status == MissionStatus.ended) {
      throw RestoreException(
        message: 'Mission ${room.joinCode} has already ended.',
      );
    }

    await Participant.db.insertRow(
      session,
      Participant(
        roomId: roomId,
        nickname: cleanNickname,
        isHost: false,
        joinedAt: DateTime.now().toUtc(),
      ),
    );

    return RestoreRoomService.broadcastRoom(
      session,
      room,
      lastActivity: '$cleanNickname joined the crew',
    );
  }

  /// Returns the latest snapshot for a room (used for late joiners or refresh).
  Future<RoomSnapshot> getRoomSnapshot(
    Session session,
    String joinCode,
  ) async {
    final room = await RestoreRoomService.requireRoom(session, joinCode);
    return RestoreRoomService.loadSnapshot(session, room);
  }

  /// Transitions a mission from `waiting` to `live` (host only).
  Future<RoomSnapshot> startMission(
    Session session, {
    required String joinCode,
    required String actorNickname,
  }) async {
    final room = await RestoreRoomService.requireRoom(session, joinCode);
    RestoreRoomService.requireHost(room, actorNickname);

    if (room.status == MissionStatus.ended) {
      throw RestoreException(message: 'This mission has already ended.');
    }
    if (room.status == MissionStatus.live) {
      return RestoreRoomService.loadSnapshot(session, room);
    }

    final updated = await MissionRoom.db.updateRow(
      session,
      room.copyWith(status: MissionStatus.live),
    );
    return RestoreRoomService.broadcastRoom(
      session,
      updated,
      lastActivity: '${room.hostNickname} started the live blitz!',
    );
  }

  /// Ends a mission room cleanly so participants see the final impact summary
  /// (host only).
  Future<RoomSnapshot> endMission(
    Session session, {
    required String joinCode,
    required String actorNickname,
  }) async {
    final room = await RestoreRoomService.requireRoom(session, joinCode);
    RestoreRoomService.requireHost(room, actorNickname);

    if (room.status == MissionStatus.ended) {
      return RestoreRoomService.loadSnapshot(session, room);
    }

    final updated = await MissionRoom.db.updateRow(
      session,
      room.copyWith(
        status: MissionStatus.ended,
        endedAt: DateTime.now().toUtc(),
      ),
    );
    return RestoreRoomService.broadcastRoom(
      session,
      updated,
      lastActivity: '${room.hostNickname} wrapped up the mission!',
    );
  }

  /// Streams real-time [RoomSnapshot] updates for [joinCode].
  Stream<RoomSnapshot> watchRoom(
    Session session,
    String joinCode,
  ) async* {
    final room = await RestoreRoomService.requireRoom(session, joinCode);
    final updateStream = session.messages.createStream<RoomSnapshot>(
      RestoreRoomService.channelFor(room.joinCode),
    );

    yield await RestoreRoomService.loadSnapshot(session, room);

    await for (final snapshot in updateStream) {
      yield snapshot;
    }
  }
}
