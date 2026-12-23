/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:codex_01_server/src/generated/protocol.dart' as _iih533lz;
import 'package:serverpod/serverpod.dart' as _is;
import '../../restore_crew/models/conservation_task.dart' as _iou40i14;
import '../../restore_crew/models/mission_room.dart' as _in8sv007;
import '../../restore_crew/models/participant.dart' as _ikb5d3vq;

abstract class RoomSnapshot
    implements _is.SerializableModel, _is.ProtocolSerialization {
  RoomSnapshot._({
    required this.room,
    required this.participants,
    required this.tasks,
    this.lastActivity,
    this.recentEvents,
  });

  factory RoomSnapshot({
    required _in8sv007.MissionRoom room,
    required List<_ikb5d3vq.Participant> participants,
    required List<_iou40i14.ConservationTask> tasks,
    String? lastActivity,
    List<String>? recentEvents,
  }) = _RoomSnapshotImpl;

  factory RoomSnapshot.fromJson(Map<String, dynamic> jsonSerialization) {
    return RoomSnapshot(
      room: _iih533lz.Protocol().deserialize<_in8sv007.MissionRoom>(
        jsonSerialization['room'],
      ),
      participants: _iih533lz.Protocol()
          .deserialize<List<_ikb5d3vq.Participant>>(
            jsonSerialization['participants'],
          ),
      tasks: _iih533lz.Protocol().deserialize<List<_iou40i14.ConservationTask>>(
        jsonSerialization['tasks'],
      ),
      lastActivity: jsonSerialization['lastActivity'] as String?,
      recentEvents: jsonSerialization['recentEvents'] == null
          ? null
          : _iih533lz.Protocol().deserialize<List<String>>(
              jsonSerialization['recentEvents'],
            ),
    );
  }

  _in8sv007.MissionRoom room;

  List<_ikb5d3vq.Participant> participants;

  List<_iou40i14.ConservationTask> tasks;

  String? lastActivity;

  List<String>? recentEvents;

  /// Returns a shallow copy of this [RoomSnapshot]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  RoomSnapshot copyWith({
    _in8sv007.MissionRoom? room,
    List<_ikb5d3vq.Participant>? participants,
    List<_iou40i14.ConservationTask>? tasks,
    String? lastActivity,
    List<String>? recentEvents = const _is.$UndefinedList<String>(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RoomSnapshot',
      'room': room.toJson(),
      'participants': participants.toJson(valueToJson: (v) => v.toJson()),
      'tasks': tasks.toJson(valueToJson: (v) => v.toJson()),
      if (lastActivity != null) 'lastActivity': lastActivity,
      if (recentEvents != null) 'recentEvents': recentEvents?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RoomSnapshot',
      'room': room.toJsonForProtocol(),
      'participants': participants.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'tasks': tasks.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      if (lastActivity != null) 'lastActivity': lastActivity,
      if (recentEvents != null) 'recentEvents': recentEvents?.toJson(),
    };
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RoomSnapshotImpl extends RoomSnapshot {
  _RoomSnapshotImpl({
    required _in8sv007.MissionRoom room,
    required List<_ikb5d3vq.Participant> participants,
    required List<_iou40i14.ConservationTask> tasks,
    String? lastActivity,
    List<String>? recentEvents,
  }) : super._(
         room: room,
         participants: participants,
         tasks: tasks,
         lastActivity: lastActivity,
         recentEvents: recentEvents,
       );

  /// Returns a shallow copy of this [RoomSnapshot]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  RoomSnapshot copyWith({
    _in8sv007.MissionRoom? room,
    List<_ikb5d3vq.Participant>? participants,
    List<_iou40i14.ConservationTask>? tasks,
    Object? lastActivity = _Undefined,
    List<String>? recentEvents = const _is.$UndefinedList<String>(),
  }) {
    return RoomSnapshot(
      room: room ?? this.room.copyWith(),
      participants:
          participants ?? this.participants.map((e0) => e0.copyWith()).toList(),
      tasks: tasks ?? this.tasks.map((e0) => e0.copyWith()).toList(),
      lastActivity: lastActivity is String? ? lastActivity : this.lastActivity,
      recentEvents: recentEvents is _is.UndefinedSentinel
          ? this.recentEvents?.map((e0) => e0).toList()
          : recentEvents,
    );
  }
}
