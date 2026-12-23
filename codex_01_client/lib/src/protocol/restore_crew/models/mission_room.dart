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
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import '../../restore_crew/models/mission_status.dart' as _i2a1j1qd;

abstract class MissionRoom
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  MissionRoom._({
    this.id,
    required this.joinCode,
    required this.title,
    required this.locationName,
    required this.hostNickname,
    _i2a1j1qd.MissionStatus? status,
    DateTime? createdAt,
    this.endedAt,
  }) : status = status ?? _i2a1j1qd.MissionStatus.waiting,
       createdAt = createdAt ?? DateTime.now();

  factory MissionRoom({
    int? id,
    required String joinCode,
    required String title,
    required String locationName,
    required String hostNickname,
    _i2a1j1qd.MissionStatus? status,
    DateTime? createdAt,
    DateTime? endedAt,
  }) = _MissionRoomImpl;

  factory MissionRoom.fromJson(Map<String, dynamic> jsonSerialization) {
    return MissionRoom(
      id: jsonSerialization['id'] as int?,
      joinCode: jsonSerialization['joinCode'] as String,
      title: jsonSerialization['title'] as String,
      locationName: jsonSerialization['locationName'] as String,
      hostNickname: jsonSerialization['hostNickname'] as String,
      status: jsonSerialization['status'] == null
          ? null
          : _i2a1j1qd.MissionStatus.fromJson(
              (jsonSerialization['status'] as String),
            ),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      endedAt: jsonSerialization['endedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['endedAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String joinCode;

  String title;

  String locationName;

  String hostNickname;

  _i2a1j1qd.MissionStatus status;

  DateTime createdAt;

  DateTime? endedAt;

  /// Returns a shallow copy of this [MissionRoom]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  MissionRoom copyWith({
    int? id,
    String? joinCode,
    String? title,
    String? locationName,
    String? hostNickname,
    _i2a1j1qd.MissionStatus? status,
    DateTime? createdAt,
    DateTime? endedAt = const _isc.$UndefinedDateTime(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'MissionRoom',
      if (id != null) 'id': id,
      'joinCode': joinCode,
      'title': title,
      'locationName': locationName,
      'hostNickname': hostNickname,
      'status': status.toJson(),
      'createdAt': createdAt.toJson(),
      if (endedAt != null) 'endedAt': endedAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'MissionRoom',
      if (id != null) 'id': id,
      'joinCode': joinCode,
      'title': title,
      'locationName': locationName,
      'hostNickname': hostNickname,
      'status': status.toJson(),
      'createdAt': createdAt.toJson(),
      if (endedAt != null) 'endedAt': endedAt?.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _MissionRoomImpl extends MissionRoom {
  _MissionRoomImpl({
    int? id,
    required String joinCode,
    required String title,
    required String locationName,
    required String hostNickname,
    _i2a1j1qd.MissionStatus? status,
    DateTime? createdAt,
    DateTime? endedAt,
  }) : super._(
         id: id,
         joinCode: joinCode,
         title: title,
         locationName: locationName,
         hostNickname: hostNickname,
         status: status,
         createdAt: createdAt,
         endedAt: endedAt,
       );

  /// Returns a shallow copy of this [MissionRoom]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  MissionRoom copyWith({
    Object? id = _Undefined,
    String? joinCode,
    String? title,
    String? locationName,
    String? hostNickname,
    _i2a1j1qd.MissionStatus? status,
    DateTime? createdAt,
    DateTime? endedAt = const _isc.$UndefinedDateTime(),
  }) {
    return MissionRoom(
      id: id is int? ? id : this.id,
      joinCode: joinCode ?? this.joinCode,
      title: title ?? this.title,
      locationName: locationName ?? this.locationName,
      hostNickname: hostNickname ?? this.hostNickname,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      endedAt: endedAt is _isc.UndefinedSentinel ? this.endedAt : endedAt,
    );
  }
}
