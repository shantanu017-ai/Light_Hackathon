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
import '../../restore_crew/models/mission_room.dart' as _in8sv007;

abstract class MissionSummary
    implements _is.SerializableModel, _is.ProtocolSerialization {
  MissionSummary._({
    required this.room,
    required this.participantCount,
    required this.completedTaskCount,
    required this.totalTaskCount,
  });

  factory MissionSummary({
    required _in8sv007.MissionRoom room,
    required int participantCount,
    required int completedTaskCount,
    required int totalTaskCount,
  }) = _MissionSummaryImpl;

  factory MissionSummary.fromJson(Map<String, dynamic> jsonSerialization) {
    return MissionSummary(
      room: _iih533lz.Protocol().deserialize<_in8sv007.MissionRoom>(
        jsonSerialization['room'],
      ),
      participantCount: jsonSerialization['participantCount'] as int,
      completedTaskCount: jsonSerialization['completedTaskCount'] as int,
      totalTaskCount: jsonSerialization['totalTaskCount'] as int,
    );
  }

  _in8sv007.MissionRoom room;

  int participantCount;

  int completedTaskCount;

  int totalTaskCount;

  /// Returns a shallow copy of this [MissionSummary]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  MissionSummary copyWith({
    _in8sv007.MissionRoom? room,
    int? participantCount,
    int? completedTaskCount,
    int? totalTaskCount,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'MissionSummary',
      'room': room.toJson(),
      'participantCount': participantCount,
      'completedTaskCount': completedTaskCount,
      'totalTaskCount': totalTaskCount,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'MissionSummary',
      'room': room.toJsonForProtocol(),
      'participantCount': participantCount,
      'completedTaskCount': completedTaskCount,
      'totalTaskCount': totalTaskCount,
    };
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _MissionSummaryImpl extends MissionSummary {
  _MissionSummaryImpl({
    required _in8sv007.MissionRoom room,
    required int participantCount,
    required int completedTaskCount,
    required int totalTaskCount,
  }) : super._(
         room: room,
         participantCount: participantCount,
         completedTaskCount: completedTaskCount,
         totalTaskCount: totalTaskCount,
       );

  /// Returns a shallow copy of this [MissionSummary]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  MissionSummary copyWith({
    _in8sv007.MissionRoom? room,
    int? participantCount,
    int? completedTaskCount,
    int? totalTaskCount,
  }) {
    return MissionSummary(
      room: room ?? this.room.copyWith(),
      participantCount: participantCount ?? this.participantCount,
      completedTaskCount: completedTaskCount ?? this.completedTaskCount,
      totalTaskCount: totalTaskCount ?? this.totalTaskCount,
    );
  }
}
