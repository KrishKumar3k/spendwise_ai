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

abstract class SpendGroup
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  SpendGroup._({
    this.id,
    required this.ownerUserId,
    required this.name,
    required this.inviteCode,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory SpendGroup({
    int? id,
    required _is.UuidValue ownerUserId,
    required String name,
    required String inviteCode,
    DateTime? createdAt,
  }) = _SpendGroupImpl;

  factory SpendGroup.fromJson(Map<String, dynamic> jsonSerialization) {
    return SpendGroup(
      id: jsonSerialization['id'] as int?,
      ownerUserId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['ownerUserId'],
      ),
      name: jsonSerialization['name'] as String,
      inviteCode: jsonSerialization['inviteCode'] as String,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = SpendGroupTable();

  static const db = SpendGroupRepository._();

  @override
  int? id;

  _is.UuidValue ownerUserId;

  String name;

  String inviteCode;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [SpendGroup]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  SpendGroup copyWith({
    int? id,
    _is.UuidValue? ownerUserId,
    String? name,
    String? inviteCode,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SpendGroup',
      if (id != null) 'id': id,
      'ownerUserId': ownerUserId.toJson(),
      'name': name,
      'inviteCode': inviteCode,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SpendGroup',
      if (id != null) 'id': id,
      'ownerUserId': ownerUserId.toJson(),
      'name': name,
      'inviteCode': inviteCode,
      'createdAt': createdAt.toJson(),
    };
  }

  static SpendGroupInclude include() {
    return SpendGroupInclude._();
  }

  static SpendGroupIncludeList includeList({
    _is.WhereExpressionBuilder<SpendGroupTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SpendGroupTable>? orderBy,
    _is.OrderByListBuilder<SpendGroupTable>? orderByList,
    SpendGroupInclude? include,
  }) {
    return SpendGroupIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(SpendGroup.t),
      orderByList: orderByList?.call(SpendGroup.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _SpendGroupImpl extends SpendGroup {
  _SpendGroupImpl({
    int? id,
    required _is.UuidValue ownerUserId,
    required String name,
    required String inviteCode,
    DateTime? createdAt,
  }) : super._(
         id: id,
         ownerUserId: ownerUserId,
         name: name,
         inviteCode: inviteCode,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [SpendGroup]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  SpendGroup copyWith({
    Object? id = _Undefined,
    _is.UuidValue? ownerUserId,
    String? name,
    String? inviteCode,
    DateTime? createdAt,
  }) {
    return SpendGroup(
      id: id is int? ? id : this.id,
      ownerUserId: ownerUserId ?? this.ownerUserId,
      name: name ?? this.name,
      inviteCode: inviteCode ?? this.inviteCode,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class SpendGroupUpdateTable extends _is.UpdateTable<SpendGroupTable> {
  SpendGroupUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> ownerUserId(
    _is.UuidValue value,
  ) => _is.ColumnValue(
    table.ownerUserId,
    value,
  );

  _is.ColumnValue<String, String> name(String value) => _is.ColumnValue(
    table.name,
    value,
  );

  _is.ColumnValue<String, String> inviteCode(String value) => _is.ColumnValue(
    table.inviteCode,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class SpendGroupTable extends _is.Table<int?> {
  SpendGroupTable({super.tableRelation}) : super(tableName: 'spend_group') {
    updateTable = SpendGroupUpdateTable(this);
    ownerUserId = _is.ColumnUuid(
      'ownerUserId',
      this,
    );
    name = _is.ColumnString(
      'name',
      this,
    );
    inviteCode = _is.ColumnString(
      'inviteCode',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final SpendGroupUpdateTable updateTable;

  late final _is.ColumnUuid ownerUserId;

  late final _is.ColumnString name;

  late final _is.ColumnString inviteCode;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    ownerUserId,
    name,
    inviteCode,
    createdAt,
  ];
}

class SpendGroupInclude extends _is.IncludeObject {
  SpendGroupInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => SpendGroup.t;
}

class SpendGroupIncludeList extends _is.IncludeList {
  SpendGroupIncludeList._({
    _is.WhereExpressionBuilder<SpendGroupTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(SpendGroup.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => SpendGroup.t;
}

class SpendGroupRepository {
  const SpendGroupRepository._();

  /// Returns a list of [SpendGroup]s matching the given query parameters.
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
  Future<List<SpendGroup>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SpendGroupTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SpendGroupTable>? orderBy,
    _is.OrderByListBuilder<SpendGroupTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<SpendGroup>(
      where: where?.call(SpendGroup.t),
      orderBy: orderBy?.call(SpendGroup.t),
      orderByList: orderByList?.call(SpendGroup.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [SpendGroup]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `SpendGroup.t`.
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
  _ida.Stream<List<SpendGroup>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SpendGroupTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SpendGroupTable>? orderBy,
    _is.OrderByListBuilder<SpendGroupTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<SpendGroup>(
      where: where?.call(SpendGroup.t),
      orderBy: orderBy?.call(SpendGroup.t),
      orderByList: orderByList?.call(SpendGroup.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [SpendGroup] matching the given query parameters.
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
  Future<SpendGroup?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SpendGroupTable>? where,
    int? offset,
    _is.OrderByBuilder<SpendGroupTable>? orderBy,
    _is.OrderByListBuilder<SpendGroupTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<SpendGroup>(
      where: where?.call(SpendGroup.t),
      orderBy: orderBy?.call(SpendGroup.t),
      orderByList: orderByList?.call(SpendGroup.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [SpendGroup] by its [id] or null if no such row exists.
  Future<SpendGroup?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<SpendGroup>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [SpendGroup]s in the list and returns the inserted rows.
  ///
  /// The returned [SpendGroup]s will have their `id` fields set.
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
  Future<List<SpendGroup>> insert(
    _is.DatabaseSession session,
    List<SpendGroup> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<SpendGroup>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [SpendGroup] and returns the inserted row.
  ///
  /// The returned [SpendGroup] will have its `id` field set.
  Future<SpendGroup> insertRow(
    _is.DatabaseSession session,
    SpendGroup row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<SpendGroup>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [SpendGroup]s in the list and returns the resulting rows.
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
  /// The returned [SpendGroup]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<SpendGroup>> upsert(
    _is.DatabaseSession session,
    List<SpendGroup> rows, {
    required _is.ColumnSelections<SpendGroupTable> conflictColumns,
    _is.ColumnSelections<SpendGroupTable>? updateColumns,
    _is.WhereExpressionBuilder<SpendGroupTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<SpendGroup>(
      rows,
      conflictColumns: conflictColumns(SpendGroup.t),
      updateColumns: updateColumns?.call(SpendGroup.t),
      updateWhere: updateWhere?.call(SpendGroup.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [SpendGroup] and returns the resulting row.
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
  /// The returned [SpendGroup] will have its `id` field set.
  Future<SpendGroup?> upsertRow(
    _is.DatabaseSession session,
    SpendGroup row, {
    required _is.ColumnSelections<SpendGroupTable> conflictColumns,
    _is.ColumnSelections<SpendGroupTable>? updateColumns,
    _is.WhereExpressionBuilder<SpendGroupTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<SpendGroup>(
      row,
      conflictColumns: conflictColumns(SpendGroup.t),
      updateColumns: updateColumns?.call(SpendGroup.t),
      updateWhere: updateWhere?.call(SpendGroup.t),
      transaction: transaction,
    );
  }

  /// Updates all [SpendGroup]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<SpendGroup>> update(
    _is.DatabaseSession session,
    List<SpendGroup> rows, {
    _is.ColumnSelections<SpendGroupTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<SpendGroup>(
      rows,
      columns: columns?.call(SpendGroup.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [SpendGroup]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<SpendGroup> updateRow(
    _is.DatabaseSession session,
    SpendGroup row, {
    _is.ColumnSelections<SpendGroupTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<SpendGroup>(
      row,
      columns: columns?.call(SpendGroup.t),
      transaction: transaction,
    );
  }

  /// Updates a single [SpendGroup] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<SpendGroup?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<SpendGroupUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<SpendGroup>(
      id,
      columnValues: columnValues(SpendGroup.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [SpendGroup]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<SpendGroup>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<SpendGroupUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<SpendGroupTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SpendGroupTable>? orderBy,
    _is.OrderByListBuilder<SpendGroupTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<SpendGroup>(
      columnValues: columnValues(SpendGroup.t.updateTable),
      where: where(SpendGroup.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(SpendGroup.t),
      orderByList: orderByList?.call(SpendGroup.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [SpendGroup]s in the list and returns the deleted rows.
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
  Future<List<SpendGroup>> delete(
    _is.DatabaseSession session,
    List<SpendGroup> rows, {
    _is.OrderByBuilder<SpendGroupTable>? orderBy,
    _is.OrderByListBuilder<SpendGroupTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<SpendGroup>(
      rows,
      orderBy: orderBy?.call(SpendGroup.t),
      orderByList: orderByList?.call(SpendGroup.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [SpendGroup].
  Future<SpendGroup> deleteRow(
    _is.DatabaseSession session,
    SpendGroup row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<SpendGroup>(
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
  Future<List<SpendGroup>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<SpendGroupTable> where,
    _is.OrderByBuilder<SpendGroupTable>? orderBy,
    _is.OrderByListBuilder<SpendGroupTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<SpendGroup>(
      where: where(SpendGroup.t),
      orderBy: orderBy?.call(SpendGroup.t),
      orderByList: orderByList?.call(SpendGroup.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SpendGroupTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<SpendGroup>(
      where: where?.call(SpendGroup.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [SpendGroup] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<SpendGroupTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<SpendGroup>(
      where: where(SpendGroup.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
