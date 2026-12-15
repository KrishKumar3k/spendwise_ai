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
import '../../finance/models/split_type.dart' as _i6boiwra;

abstract class SharedExpense
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  SharedExpense._({
    this.id,
    required this.groupId,
    required this.paidByMemberId,
    required this.createdByUserId,
    required this.description,
    required this.amountMinor,
    _i6boiwra.SplitType? splitType,
    DateTime? createdAt,
  }) : splitType = splitType ?? _i6boiwra.SplitType.equal,
       createdAt = createdAt ?? DateTime.now();

  factory SharedExpense({
    int? id,
    required int groupId,
    required int paidByMemberId,
    required _is.UuidValue createdByUserId,
    required String description,
    required int amountMinor,
    _i6boiwra.SplitType? splitType,
    DateTime? createdAt,
  }) = _SharedExpenseImpl;

  factory SharedExpense.fromJson(Map<String, dynamic> jsonSerialization) {
    return SharedExpense(
      id: jsonSerialization['id'] as int?,
      groupId: jsonSerialization['groupId'] as int,
      paidByMemberId: jsonSerialization['paidByMemberId'] as int,
      createdByUserId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['createdByUserId'],
      ),
      description: jsonSerialization['description'] as String,
      amountMinor: jsonSerialization['amountMinor'] as int,
      splitType: jsonSerialization['splitType'] == null
          ? null
          : _i6boiwra.SplitType.fromJson(
              (jsonSerialization['splitType'] as String),
            ),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = SharedExpenseTable();

  static const db = SharedExpenseRepository._();

  @override
  int? id;

  int groupId;

  int paidByMemberId;

  _is.UuidValue createdByUserId;

  String description;

  int amountMinor;

  _i6boiwra.SplitType splitType;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [SharedExpense]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  SharedExpense copyWith({
    int? id,
    int? groupId,
    int? paidByMemberId,
    _is.UuidValue? createdByUserId,
    String? description,
    int? amountMinor,
    _i6boiwra.SplitType? splitType,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SharedExpense',
      if (id != null) 'id': id,
      'groupId': groupId,
      'paidByMemberId': paidByMemberId,
      'createdByUserId': createdByUserId.toJson(),
      'description': description,
      'amountMinor': amountMinor,
      'splitType': splitType.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SharedExpense',
      if (id != null) 'id': id,
      'groupId': groupId,
      'paidByMemberId': paidByMemberId,
      'createdByUserId': createdByUserId.toJson(),
      'description': description,
      'amountMinor': amountMinor,
      'splitType': splitType.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  static SharedExpenseInclude include() {
    return SharedExpenseInclude._();
  }

  static SharedExpenseIncludeList includeList({
    _is.WhereExpressionBuilder<SharedExpenseTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SharedExpenseTable>? orderBy,
    _is.OrderByListBuilder<SharedExpenseTable>? orderByList,
    SharedExpenseInclude? include,
  }) {
    return SharedExpenseIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(SharedExpense.t),
      orderByList: orderByList?.call(SharedExpense.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _SharedExpenseImpl extends SharedExpense {
  _SharedExpenseImpl({
    int? id,
    required int groupId,
    required int paidByMemberId,
    required _is.UuidValue createdByUserId,
    required String description,
    required int amountMinor,
    _i6boiwra.SplitType? splitType,
    DateTime? createdAt,
  }) : super._(
         id: id,
         groupId: groupId,
         paidByMemberId: paidByMemberId,
         createdByUserId: createdByUserId,
         description: description,
         amountMinor: amountMinor,
         splitType: splitType,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [SharedExpense]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  SharedExpense copyWith({
    Object? id = _Undefined,
    int? groupId,
    int? paidByMemberId,
    _is.UuidValue? createdByUserId,
    String? description,
    int? amountMinor,
    _i6boiwra.SplitType? splitType,
    DateTime? createdAt,
  }) {
    return SharedExpense(
      id: id is int? ? id : this.id,
      groupId: groupId ?? this.groupId,
      paidByMemberId: paidByMemberId ?? this.paidByMemberId,
      createdByUserId: createdByUserId ?? this.createdByUserId,
      description: description ?? this.description,
      amountMinor: amountMinor ?? this.amountMinor,
      splitType: splitType ?? this.splitType,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class SharedExpenseUpdateTable extends _is.UpdateTable<SharedExpenseTable> {
  SharedExpenseUpdateTable(super.table);

  _is.ColumnValue<int, int> groupId(int value) => _is.ColumnValue(
    table.groupId,
    value,
  );

  _is.ColumnValue<int, int> paidByMemberId(int value) => _is.ColumnValue(
    table.paidByMemberId,
    value,
  );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> createdByUserId(
    _is.UuidValue value,
  ) => _is.ColumnValue(
    table.createdByUserId,
    value,
  );

  _is.ColumnValue<String, String> description(String value) => _is.ColumnValue(
    table.description,
    value,
  );

  _is.ColumnValue<int, int> amountMinor(int value) => _is.ColumnValue(
    table.amountMinor,
    value,
  );

  _is.ColumnValue<_i6boiwra.SplitType, _i6boiwra.SplitType> splitType(
    _i6boiwra.SplitType value,
  ) => _is.ColumnValue(
    table.splitType,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class SharedExpenseTable extends _is.Table<int?> {
  SharedExpenseTable({super.tableRelation})
    : super(tableName: 'shared_expense') {
    updateTable = SharedExpenseUpdateTable(this);
    groupId = _is.ColumnInt(
      'groupId',
      this,
    );
    paidByMemberId = _is.ColumnInt(
      'paidByMemberId',
      this,
    );
    createdByUserId = _is.ColumnUuid(
      'createdByUserId',
      this,
    );
    description = _is.ColumnString(
      'description',
      this,
    );
    amountMinor = _is.ColumnInt(
      'amountMinor',
      this,
    );
    splitType = _is.ColumnEnum(
      'splitType',
      this,
      _is.EnumSerialization.byName,
      hasDefault: true,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final SharedExpenseUpdateTable updateTable;

  late final _is.ColumnInt groupId;

  late final _is.ColumnInt paidByMemberId;

  late final _is.ColumnUuid createdByUserId;

  late final _is.ColumnString description;

  late final _is.ColumnInt amountMinor;

  late final _is.ColumnEnum<_i6boiwra.SplitType> splitType;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    groupId,
    paidByMemberId,
    createdByUserId,
    description,
    amountMinor,
    splitType,
    createdAt,
  ];
}

class SharedExpenseInclude extends _is.IncludeObject {
  SharedExpenseInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => SharedExpense.t;
}

class SharedExpenseIncludeList extends _is.IncludeList {
  SharedExpenseIncludeList._({
    _is.WhereExpressionBuilder<SharedExpenseTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(SharedExpense.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => SharedExpense.t;
}

class SharedExpenseRepository {
  const SharedExpenseRepository._();

  /// Returns a list of [SharedExpense]s matching the given query parameters.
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
  Future<List<SharedExpense>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SharedExpenseTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SharedExpenseTable>? orderBy,
    _is.OrderByListBuilder<SharedExpenseTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<SharedExpense>(
      where: where?.call(SharedExpense.t),
      orderBy: orderBy?.call(SharedExpense.t),
      orderByList: orderByList?.call(SharedExpense.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [SharedExpense]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `SharedExpense.t`.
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
  _ida.Stream<List<SharedExpense>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SharedExpenseTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SharedExpenseTable>? orderBy,
    _is.OrderByListBuilder<SharedExpenseTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<SharedExpense>(
      where: where?.call(SharedExpense.t),
      orderBy: orderBy?.call(SharedExpense.t),
      orderByList: orderByList?.call(SharedExpense.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [SharedExpense] matching the given query parameters.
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
  Future<SharedExpense?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SharedExpenseTable>? where,
    int? offset,
    _is.OrderByBuilder<SharedExpenseTable>? orderBy,
    _is.OrderByListBuilder<SharedExpenseTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<SharedExpense>(
      where: where?.call(SharedExpense.t),
      orderBy: orderBy?.call(SharedExpense.t),
      orderByList: orderByList?.call(SharedExpense.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [SharedExpense] by its [id] or null if no such row exists.
  Future<SharedExpense?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<SharedExpense>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [SharedExpense]s in the list and returns the inserted rows.
  ///
  /// The returned [SharedExpense]s will have their `id` fields set.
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
  Future<List<SharedExpense>> insert(
    _is.DatabaseSession session,
    List<SharedExpense> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<SharedExpense>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [SharedExpense] and returns the inserted row.
  ///
  /// The returned [SharedExpense] will have its `id` field set.
  Future<SharedExpense> insertRow(
    _is.DatabaseSession session,
    SharedExpense row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<SharedExpense>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [SharedExpense]s in the list and returns the resulting rows.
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
  /// The returned [SharedExpense]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<SharedExpense>> upsert(
    _is.DatabaseSession session,
    List<SharedExpense> rows, {
    required _is.ColumnSelections<SharedExpenseTable> conflictColumns,
    _is.ColumnSelections<SharedExpenseTable>? updateColumns,
    _is.WhereExpressionBuilder<SharedExpenseTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<SharedExpense>(
      rows,
      conflictColumns: conflictColumns(SharedExpense.t),
      updateColumns: updateColumns?.call(SharedExpense.t),
      updateWhere: updateWhere?.call(SharedExpense.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [SharedExpense] and returns the resulting row.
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
  /// The returned [SharedExpense] will have its `id` field set.
  Future<SharedExpense?> upsertRow(
    _is.DatabaseSession session,
    SharedExpense row, {
    required _is.ColumnSelections<SharedExpenseTable> conflictColumns,
    _is.ColumnSelections<SharedExpenseTable>? updateColumns,
    _is.WhereExpressionBuilder<SharedExpenseTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<SharedExpense>(
      row,
      conflictColumns: conflictColumns(SharedExpense.t),
      updateColumns: updateColumns?.call(SharedExpense.t),
      updateWhere: updateWhere?.call(SharedExpense.t),
      transaction: transaction,
    );
  }

  /// Updates all [SharedExpense]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<SharedExpense>> update(
    _is.DatabaseSession session,
    List<SharedExpense> rows, {
    _is.ColumnSelections<SharedExpenseTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<SharedExpense>(
      rows,
      columns: columns?.call(SharedExpense.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [SharedExpense]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<SharedExpense> updateRow(
    _is.DatabaseSession session,
    SharedExpense row, {
    _is.ColumnSelections<SharedExpenseTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<SharedExpense>(
      row,
      columns: columns?.call(SharedExpense.t),
      transaction: transaction,
    );
  }

  /// Updates a single [SharedExpense] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<SharedExpense?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<SharedExpenseUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<SharedExpense>(
      id,
      columnValues: columnValues(SharedExpense.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [SharedExpense]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<SharedExpense>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<SharedExpenseUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<SharedExpenseTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SharedExpenseTable>? orderBy,
    _is.OrderByListBuilder<SharedExpenseTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<SharedExpense>(
      columnValues: columnValues(SharedExpense.t.updateTable),
      where: where(SharedExpense.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(SharedExpense.t),
      orderByList: orderByList?.call(SharedExpense.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [SharedExpense]s in the list and returns the deleted rows.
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
  Future<List<SharedExpense>> delete(
    _is.DatabaseSession session,
    List<SharedExpense> rows, {
    _is.OrderByBuilder<SharedExpenseTable>? orderBy,
    _is.OrderByListBuilder<SharedExpenseTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<SharedExpense>(
      rows,
      orderBy: orderBy?.call(SharedExpense.t),
      orderByList: orderByList?.call(SharedExpense.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [SharedExpense].
  Future<SharedExpense> deleteRow(
    _is.DatabaseSession session,
    SharedExpense row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<SharedExpense>(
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
  Future<List<SharedExpense>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<SharedExpenseTable> where,
    _is.OrderByBuilder<SharedExpenseTable>? orderBy,
    _is.OrderByListBuilder<SharedExpenseTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<SharedExpense>(
      where: where(SharedExpense.t),
      orderBy: orderBy?.call(SharedExpense.t),
      orderByList: orderByList?.call(SharedExpense.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SharedExpenseTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<SharedExpense>(
      where: where?.call(SharedExpense.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [SharedExpense] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<SharedExpenseTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<SharedExpense>(
      where: where(SharedExpense.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
