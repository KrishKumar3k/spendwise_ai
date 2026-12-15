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

abstract class GroupSettlement
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  GroupSettlement._({
    this.id,
    required this.groupId,
    required this.fromMemberId,
    required this.toMemberId,
    required this.amountMinor,
    this.note,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory GroupSettlement({
    int? id,
    required int groupId,
    required int fromMemberId,
    required int toMemberId,
    required int amountMinor,
    String? note,
    DateTime? createdAt,
  }) = _GroupSettlementImpl;

  factory GroupSettlement.fromJson(Map<String, dynamic> jsonSerialization) {
    return GroupSettlement(
      id: jsonSerialization['id'] as int?,
      groupId: jsonSerialization['groupId'] as int,
      fromMemberId: jsonSerialization['fromMemberId'] as int,
      toMemberId: jsonSerialization['toMemberId'] as int,
      amountMinor: jsonSerialization['amountMinor'] as int,
      note: jsonSerialization['note'] as String?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = GroupSettlementTable();

  static const db = GroupSettlementRepository._();

  @override
  int? id;

  int groupId;

  int fromMemberId;

  int toMemberId;

  int amountMinor;

  String? note;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [GroupSettlement]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  GroupSettlement copyWith({
    int? id,
    int? groupId,
    int? fromMemberId,
    int? toMemberId,
    int? amountMinor,
    String? note,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'GroupSettlement',
      if (id != null) 'id': id,
      'groupId': groupId,
      'fromMemberId': fromMemberId,
      'toMemberId': toMemberId,
      'amountMinor': amountMinor,
      if (note != null) 'note': note,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'GroupSettlement',
      if (id != null) 'id': id,
      'groupId': groupId,
      'fromMemberId': fromMemberId,
      'toMemberId': toMemberId,
      'amountMinor': amountMinor,
      if (note != null) 'note': note,
      'createdAt': createdAt.toJson(),
    };
  }

  static GroupSettlementInclude include() {
    return GroupSettlementInclude._();
  }

  static GroupSettlementIncludeList includeList({
    _is.WhereExpressionBuilder<GroupSettlementTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<GroupSettlementTable>? orderBy,
    _is.OrderByListBuilder<GroupSettlementTable>? orderByList,
    GroupSettlementInclude? include,
  }) {
    return GroupSettlementIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(GroupSettlement.t),
      orderByList: orderByList?.call(GroupSettlement.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _GroupSettlementImpl extends GroupSettlement {
  _GroupSettlementImpl({
    int? id,
    required int groupId,
    required int fromMemberId,
    required int toMemberId,
    required int amountMinor,
    String? note,
    DateTime? createdAt,
  }) : super._(
         id: id,
         groupId: groupId,
         fromMemberId: fromMemberId,
         toMemberId: toMemberId,
         amountMinor: amountMinor,
         note: note,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [GroupSettlement]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  GroupSettlement copyWith({
    Object? id = _Undefined,
    int? groupId,
    int? fromMemberId,
    int? toMemberId,
    int? amountMinor,
    Object? note = _Undefined,
    DateTime? createdAt,
  }) {
    return GroupSettlement(
      id: id is int? ? id : this.id,
      groupId: groupId ?? this.groupId,
      fromMemberId: fromMemberId ?? this.fromMemberId,
      toMemberId: toMemberId ?? this.toMemberId,
      amountMinor: amountMinor ?? this.amountMinor,
      note: note is String? ? note : this.note,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class GroupSettlementUpdateTable extends _is.UpdateTable<GroupSettlementTable> {
  GroupSettlementUpdateTable(super.table);

  _is.ColumnValue<int, int> groupId(int value) => _is.ColumnValue(
    table.groupId,
    value,
  );

  _is.ColumnValue<int, int> fromMemberId(int value) => _is.ColumnValue(
    table.fromMemberId,
    value,
  );

  _is.ColumnValue<int, int> toMemberId(int value) => _is.ColumnValue(
    table.toMemberId,
    value,
  );

  _is.ColumnValue<int, int> amountMinor(int value) => _is.ColumnValue(
    table.amountMinor,
    value,
  );

  _is.ColumnValue<String, String> note(String? value) => _is.ColumnValue(
    table.note,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class GroupSettlementTable extends _is.Table<int?> {
  GroupSettlementTable({super.tableRelation})
    : super(tableName: 'group_settlement') {
    updateTable = GroupSettlementUpdateTable(this);
    groupId = _is.ColumnInt(
      'groupId',
      this,
    );
    fromMemberId = _is.ColumnInt(
      'fromMemberId',
      this,
    );
    toMemberId = _is.ColumnInt(
      'toMemberId',
      this,
    );
    amountMinor = _is.ColumnInt(
      'amountMinor',
      this,
    );
    note = _is.ColumnString(
      'note',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final GroupSettlementUpdateTable updateTable;

  late final _is.ColumnInt groupId;

  late final _is.ColumnInt fromMemberId;

  late final _is.ColumnInt toMemberId;

  late final _is.ColumnInt amountMinor;

  late final _is.ColumnString note;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    groupId,
    fromMemberId,
    toMemberId,
    amountMinor,
    note,
    createdAt,
  ];
}

class GroupSettlementInclude extends _is.IncludeObject {
  GroupSettlementInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => GroupSettlement.t;
}

class GroupSettlementIncludeList extends _is.IncludeList {
  GroupSettlementIncludeList._({
    _is.WhereExpressionBuilder<GroupSettlementTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(GroupSettlement.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => GroupSettlement.t;
}

class GroupSettlementRepository {
  const GroupSettlementRepository._();

  /// Returns a list of [GroupSettlement]s matching the given query parameters.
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
  Future<List<GroupSettlement>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<GroupSettlementTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<GroupSettlementTable>? orderBy,
    _is.OrderByListBuilder<GroupSettlementTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<GroupSettlement>(
      where: where?.call(GroupSettlement.t),
      orderBy: orderBy?.call(GroupSettlement.t),
      orderByList: orderByList?.call(GroupSettlement.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [GroupSettlement]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `GroupSettlement.t`.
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
  _ida.Stream<List<GroupSettlement>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<GroupSettlementTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<GroupSettlementTable>? orderBy,
    _is.OrderByListBuilder<GroupSettlementTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<GroupSettlement>(
      where: where?.call(GroupSettlement.t),
      orderBy: orderBy?.call(GroupSettlement.t),
      orderByList: orderByList?.call(GroupSettlement.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [GroupSettlement] matching the given query parameters.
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
  Future<GroupSettlement?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<GroupSettlementTable>? where,
    int? offset,
    _is.OrderByBuilder<GroupSettlementTable>? orderBy,
    _is.OrderByListBuilder<GroupSettlementTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<GroupSettlement>(
      where: where?.call(GroupSettlement.t),
      orderBy: orderBy?.call(GroupSettlement.t),
      orderByList: orderByList?.call(GroupSettlement.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [GroupSettlement] by its [id] or null if no such row exists.
  Future<GroupSettlement?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<GroupSettlement>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [GroupSettlement]s in the list and returns the inserted rows.
  ///
  /// The returned [GroupSettlement]s will have their `id` fields set.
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
  Future<List<GroupSettlement>> insert(
    _is.DatabaseSession session,
    List<GroupSettlement> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<GroupSettlement>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [GroupSettlement] and returns the inserted row.
  ///
  /// The returned [GroupSettlement] will have its `id` field set.
  Future<GroupSettlement> insertRow(
    _is.DatabaseSession session,
    GroupSettlement row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<GroupSettlement>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [GroupSettlement]s in the list and returns the resulting rows.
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
  /// The returned [GroupSettlement]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<GroupSettlement>> upsert(
    _is.DatabaseSession session,
    List<GroupSettlement> rows, {
    required _is.ColumnSelections<GroupSettlementTable> conflictColumns,
    _is.ColumnSelections<GroupSettlementTable>? updateColumns,
    _is.WhereExpressionBuilder<GroupSettlementTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<GroupSettlement>(
      rows,
      conflictColumns: conflictColumns(GroupSettlement.t),
      updateColumns: updateColumns?.call(GroupSettlement.t),
      updateWhere: updateWhere?.call(GroupSettlement.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [GroupSettlement] and returns the resulting row.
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
  /// The returned [GroupSettlement] will have its `id` field set.
  Future<GroupSettlement?> upsertRow(
    _is.DatabaseSession session,
    GroupSettlement row, {
    required _is.ColumnSelections<GroupSettlementTable> conflictColumns,
    _is.ColumnSelections<GroupSettlementTable>? updateColumns,
    _is.WhereExpressionBuilder<GroupSettlementTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<GroupSettlement>(
      row,
      conflictColumns: conflictColumns(GroupSettlement.t),
      updateColumns: updateColumns?.call(GroupSettlement.t),
      updateWhere: updateWhere?.call(GroupSettlement.t),
      transaction: transaction,
    );
  }

  /// Updates all [GroupSettlement]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<GroupSettlement>> update(
    _is.DatabaseSession session,
    List<GroupSettlement> rows, {
    _is.ColumnSelections<GroupSettlementTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<GroupSettlement>(
      rows,
      columns: columns?.call(GroupSettlement.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [GroupSettlement]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<GroupSettlement> updateRow(
    _is.DatabaseSession session,
    GroupSettlement row, {
    _is.ColumnSelections<GroupSettlementTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<GroupSettlement>(
      row,
      columns: columns?.call(GroupSettlement.t),
      transaction: transaction,
    );
  }

  /// Updates a single [GroupSettlement] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<GroupSettlement?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<GroupSettlementUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<GroupSettlement>(
      id,
      columnValues: columnValues(GroupSettlement.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [GroupSettlement]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<GroupSettlement>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<GroupSettlementUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<GroupSettlementTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<GroupSettlementTable>? orderBy,
    _is.OrderByListBuilder<GroupSettlementTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<GroupSettlement>(
      columnValues: columnValues(GroupSettlement.t.updateTable),
      where: where(GroupSettlement.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(GroupSettlement.t),
      orderByList: orderByList?.call(GroupSettlement.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [GroupSettlement]s in the list and returns the deleted rows.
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
  Future<List<GroupSettlement>> delete(
    _is.DatabaseSession session,
    List<GroupSettlement> rows, {
    _is.OrderByBuilder<GroupSettlementTable>? orderBy,
    _is.OrderByListBuilder<GroupSettlementTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<GroupSettlement>(
      rows,
      orderBy: orderBy?.call(GroupSettlement.t),
      orderByList: orderByList?.call(GroupSettlement.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [GroupSettlement].
  Future<GroupSettlement> deleteRow(
    _is.DatabaseSession session,
    GroupSettlement row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<GroupSettlement>(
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
  Future<List<GroupSettlement>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<GroupSettlementTable> where,
    _is.OrderByBuilder<GroupSettlementTable>? orderBy,
    _is.OrderByListBuilder<GroupSettlementTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<GroupSettlement>(
      where: where(GroupSettlement.t),
      orderBy: orderBy?.call(GroupSettlement.t),
      orderByList: orderByList?.call(GroupSettlement.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<GroupSettlementTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<GroupSettlement>(
      where: where?.call(GroupSettlement.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [GroupSettlement] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<GroupSettlementTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<GroupSettlement>(
      where: where(GroupSettlement.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
