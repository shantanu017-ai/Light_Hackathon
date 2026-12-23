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
import '../../restore_crew/models/mission_status.dart' as _i2a1j1qd;

abstract class MissionRoom
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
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
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      endedAt: jsonSerialization['endedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['endedAt']),
    );
  }

  static final t = MissionRoomTable();

  static const db = MissionRoomRepository._();

  @override
  int? id;

  String joinCode;

  String title;

  String locationName;

  String hostNickname;

  _i2a1j1qd.MissionStatus status;

  DateTime createdAt;

  DateTime? endedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [MissionRoom]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  MissionRoom copyWith({
    int? id,
    String? joinCode,
    String? title,
    String? locationName,
    String? hostNickname,
    _i2a1j1qd.MissionStatus? status,
    DateTime? createdAt,
    DateTime? endedAt = const _is.$UndefinedDateTime(),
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

  static MissionRoomInclude include() {
    return MissionRoomInclude._();
  }

  static MissionRoomIncludeList includeList({
    _is.WhereExpressionBuilder<MissionRoomTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<MissionRoomTable>? orderBy,
    _is.OrderByListBuilder<MissionRoomTable>? orderByList,
    MissionRoomInclude? include,
  }) {
    return MissionRoomIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(MissionRoom.t),
      orderByList: orderByList?.call(MissionRoom.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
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
  @_is.useResult
  @override
  MissionRoom copyWith({
    Object? id = _Undefined,
    String? joinCode,
    String? title,
    String? locationName,
    String? hostNickname,
    _i2a1j1qd.MissionStatus? status,
    DateTime? createdAt,
    DateTime? endedAt = const _is.$UndefinedDateTime(),
  }) {
    return MissionRoom(
      id: id is int? ? id : this.id,
      joinCode: joinCode ?? this.joinCode,
      title: title ?? this.title,
      locationName: locationName ?? this.locationName,
      hostNickname: hostNickname ?? this.hostNickname,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      endedAt: endedAt is _is.UndefinedSentinel ? this.endedAt : endedAt,
    );
  }
}

class MissionRoomUpdateTable extends _is.UpdateTable<MissionRoomTable> {
  MissionRoomUpdateTable(super.table);

  _is.ColumnValue<String, String> joinCode(String value) => _is.ColumnValue(
    table.joinCode,
    value,
  );

  _is.ColumnValue<String, String> title(String value) => _is.ColumnValue(
    table.title,
    value,
  );

  _is.ColumnValue<String, String> locationName(String value) => _is.ColumnValue(
    table.locationName,
    value,
  );

  _is.ColumnValue<String, String> hostNickname(String value) => _is.ColumnValue(
    table.hostNickname,
    value,
  );

  _is.ColumnValue<_i2a1j1qd.MissionStatus, _i2a1j1qd.MissionStatus> status(
    _i2a1j1qd.MissionStatus value,
  ) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> endedAt(DateTime? value) =>
      _is.ColumnValue(
        table.endedAt,
        value,
      );
}

class MissionRoomTable extends _is.Table<int?> {
  MissionRoomTable({super.tableRelation}) : super(tableName: 'mission_room') {
    updateTable = MissionRoomUpdateTable(this);
    joinCode = _is.ColumnString(
      'joinCode',
      this,
    );
    title = _is.ColumnString(
      'title',
      this,
    );
    locationName = _is.ColumnString(
      'locationName',
      this,
    );
    hostNickname = _is.ColumnString(
      'hostNickname',
      this,
    );
    status = _is.ColumnEnum(
      'status',
      this,
      _is.EnumSerialization.byName,
      hasDefault: true,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
    endedAt = _is.ColumnDateTime(
      'endedAt',
      this,
    );
  }

  late final MissionRoomUpdateTable updateTable;

  late final _is.ColumnString joinCode;

  late final _is.ColumnString title;

  late final _is.ColumnString locationName;

  late final _is.ColumnString hostNickname;

  late final _is.ColumnEnum<_i2a1j1qd.MissionStatus> status;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime endedAt;

  @override
  List<_is.Column> get columns => [
    id,
    joinCode,
    title,
    locationName,
    hostNickname,
    status,
    createdAt,
    endedAt,
  ];
}

class MissionRoomInclude extends _is.IncludeObject {
  MissionRoomInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => MissionRoom.t;
}

class MissionRoomIncludeList extends _is.IncludeList {
  MissionRoomIncludeList._({
    _is.WhereExpressionBuilder<MissionRoomTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(MissionRoom.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => MissionRoom.t;
}

class MissionRoomRepository {
  const MissionRoomRepository._();

  /// Returns a list of [MissionRoom]s matching the given query parameters.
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
  Future<List<MissionRoom>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<MissionRoomTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<MissionRoomTable>? orderBy,
    _is.OrderByListBuilder<MissionRoomTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<MissionRoom>(
      where: where?.call(MissionRoom.t),
      orderBy: orderBy?.call(MissionRoom.t),
      orderByList: orderByList?.call(MissionRoom.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [MissionRoom]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `MissionRoom.t`.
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
  _ida.Stream<List<MissionRoom>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<MissionRoomTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<MissionRoomTable>? orderBy,
    _is.OrderByListBuilder<MissionRoomTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<MissionRoom>(
      where: where?.call(MissionRoom.t),
      orderBy: orderBy?.call(MissionRoom.t),
      orderByList: orderByList?.call(MissionRoom.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [MissionRoom] matching the given query parameters.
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
  Future<MissionRoom?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<MissionRoomTable>? where,
    int? offset,
    _is.OrderByBuilder<MissionRoomTable>? orderBy,
    _is.OrderByListBuilder<MissionRoomTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<MissionRoom>(
      where: where?.call(MissionRoom.t),
      orderBy: orderBy?.call(MissionRoom.t),
      orderByList: orderByList?.call(MissionRoom.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [MissionRoom] by its [id] or null if no such row exists.
  Future<MissionRoom?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<MissionRoom>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [MissionRoom]s in the list and returns the inserted rows.
  ///
  /// The returned [MissionRoom]s will have their `id` fields set.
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
  Future<List<MissionRoom>> insert(
    _is.DatabaseSession session,
    List<MissionRoom> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<MissionRoom>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [MissionRoom] and returns the inserted row.
  ///
  /// The returned [MissionRoom] will have its `id` field set.
  Future<MissionRoom> insertRow(
    _is.DatabaseSession session,
    MissionRoom row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<MissionRoom>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [MissionRoom]s in the list and returns the resulting rows.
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
  /// The returned [MissionRoom]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<MissionRoom>> upsert(
    _is.DatabaseSession session,
    List<MissionRoom> rows, {
    required _is.ColumnSelections<MissionRoomTable> conflictColumns,
    _is.ColumnSelections<MissionRoomTable>? updateColumns,
    _is.WhereExpressionBuilder<MissionRoomTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<MissionRoom>(
      rows,
      conflictColumns: conflictColumns(MissionRoom.t),
      updateColumns: updateColumns?.call(MissionRoom.t),
      updateWhere: updateWhere?.call(MissionRoom.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [MissionRoom] and returns the resulting row.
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
  /// The returned [MissionRoom] will have its `id` field set.
  Future<MissionRoom?> upsertRow(
    _is.DatabaseSession session,
    MissionRoom row, {
    required _is.ColumnSelections<MissionRoomTable> conflictColumns,
    _is.ColumnSelections<MissionRoomTable>? updateColumns,
    _is.WhereExpressionBuilder<MissionRoomTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<MissionRoom>(
      row,
      conflictColumns: conflictColumns(MissionRoom.t),
      updateColumns: updateColumns?.call(MissionRoom.t),
      updateWhere: updateWhere?.call(MissionRoom.t),
      transaction: transaction,
    );
  }

  /// Updates all [MissionRoom]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<MissionRoom>> update(
    _is.DatabaseSession session,
    List<MissionRoom> rows, {
    _is.ColumnSelections<MissionRoomTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<MissionRoom>(
      rows,
      columns: columns?.call(MissionRoom.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [MissionRoom]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<MissionRoom> updateRow(
    _is.DatabaseSession session,
    MissionRoom row, {
    _is.ColumnSelections<MissionRoomTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<MissionRoom>(
      row,
      columns: columns?.call(MissionRoom.t),
      transaction: transaction,
    );
  }

  /// Updates a single [MissionRoom] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<MissionRoom?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<MissionRoomUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<MissionRoom>(
      id,
      columnValues: columnValues(MissionRoom.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [MissionRoom]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<MissionRoom>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<MissionRoomUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<MissionRoomTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<MissionRoomTable>? orderBy,
    _is.OrderByListBuilder<MissionRoomTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<MissionRoom>(
      columnValues: columnValues(MissionRoom.t.updateTable),
      where: where(MissionRoom.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(MissionRoom.t),
      orderByList: orderByList?.call(MissionRoom.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [MissionRoom]s in the list and returns the deleted rows.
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
  Future<List<MissionRoom>> delete(
    _is.DatabaseSession session,
    List<MissionRoom> rows, {
    _is.OrderByBuilder<MissionRoomTable>? orderBy,
    _is.OrderByListBuilder<MissionRoomTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<MissionRoom>(
      rows,
      orderBy: orderBy?.call(MissionRoom.t),
      orderByList: orderByList?.call(MissionRoom.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [MissionRoom].
  Future<MissionRoom> deleteRow(
    _is.DatabaseSession session,
    MissionRoom row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<MissionRoom>(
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
  Future<List<MissionRoom>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<MissionRoomTable> where,
    _is.OrderByBuilder<MissionRoomTable>? orderBy,
    _is.OrderByListBuilder<MissionRoomTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<MissionRoom>(
      where: where(MissionRoom.t),
      orderBy: orderBy?.call(MissionRoom.t),
      orderByList: orderByList?.call(MissionRoom.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<MissionRoomTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<MissionRoom>(
      where: where?.call(MissionRoom.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [MissionRoom] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<MissionRoomTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<MissionRoom>(
      where: where(MissionRoom.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
