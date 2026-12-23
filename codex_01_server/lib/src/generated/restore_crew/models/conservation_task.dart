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
import 'dart:async' as _ida;
import 'package:serverpod/serverpod.dart' as _is;
import '../../restore_crew/models/task_category.dart' as _iq3am9bl;
import '../../restore_crew/models/task_status.dart' as _igassnfj;

abstract class ConservationTask
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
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
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  static final t = ConservationTaskTable();

  static const db = ConservationTaskRepository._();

  @override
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

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [ConservationTask]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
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

  static ConservationTaskInclude include() {
    return ConservationTaskInclude._();
  }

  static ConservationTaskIncludeList includeList({
    _is.WhereExpressionBuilder<ConservationTaskTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ConservationTaskTable>? orderBy,
    _is.OrderByListBuilder<ConservationTaskTable>? orderByList,
    ConservationTaskInclude? include,
  }) {
    return ConservationTaskIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ConservationTask.t),
      orderByList: orderByList?.call(ConservationTask.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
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
  @_is.useResult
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

class ConservationTaskUpdateTable
    extends _is.UpdateTable<ConservationTaskTable> {
  ConservationTaskUpdateTable(super.table);

  _is.ColumnValue<int, int> roomId(int value) => _is.ColumnValue(
    table.roomId,
    value,
  );

  _is.ColumnValue<String, String> zoneName(String value) => _is.ColumnValue(
    table.zoneName,
    value,
  );

  _is.ColumnValue<String, String> title(String value) => _is.ColumnValue(
    table.title,
    value,
  );

  _is.ColumnValue<String, String> description(String value) => _is.ColumnValue(
    table.description,
    value,
  );

  _is.ColumnValue<_iq3am9bl.TaskCategory, _iq3am9bl.TaskCategory> category(
    _iq3am9bl.TaskCategory value,
  ) => _is.ColumnValue(
    table.category,
    value,
  );

  _is.ColumnValue<int, int> targetCount(int value) => _is.ColumnValue(
    table.targetCount,
    value,
  );

  _is.ColumnValue<int, int> completedCount(int value) => _is.ColumnValue(
    table.completedCount,
    value,
  );

  _is.ColumnValue<String, String> unit(String value) => _is.ColumnValue(
    table.unit,
    value,
  );

  _is.ColumnValue<_igassnfj.TaskStatus, _igassnfj.TaskStatus> status(
    _igassnfj.TaskStatus value,
  ) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<String, String> claimedByNickname(String? value) =>
      _is.ColumnValue(
        table.claimedByNickname,
        value,
      );

  _is.ColumnValue<String, String> completedByNickname(String? value) =>
      _is.ColumnValue(
        table.completedByNickname,
        value,
      );

  _is.ColumnValue<String, String> completionNote(String? value) =>
      _is.ColumnValue(
        table.completionNote,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> updatedAt(DateTime value) =>
      _is.ColumnValue(
        table.updatedAt,
        value,
      );
}

class ConservationTaskTable extends _is.Table<int?> {
  ConservationTaskTable({super.tableRelation})
    : super(tableName: 'conservation_task') {
    updateTable = ConservationTaskUpdateTable(this);
    roomId = _is.ColumnInt(
      'roomId',
      this,
    );
    zoneName = _is.ColumnString(
      'zoneName',
      this,
    );
    title = _is.ColumnString(
      'title',
      this,
    );
    description = _is.ColumnString(
      'description',
      this,
    );
    category = _is.ColumnEnum(
      'category',
      this,
      _is.EnumSerialization.byName,
    );
    targetCount = _is.ColumnInt(
      'targetCount',
      this,
    );
    completedCount = _is.ColumnInt(
      'completedCount',
      this,
      hasDefault: true,
    );
    unit = _is.ColumnString(
      'unit',
      this,
    );
    status = _is.ColumnEnum(
      'status',
      this,
      _is.EnumSerialization.byName,
      hasDefault: true,
    );
    claimedByNickname = _is.ColumnString(
      'claimedByNickname',
      this,
    );
    completedByNickname = _is.ColumnString(
      'completedByNickname',
      this,
    );
    completionNote = _is.ColumnString(
      'completionNote',
      this,
    );
    updatedAt = _is.ColumnDateTime(
      'updatedAt',
      this,
      hasDefault: true,
    );
  }

  late final ConservationTaskUpdateTable updateTable;

  late final _is.ColumnInt roomId;

  late final _is.ColumnString zoneName;

  late final _is.ColumnString title;

  late final _is.ColumnString description;

  late final _is.ColumnEnum<_iq3am9bl.TaskCategory> category;

  late final _is.ColumnInt targetCount;

  late final _is.ColumnInt completedCount;

  late final _is.ColumnString unit;

  late final _is.ColumnEnum<_igassnfj.TaskStatus> status;

  late final _is.ColumnString claimedByNickname;

  late final _is.ColumnString completedByNickname;

  late final _is.ColumnString completionNote;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    roomId,
    zoneName,
    title,
    description,
    category,
    targetCount,
    completedCount,
    unit,
    status,
    claimedByNickname,
    completedByNickname,
    completionNote,
    updatedAt,
  ];
}

class ConservationTaskInclude extends _is.IncludeObject {
  ConservationTaskInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => ConservationTask.t;
}

class ConservationTaskIncludeList extends _is.IncludeList {
  ConservationTaskIncludeList._({
    _is.WhereExpressionBuilder<ConservationTaskTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(ConservationTask.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => ConservationTask.t;
}

class ConservationTaskRepository {
  const ConservationTaskRepository._();

  /// Returns a list of [ConservationTask]s matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// ```dart
  /// var persons = await Persons.db.find(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// );
  /// ```
  Future<List<ConservationTask>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ConservationTaskTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ConservationTaskTable>? orderBy,
    _is.OrderByListBuilder<ConservationTaskTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<ConservationTask>(
      where: where?.call(ConservationTask.t),
      orderBy: orderBy?.call(ConservationTask.t),
      orderByList: orderByList?.call(ConservationTask.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [ConservationTask]s matching the given query parameters every time the
  /// source tables are modified.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// Use [throttle] to specify the minimum interval between queries. It can
  /// also be set to `null`, in which case the stream will only be throttled
  /// when its subscription is paused.
  ///
  /// Source tables are collected from the queried table, [where], [orderBy],
  /// [orderByList], and the [include] graph. [alsoTriggerOnTables] is added
  /// to that set. Pass [Table] instances such as `ConservationTask.t`.
  ///
  /// Raw [Expression] SQL is not inspected. Tables referenced only in raw
  /// SQL must be passed via [alsoTriggerOnTables].
  ///
  /// The stream always reads committed state and never joins an ambient
  /// [Transaction]. Emissions for a write fire after that write commits.
  ///
  /// Currently only supported on SQLite. Calling this method on PostgreSQL
  /// throws an [UnsupportedError].
  ///
  /// ```dart
  /// var subscription = Persons.db.watch(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// ).listen((persons) {
  ///   // Handle the latest matching rows.
  /// });
  /// ```
  _ida.Stream<List<ConservationTask>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ConservationTaskTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ConservationTaskTable>? orderBy,
    _is.OrderByListBuilder<ConservationTaskTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<ConservationTask>(
      where: where?.call(ConservationTask.t),
      orderBy: orderBy?.call(ConservationTask.t),
      orderByList: orderByList?.call(ConservationTask.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [ConservationTask] matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// [offset] defines how many items to skip, after which the next one will be picked.
  ///
  /// ```dart
  /// var youngestPerson = await Persons.db.findFirstRow(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.age,
  /// );
  /// ```
  Future<ConservationTask?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ConservationTaskTable>? where,
    int? offset,
    _is.OrderByBuilder<ConservationTaskTable>? orderBy,
    _is.OrderByListBuilder<ConservationTaskTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<ConservationTask>(
      where: where?.call(ConservationTask.t),
      orderBy: orderBy?.call(ConservationTask.t),
      orderByList: orderByList?.call(ConservationTask.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [ConservationTask] by its [id] or null if no such row exists.
  Future<ConservationTask?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<ConservationTask>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [ConservationTask]s in the list and returns the inserted rows.
  ///
  /// The returned [ConservationTask]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  ///
  /// If [noReturn] is set to `true`, the inserted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ConservationTask>> insert(
    _is.DatabaseSession session,
    List<ConservationTask> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<ConservationTask>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [ConservationTask] and returns the inserted row.
  ///
  /// The returned [ConservationTask] will have its `id` field set.
  Future<ConservationTask> insertRow(
    _is.DatabaseSession session,
    ConservationTask row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<ConservationTask>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [ConservationTask]s in the list and returns the resulting rows.
  ///
  /// If a row conflicts on the given [conflictColumns], the existing row is
  /// updated with the new values. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies to rows matching the
  /// given expression. Conflicting rows that don't match are skipped and not
  /// returned, so the resulting list may be shorter than [rows].
  ///
  /// The returned [ConservationTask]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ConservationTask>> upsert(
    _is.DatabaseSession session,
    List<ConservationTask> rows, {
    required _is.ColumnSelections<ConservationTaskTable> conflictColumns,
    _is.ColumnSelections<ConservationTaskTable>? updateColumns,
    _is.WhereExpressionBuilder<ConservationTaskTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<ConservationTask>(
      rows,
      conflictColumns: conflictColumns(ConservationTask.t),
      updateColumns: updateColumns?.call(ConservationTask.t),
      updateWhere: updateWhere?.call(ConservationTask.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [ConservationTask] and returns the resulting row.
  ///
  /// If the row conflicts on the given [conflictColumns], the existing row is
  /// updated. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies when the existing
  /// row matches the expression. Returns `null` if no row was affected — for
  /// example when [updateWhere] does not match the conflicting row.
  ///
  /// The returned [ConservationTask] will have its `id` field set.
  Future<ConservationTask?> upsertRow(
    _is.DatabaseSession session,
    ConservationTask row, {
    required _is.ColumnSelections<ConservationTaskTable> conflictColumns,
    _is.ColumnSelections<ConservationTaskTable>? updateColumns,
    _is.WhereExpressionBuilder<ConservationTaskTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<ConservationTask>(
      row,
      conflictColumns: conflictColumns(ConservationTask.t),
      updateColumns: updateColumns?.call(ConservationTask.t),
      updateWhere: updateWhere?.call(ConservationTask.t),
      transaction: transaction,
    );
  }

  /// Updates all [ConservationTask]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ConservationTask>> update(
    _is.DatabaseSession session,
    List<ConservationTask> rows, {
    _is.ColumnSelections<ConservationTaskTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<ConservationTask>(
      rows,
      columns: columns?.call(ConservationTask.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [ConservationTask]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<ConservationTask> updateRow(
    _is.DatabaseSession session,
    ConservationTask row, {
    _is.ColumnSelections<ConservationTaskTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<ConservationTask>(
      row,
      columns: columns?.call(ConservationTask.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ConservationTask] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<ConservationTask?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<ConservationTaskUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<ConservationTask>(
      id,
      columnValues: columnValues(ConservationTask.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [ConservationTask]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ConservationTask>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<ConservationTaskUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<ConservationTaskTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ConservationTaskTable>? orderBy,
    _is.OrderByListBuilder<ConservationTaskTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<ConservationTask>(
      columnValues: columnValues(ConservationTask.t.updateTable),
      where: where(ConservationTask.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ConservationTask.t),
      orderByList: orderByList?.call(ConservationTask.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [ConservationTask]s in the list and returns the deleted rows.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ConservationTask>> delete(
    _is.DatabaseSession session,
    List<ConservationTask> rows, {
    _is.OrderByBuilder<ConservationTaskTable>? orderBy,
    _is.OrderByListBuilder<ConservationTaskTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<ConservationTask>(
      rows,
      orderBy: orderBy?.call(ConservationTask.t),
      orderByList: orderByList?.call(ConservationTask.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [ConservationTask].
  Future<ConservationTask> deleteRow(
    _is.DatabaseSession session,
    ConservationTask row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<ConservationTask>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ConservationTask>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ConservationTaskTable> where,
    _is.OrderByBuilder<ConservationTaskTable>? orderBy,
    _is.OrderByListBuilder<ConservationTaskTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<ConservationTask>(
      where: where(ConservationTask.t),
      orderBy: orderBy?.call(ConservationTask.t),
      orderByList: orderByList?.call(ConservationTask.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ConservationTaskTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<ConservationTask>(
      where: where?.call(ConservationTask.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [ConservationTask] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ConservationTaskTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<ConservationTask>(
      where: where(ConservationTask.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
