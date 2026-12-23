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

abstract class CrewAccount
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  CrewAccount._({
    this.id,
    required this.authUserId,
    required this.email,
    required this.fullName,
    required this.bioRole,
    required this.passwordSalt,
    required this.passwordHash,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory CrewAccount({
    int? id,
    required _is.UuidValue authUserId,
    required String email,
    required String fullName,
    required String bioRole,
    required String passwordSalt,
    required String passwordHash,
    DateTime? createdAt,
  }) = _CrewAccountImpl;

  factory CrewAccount.fromJson(Map<String, dynamic> jsonSerialization) {
    return CrewAccount(
      id: jsonSerialization['id'] as int?,
      authUserId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['authUserId'],
      ),
      email: jsonSerialization['email'] as String,
      fullName: jsonSerialization['fullName'] as String,
      bioRole: jsonSerialization['bioRole'] as String,
      passwordSalt: jsonSerialization['passwordSalt'] as String,
      passwordHash: jsonSerialization['passwordHash'] as String,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = CrewAccountTable();

  static const db = CrewAccountRepository._();

  @override
  int? id;

  _is.UuidValue authUserId;

  String email;

  String fullName;

  String bioRole;

  String passwordSalt;

  String passwordHash;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [CrewAccount]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  CrewAccount copyWith({
    int? id,
    _is.UuidValue? authUserId,
    String? email,
    String? fullName,
    String? bioRole,
    String? passwordSalt,
    String? passwordHash,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CrewAccount',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      'email': email,
      'fullName': fullName,
      'bioRole': bioRole,
      'passwordSalt': passwordSalt,
      'passwordHash': passwordHash,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CrewAccount',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      'email': email,
      'fullName': fullName,
      'bioRole': bioRole,
      'passwordSalt': passwordSalt,
      'passwordHash': passwordHash,
      'createdAt': createdAt.toJson(),
    };
  }

  static CrewAccountInclude include() {
    return CrewAccountInclude._();
  }

  static CrewAccountIncludeList includeList({
    _is.WhereExpressionBuilder<CrewAccountTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CrewAccountTable>? orderBy,
    _is.OrderByListBuilder<CrewAccountTable>? orderByList,
    CrewAccountInclude? include,
  }) {
    return CrewAccountIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CrewAccount.t),
      orderByList: orderByList?.call(CrewAccount.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CrewAccountImpl extends CrewAccount {
  _CrewAccountImpl({
    int? id,
    required _is.UuidValue authUserId,
    required String email,
    required String fullName,
    required String bioRole,
    required String passwordSalt,
    required String passwordHash,
    DateTime? createdAt,
  }) : super._(
         id: id,
         authUserId: authUserId,
         email: email,
         fullName: fullName,
         bioRole: bioRole,
         passwordSalt: passwordSalt,
         passwordHash: passwordHash,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [CrewAccount]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  CrewAccount copyWith({
    Object? id = _Undefined,
    _is.UuidValue? authUserId,
    String? email,
    String? fullName,
    String? bioRole,
    String? passwordSalt,
    String? passwordHash,
    DateTime? createdAt,
  }) {
    return CrewAccount(
      id: id is int? ? id : this.id,
      authUserId: authUserId ?? this.authUserId,
      email: email ?? this.email,
      fullName: fullName ?? this.fullName,
      bioRole: bioRole ?? this.bioRole,
      passwordSalt: passwordSalt ?? this.passwordSalt,
      passwordHash: passwordHash ?? this.passwordHash,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class CrewAccountUpdateTable extends _is.UpdateTable<CrewAccountTable> {
  CrewAccountUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> authUserId(
    _is.UuidValue value,
  ) => _is.ColumnValue(
    table.authUserId,
    value,
  );

  _is.ColumnValue<String, String> email(String value) => _is.ColumnValue(
    table.email,
    value,
  );

  _is.ColumnValue<String, String> fullName(String value) => _is.ColumnValue(
    table.fullName,
    value,
  );

  _is.ColumnValue<String, String> bioRole(String value) => _is.ColumnValue(
    table.bioRole,
    value,
  );

  _is.ColumnValue<String, String> passwordSalt(String value) => _is.ColumnValue(
    table.passwordSalt,
    value,
  );

  _is.ColumnValue<String, String> passwordHash(String value) => _is.ColumnValue(
    table.passwordHash,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class CrewAccountTable extends _is.Table<int?> {
  CrewAccountTable({super.tableRelation}) : super(tableName: 'crew_account') {
    updateTable = CrewAccountUpdateTable(this);
    authUserId = _is.ColumnUuid(
      'authUserId',
      this,
    );
    email = _is.ColumnString(
      'email',
      this,
    );
    fullName = _is.ColumnString(
      'fullName',
      this,
    );
    bioRole = _is.ColumnString(
      'bioRole',
      this,
    );
    passwordSalt = _is.ColumnString(
      'passwordSalt',
      this,
    );
    passwordHash = _is.ColumnString(
      'passwordHash',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final CrewAccountUpdateTable updateTable;

  late final _is.ColumnUuid authUserId;

  late final _is.ColumnString email;

  late final _is.ColumnString fullName;

  late final _is.ColumnString bioRole;

  late final _is.ColumnString passwordSalt;

  late final _is.ColumnString passwordHash;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    authUserId,
    email,
    fullName,
    bioRole,
    passwordSalt,
    passwordHash,
    createdAt,
  ];
}

class CrewAccountInclude extends _is.IncludeObject {
  CrewAccountInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => CrewAccount.t;
}

class CrewAccountIncludeList extends _is.IncludeList {
  CrewAccountIncludeList._({
    _is.WhereExpressionBuilder<CrewAccountTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(CrewAccount.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => CrewAccount.t;
}

class CrewAccountRepository {
  const CrewAccountRepository._();

  /// Returns a list of [CrewAccount]s matching the given query parameters.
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
  Future<List<CrewAccount>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CrewAccountTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CrewAccountTable>? orderBy,
    _is.OrderByListBuilder<CrewAccountTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<CrewAccount>(
      where: where?.call(CrewAccount.t),
      orderBy: orderBy?.call(CrewAccount.t),
      orderByList: orderByList?.call(CrewAccount.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [CrewAccount]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `CrewAccount.t`.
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
  _ida.Stream<List<CrewAccount>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CrewAccountTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CrewAccountTable>? orderBy,
    _is.OrderByListBuilder<CrewAccountTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<CrewAccount>(
      where: where?.call(CrewAccount.t),
      orderBy: orderBy?.call(CrewAccount.t),
      orderByList: orderByList?.call(CrewAccount.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [CrewAccount] matching the given query parameters.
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
  Future<CrewAccount?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CrewAccountTable>? where,
    int? offset,
    _is.OrderByBuilder<CrewAccountTable>? orderBy,
    _is.OrderByListBuilder<CrewAccountTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<CrewAccount>(
      where: where?.call(CrewAccount.t),
      orderBy: orderBy?.call(CrewAccount.t),
      orderByList: orderByList?.call(CrewAccount.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [CrewAccount] by its [id] or null if no such row exists.
  Future<CrewAccount?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<CrewAccount>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [CrewAccount]s in the list and returns the inserted rows.
  ///
  /// The returned [CrewAccount]s will have their `id` fields set.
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
  Future<List<CrewAccount>> insert(
    _is.DatabaseSession session,
    List<CrewAccount> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<CrewAccount>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [CrewAccount] and returns the inserted row.
  ///
  /// The returned [CrewAccount] will have its `id` field set.
  Future<CrewAccount> insertRow(
    _is.DatabaseSession session,
    CrewAccount row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<CrewAccount>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [CrewAccount]s in the list and returns the resulting rows.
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
  /// The returned [CrewAccount]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CrewAccount>> upsert(
    _is.DatabaseSession session,
    List<CrewAccount> rows, {
    required _is.ColumnSelections<CrewAccountTable> conflictColumns,
    _is.ColumnSelections<CrewAccountTable>? updateColumns,
    _is.WhereExpressionBuilder<CrewAccountTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<CrewAccount>(
      rows,
      conflictColumns: conflictColumns(CrewAccount.t),
      updateColumns: updateColumns?.call(CrewAccount.t),
      updateWhere: updateWhere?.call(CrewAccount.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [CrewAccount] and returns the resulting row.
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
  /// The returned [CrewAccount] will have its `id` field set.
  Future<CrewAccount?> upsertRow(
    _is.DatabaseSession session,
    CrewAccount row, {
    required _is.ColumnSelections<CrewAccountTable> conflictColumns,
    _is.ColumnSelections<CrewAccountTable>? updateColumns,
    _is.WhereExpressionBuilder<CrewAccountTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<CrewAccount>(
      row,
      conflictColumns: conflictColumns(CrewAccount.t),
      updateColumns: updateColumns?.call(CrewAccount.t),
      updateWhere: updateWhere?.call(CrewAccount.t),
      transaction: transaction,
    );
  }

  /// Updates all [CrewAccount]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CrewAccount>> update(
    _is.DatabaseSession session,
    List<CrewAccount> rows, {
    _is.ColumnSelections<CrewAccountTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<CrewAccount>(
      rows,
      columns: columns?.call(CrewAccount.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [CrewAccount]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<CrewAccount> updateRow(
    _is.DatabaseSession session,
    CrewAccount row, {
    _is.ColumnSelections<CrewAccountTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<CrewAccount>(
      row,
      columns: columns?.call(CrewAccount.t),
      transaction: transaction,
    );
  }

  /// Updates a single [CrewAccount] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<CrewAccount?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<CrewAccountUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<CrewAccount>(
      id,
      columnValues: columnValues(CrewAccount.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [CrewAccount]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CrewAccount>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<CrewAccountUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<CrewAccountTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CrewAccountTable>? orderBy,
    _is.OrderByListBuilder<CrewAccountTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<CrewAccount>(
      columnValues: columnValues(CrewAccount.t.updateTable),
      where: where(CrewAccount.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CrewAccount.t),
      orderByList: orderByList?.call(CrewAccount.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [CrewAccount]s in the list and returns the deleted rows.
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
  Future<List<CrewAccount>> delete(
    _is.DatabaseSession session,
    List<CrewAccount> rows, {
    _is.OrderByBuilder<CrewAccountTable>? orderBy,
    _is.OrderByListBuilder<CrewAccountTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<CrewAccount>(
      rows,
      orderBy: orderBy?.call(CrewAccount.t),
      orderByList: orderByList?.call(CrewAccount.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [CrewAccount].
  Future<CrewAccount> deleteRow(
    _is.DatabaseSession session,
    CrewAccount row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<CrewAccount>(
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
  Future<List<CrewAccount>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CrewAccountTable> where,
    _is.OrderByBuilder<CrewAccountTable>? orderBy,
    _is.OrderByListBuilder<CrewAccountTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<CrewAccount>(
      where: where(CrewAccount.t),
      orderBy: orderBy?.call(CrewAccount.t),
      orderByList: orderByList?.call(CrewAccount.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CrewAccountTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<CrewAccount>(
      where: where?.call(CrewAccount.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [CrewAccount] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CrewAccountTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<CrewAccount>(
      where: where(CrewAccount.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
