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
import '../../restore_crew/models/task_category.dart' as _iq3am9bl;
import '../../restore_crew/models/task_status.dart' as _igassnfj;

abstract class ConservationTask
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ConservationTask._({
    this.id,
    required this.roomId,
    required this.zoneName,
    required this.title,
    required this.description,
    required this.category,
    required this.targetCount,
    int? completedCount,
    required this.unit,
    _igassnfj.TaskStatus? status,
    this.claimedByNickname,
    this.completedByNickname,
    this.completionNote,
    DateTime? updatedAt,
  }) : completedCount = completedCount ?? 0,
       status = status ?? _igassnfj.TaskStatus.open,
       updatedAt = updatedAt ?? DateTime.now();

  factory ConservationTask({
    int? id,
    required int roomId,
    required String zoneName,
    required String title,
    required String description,
    required _iq3am9bl.TaskCategory category,
    required int targetCount,
    int? completedCount,
    required String unit,
    _igassnfj.TaskStatus? status,
    String? claimedByNickname,
    String? completedByNickname,
    String? completionNote,
    DateTime? updatedAt,
  }) = _ConservationTaskImpl;

  factory ConservationTask.fromJson(Map<String, dynamic> jsonSerialization) {
    return ConservationTask(
      id: jsonSerialization['id'] as int?,
      roomId: jsonSerialization['roomId'] as int,
      zoneName: jsonSerialization['zoneName'] as String,
      title: jsonSerialization['title'] as String,
      description: jsonSerialization['description'] as String,
      category: _iq3am9bl.TaskCategory.fromJson(
        (jsonSerialization['category'] as String),
      ),
      targetCount: jsonSerialization['targetCount'] as int,
      completedCount: jsonSerialization['completedCount'] as int?,
      unit: jsonSerialization['unit'] as String,
      status: jsonSerialization['status'] == null
          ? null
          : _igassnfj.TaskStatus.fromJson(
              (jsonSerialization['status'] as String),
            ),
      claimedByNickname: jsonSerialization['claimedByNickname'] as String?,
      completedByNickname: jsonSerialization['completedByNickname'] as String?,
      completionNote: jsonSerialization['completionNote'] as String?,
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int roomId;

  String zoneName;

  String title;

  String description;

  _iq3am9bl.TaskCategory category;

  int targetCount;

  int completedCount;

  String unit;

  _igassnfj.TaskStatus status;

  String? claimedByNickname;

  String? completedByNickname;

  String? completionNote;

  DateTime updatedAt;

  /// Returns a shallow copy of this [ConservationTask]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ConservationTask copyWith({
    int? id,
    int? roomId,
    String? zoneName,
    String? title,
    String? description,
    _iq3am9bl.TaskCategory? category,
    int? targetCount,
    int? completedCount,
    String? unit,
    _igassnfj.TaskStatus? status,
    String? claimedByNickname,
    String? completedByNickname,
    String? completionNote,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ConservationTask',
      if (id != null) 'id': id,
      'roomId': roomId,
      'zoneName': zoneName,
      'title': title,
      'description': description,
      'category': category.toJson(),
      'targetCount': targetCount,
      'completedCount': completedCount,
      'unit': unit,
      'status': status.toJson(),
      if (claimedByNickname != null) 'claimedByNickname': claimedByNickname,
      if (completedByNickname != null)
        'completedByNickname': completedByNickname,
      if (completionNote != null) 'completionNote': completionNote,
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ConservationTask',
      if (id != null) 'id': id,
      'roomId': roomId,
      'zoneName': zoneName,
      'title': title,
      'description': description,
      'category': category.toJson(),
      'targetCount': targetCount,
      'completedCount': completedCount,
      'unit': unit,
      'status': status.toJson(),
      if (claimedByNickname != null) 'claimedByNickname': claimedByNickname,
      if (completedByNickname != null)
        'completedByNickname': completedByNickname,
      if (completionNote != null) 'completionNote': completionNote,
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ConservationTaskImpl extends ConservationTask {
  _ConservationTaskImpl({
    int? id,
    required int roomId,
    required String zoneName,
    required String title,
    required String description,
    required _iq3am9bl.TaskCategory category,
    required int targetCount,
    int? completedCount,
    required String unit,
    _igassnfj.TaskStatus? status,
    String? claimedByNickname,
    String? completedByNickname,
    String? completionNote,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         roomId: roomId,
         zoneName: zoneName,
         title: title,
         description: description,
         category: category,
         targetCount: targetCount,
         completedCount: completedCount,
         unit: unit,
         status: status,
         claimedByNickname: claimedByNickname,
         completedByNickname: completedByNickname,
         completionNote: completionNote,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [ConservationTask]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ConservationTask copyWith({
    Object? id = _Undefined,
    int? roomId,
    String? zoneName,
    String? title,
    String? description,
    _iq3am9bl.TaskCategory? category,
    int? targetCount,
    int? completedCount,
    String? unit,
    _igassnfj.TaskStatus? status,
    Object? claimedByNickname = _Undefined,
    Object? completedByNickname = _Undefined,
    Object? completionNote = _Undefined,
    DateTime? updatedAt,
  }) {
    return ConservationTask(
      id: id is int? ? id : this.id,
      roomId: roomId ?? this.roomId,
      zoneName: zoneName ?? this.zoneName,
      title: title ?? this.title,
      description: description ?? this.description,
      category: category ?? this.category,
      targetCount: targetCount ?? this.targetCount,
      completedCount: completedCount ?? this.completedCount,
      unit: unit ?? this.unit,
      status: status ?? this.status,
      claimedByNickname: claimedByNickname is String?
          ? claimedByNickname
          : this.claimedByNickname,
      completedByNickname: completedByNickname is String?
          ? completedByNickname
          : this.completedByNickname,
      completionNote: completionNote is String?
          ? completionNote
          : this.completionNote,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
