import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'restore_room_service.dart';

/// Manages adding, deleting, claiming, releasing, and completing conservation
/// tasks in real time for authenticated users.
class TaskEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  /// Adds a new conservation task to the room (host only).
  Future<RoomSnapshot> addTask(
    Session session, {
    required String joinCode,
    required String actorNickname,
    required String zoneName,
    required String title,
    required String description,
    required TaskCategory category,
    required int targetCount,
    required String unit,
  }) async {
    final room = await RestoreRoomService.requireRoom(session, joinCode);
    RestoreRoomService.requireHost(room, actorNickname);

    if (room.status == MissionStatus.ended) {
      throw RestoreException(
        message: 'Cannot add tasks after the mission has ended.',
      );
    }

    final cleanZone = RestoreRoomService.requireNonEmpty(zoneName, 'Zone name');
    final cleanTitle = RestoreRoomService.requireNonEmpty(title, 'Task title');
    final cleanUnit = RestoreRoomService.requireNonEmpty(unit, 'Impact unit');
    if (targetCount <= 0) {
      throw RestoreException(message: 'Target count must be at least 1.');
    }

    await ConservationTask.db.insertRow(
      session,
      ConservationTask(
        roomId: room.id!,
        zoneName: cleanZone,
        title: cleanTitle,
        description: description.trim(),
        category: category,
        targetCount: targetCount,
        unit: cleanUnit,
        updatedAt: DateTime.now().toUtc(),
      ),
    );

    return RestoreRoomService.broadcastRoom(
      session,
      room,
      lastActivity: 'New task added in $cleanZone: $cleanTitle',
    );
  }

  /// Removes a non-completed task from the room (host only).
  Future<RoomSnapshot> deleteTask(
    Session session, {
    required String joinCode,
    required int taskId,
    required String actorNickname,
  }) async {
    final room = await RestoreRoomService.requireRoom(session, joinCode);
    RestoreRoomService.requireHost(room, actorNickname);
    if (room.status == MissionStatus.ended) {
      throw RestoreException(
        message: 'Cannot remove tasks after the mission has ended.',
      );
    }

    final task = await _requireTaskInRoom(session, room.id!, taskId);
    if (task.status == TaskStatus.completed) {
      throw RestoreException(
        message: 'Completed tasks are kept in the impact log.',
      );
    }
    await ConservationTask.db.deleteRow(session, task);
    return RestoreRoomService.broadcastRoom(
      session,
      room,
      lastActivity: '${room.hostNickname} removed "${task.title}"',
    );
  }

  /// Claims an open task for [nickname] while the mission is live.
  Future<RoomSnapshot> claimTask(
    Session session, {
    required String joinCode,
    required int taskId,
    required String nickname,
  }) async {
    final room = await RestoreRoomService.requireRoom(session, joinCode);
    _requireLiveRoom(room);
    final participant = await RestoreRoomService.requireParticipant(
      session,
      room.id!,
      nickname,
    );

    final task = await _requireTaskInRoom(session, room.id!, taskId);
    if (task.status == TaskStatus.completed) {
      throw RestoreException(message: 'This task is already completed.');
    }
    if (task.status == TaskStatus.claimed &&
        task.claimedByNickname?.toLowerCase() !=
            participant.nickname.toLowerCase()) {
      throw RestoreException(
        message: 'Already claimed by ${task.claimedByNickname}.',
      );
    }

    await ConservationTask.db.updateRow(
      session,
      task.copyWith(
        status: TaskStatus.claimed,
        claimedByNickname: participant.nickname,
        updatedAt: DateTime.now().toUtc(),
      ),
    );

    return RestoreRoomService.broadcastRoom(
      session,
      room,
      lastActivity: '${participant.nickname} claimed "${task.title}"',
    );
  }

  /// Releases a claimed task back to `open` (claimer or host only).
  Future<RoomSnapshot> releaseTask(
    Session session, {
    required String joinCode,
    required int taskId,
    required String nickname,
  }) async {
    final room = await RestoreRoomService.requireRoom(session, joinCode);
    _requireLiveRoom(room);
    final participant = await RestoreRoomService.requireParticipant(
      session,
      room.id!,
      nickname,
    );

    final task = await _requireTaskInRoom(session, room.id!, taskId);
    if (task.status != TaskStatus.claimed) {
      return RestoreRoomService.loadSnapshot(session, room);
    }

    final isClaimer =
        task.claimedByNickname?.toLowerCase() ==
        participant.nickname.toLowerCase();
    if (!isClaimer && !participant.isHost) {
      throw RestoreException(
        message: 'Only ${task.claimedByNickname} or the host can release this.',
      );
    }

    await ConservationTask.db.updateRow(
      session,
      task.copyWith(
        status: TaskStatus.open,
        claimedByNickname: null,
        updatedAt: DateTime.now().toUtc(),
      ),
    );

    return RestoreRoomService.broadcastRoom(
      session,
      room,
      lastActivity: '${participant.nickname} reopened "${task.title}"',
    );
  }

  /// Completes a task and records [impactAmount] + optional [completionNote].
  Future<RoomSnapshot> completeTask(
    Session session, {
    required String joinCode,
    required int taskId,
    required String nickname,
    required int impactAmount,
    String? completionNote,
  }) async {
    if (impactAmount <= 0) {
      throw RestoreException(message: 'Impact amount must be at least 1.');
    }

    final room = await RestoreRoomService.requireRoom(session, joinCode);
    _requireLiveRoom(room);

    final participant = await RestoreRoomService.requireParticipant(
      session,
      room.id!,
      nickname,
    );

    final cleanNote = completionNote?.trim();

    final completedTask = await session.db.transaction((tx) async {
      final task = await _requireTaskInRoom(
        session,
        room.id!,
        taskId,
        transaction: tx,
      );
      if (task.status == TaskStatus.completed) {
        throw RestoreException(
          message: 'Already completed by ${task.completedByNickname}.',
        );
      }
      if (task.status == TaskStatus.claimed &&
          task.claimedByNickname?.toLowerCase() !=
              participant.nickname.toLowerCase() &&
          !participant.isHost) {
        throw RestoreException(
          message: 'This task is claimed by ${task.claimedByNickname}.',
        );
      }

      final updatedTask = await ConservationTask.db.updateRow(
        session,
        task.copyWith(
          status: TaskStatus.completed,
          completedCount: impactAmount,
          claimedByNickname: task.claimedByNickname ?? participant.nickname,
          completedByNickname: participant.nickname,
          completionNote: (cleanNote != null && cleanNote.isNotEmpty)
              ? cleanNote
              : null,
          updatedAt: DateTime.now().toUtc(),
        ),
        transaction: tx,
      );

      await Participant.db.updateRow(
        session,
        participant.copyWith(
          tasksCompleted: participant.tasksCompleted + 1,
          totalImpact: participant.totalImpact + impactAmount,
        ),
        transaction: tx,
      );

      return updatedTask;
    });

    return RestoreRoomService.broadcastRoom(
      session,
      room,
      lastActivity:
          '${participant.nickname} completed "${completedTask.title}" (+$impactAmount ${completedTask.unit})',
    );
  }

  void _requireLiveRoom(MissionRoom room) {
    if (room.status == MissionStatus.waiting) {
      throw RestoreException(
        message: 'Waiting for ${room.hostNickname} to start the live mission.',
      );
    }
    if (room.status == MissionStatus.ended) {
      throw RestoreException(message: 'This mission has already ended.');
    }
  }

  Future<ConservationTask> _requireTaskInRoom(
    Session session,
    int roomId,
    int taskId, {
    Transaction? transaction,
  }) async {
    final task = await ConservationTask.db.findById(
      session,
      taskId,
      transaction: transaction,
    );
    if (task == null || task.roomId != roomId) {
      throw RestoreException(message: 'Task not found in this mission room.');
    }
    return task;
  }
}
