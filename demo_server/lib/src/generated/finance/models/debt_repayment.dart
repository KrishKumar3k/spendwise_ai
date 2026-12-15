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

abstract class DebtRepayment
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  DebtRepayment._({
    this.id,
    required this.userId,
    required this.debtId,
    required this.amountMinor,
    this.note,
    DateTime? paidAt,
    DateTime? createdAt,
  }) : paidAt = paidAt ?? DateTime.now(),
       createdAt = createdAt ?? DateTime.now();

  factory DebtRepayment({
    int? id,
    required _is.UuidValue userId,
    required int debtId,
    required int amountMinor,
    String? note,
    DateTime? paidAt,
    DateTime? createdAt,
  }) = _DebtRepaymentImpl;

  factory DebtRepayment.fromJson(Map<String, dynamic> jsonSerialization) {
    return DebtRepayment(
      id: jsonSerialization['id'] as int?,
      userId: _is.UuidValueJsonExtension.fromJson(jsonSerialization['userId']),
      debtId: jsonSerialization['debtId'] as int,
      amountMinor: jsonSerialization['amountMinor'] as int,
      note: jsonSerialization['note'] as String?,
      paidAt: jsonSerialization['paidAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['paidAt']),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = DebtRepaymentTable();

  static const db = DebtRepaymentRepository._();

  @override
  int? id;

  _is.UuidValue userId;

  int debtId;

  int amountMinor;

  String? note;

  DateTime paidAt;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [DebtRepayment]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  DebtRepayment copyWith({
    int? id,
    _is.UuidValue? userId,
    int? debtId,
    int? amountMinor,
    String? note,
    DateTime? paidAt,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DebtRepayment',
      if (id != null) 'id': id,
      'userId': userId.toJson(),
      'debtId': debtId,
      'amountMinor': amountMinor,
      if (note != null) 'note': note,
      'paidAt': paidAt.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DebtRepayment',
      if (id != null) 'id': id,
      'userId': userId.toJson(),
      'debtId': debtId,
      'amountMinor': amountMinor,
      if (note != null) 'note': note,
      'paidAt': paidAt.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  static DebtRepaymentInclude include() {
    return DebtRepaymentInclude._();
  }

  static DebtRepaymentIncludeList includeList({
    _is.WhereExpressionBuilder<DebtRepaymentTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<DebtRepaymentTable>? orderBy,
    _is.OrderByListBuilder<DebtRepaymentTable>? orderByList,
    DebtRepaymentInclude? include,
  }) {
    return DebtRepaymentIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(DebtRepayment.t),
      orderByList: orderByList?.call(DebtRepayment.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _DebtRepaymentImpl extends DebtRepayment {
  _DebtRepaymentImpl({
    int? id,
    required _is.UuidValue userId,
    required int debtId,
    required int amountMinor,
    String? note,
    DateTime? paidAt,
    DateTime? createdAt,
  }) : super._(
         id: id,
         userId: userId,
         debtId: debtId,
         amountMinor: amountMinor,
         note: note,
         paidAt: paidAt,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [DebtRepayment]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  DebtRepayment copyWith({
    Object? id = _Undefined,
    _is.UuidValue? userId,
    int? debtId,
    int? amountMinor,
    Object? note = _Undefined,
    DateTime? paidAt,
    DateTime? createdAt,
  }) {
    return DebtRepayment(
      id: id is int? ? id : this.id,
      userId: userId ?? this.userId,
      debtId: debtId ?? this.debtId,
      amountMinor: amountMinor ?? this.amountMinor,
      note: note is String? ? note : this.note,
      paidAt: paidAt ?? this.paidAt,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class DebtRepaymentUpdateTable extends _is.UpdateTable<DebtRepaymentTable> {
  DebtRepaymentUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> userId(_is.UuidValue value) =>
      _is.ColumnValue(
        table.userId,
        value,
      );

  _is.ColumnValue<int, int> debtId(int value) => _is.ColumnValue(
    table.debtId,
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

  _is.ColumnValue<DateTime, DateTime> paidAt(DateTime value) => _is.ColumnValue(
    table.paidAt,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class DebtRepaymentTable extends _is.Table<int?> {
  DebtRepaymentTable({super.tableRelation})
    : super(tableName: 'debt_repayment') {
    updateTable = DebtRepaymentUpdateTable(this);
    userId = _is.ColumnUuid(
      'userId',
      this,
    );
    debtId = _is.ColumnInt(
      'debtId',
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
    paidAt = _is.ColumnDateTime(
      'paidAt',
      this,
      hasDefault: true,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final DebtRepaymentUpdateTable updateTable;

  late final _is.ColumnUuid userId;

  late final _is.ColumnInt debtId;

  late final _is.ColumnInt amountMinor;

  late final _is.ColumnString note;

  late final _is.ColumnDateTime paidAt;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    userId,
    debtId,
    amountMinor,
    note,
    paidAt,
    createdAt,
  ];
}

class DebtRepaymentInclude extends _is.IncludeObject {
  DebtRepaymentInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => DebtRepayment.t;
}

class DebtRepaymentIncludeList extends _is.IncludeList {
  DebtRepaymentIncludeList._({
    _is.WhereExpressionBuilder<DebtRepaymentTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(DebtRepayment.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => DebtRepayment.t;
}

class DebtRepaymentRepository {
  const DebtRepaymentRepository._();

  /// Returns a list of [DebtRepayment]s matching the given query parameters.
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
  Future<List<DebtRepayment>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<DebtRepaymentTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<DebtRepaymentTable>? orderBy,
    _is.OrderByListBuilder<DebtRepaymentTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<DebtRepayment>(
      where: where?.call(DebtRepayment.t),
      orderBy: orderBy?.call(DebtRepayment.t),
      orderByList: orderByList?.call(DebtRepayment.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [DebtRepayment]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `DebtRepayment.t`.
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
  _ida.Stream<List<DebtRepayment>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<DebtRepaymentTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<DebtRepaymentTable>? orderBy,
    _is.OrderByListBuilder<DebtRepaymentTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<DebtRepayment>(
      where: where?.call(DebtRepayment.t),
      orderBy: orderBy?.call(DebtRepayment.t),
      orderByList: orderByList?.call(DebtRepayment.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [DebtRepayment] matching the given query parameters.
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
  Future<DebtRepayment?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<DebtRepaymentTable>? where,
    int? offset,
    _is.OrderByBuilder<DebtRepaymentTable>? orderBy,
    _is.OrderByListBuilder<DebtRepaymentTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<DebtRepayment>(
      where: where?.call(DebtRepayment.t),
      orderBy: orderBy?.call(DebtRepayment.t),
      orderByList: orderByList?.call(DebtRepayment.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [DebtRepayment] by its [id] or null if no such row exists.
  Future<DebtRepayment?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<DebtRepayment>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [DebtRepayment]s in the list and returns the inserted rows.
  ///
  /// The returned [DebtRepayment]s will have their `id` fields set.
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
  Future<List<DebtRepayment>> insert(
    _is.DatabaseSession session,
    List<DebtRepayment> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<DebtRepayment>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [DebtRepayment] and returns the inserted row.
  ///
  /// The returned [DebtRepayment] will have its `id` field set.
  Future<DebtRepayment> insertRow(
    _is.DatabaseSession session,
    DebtRepayment row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<DebtRepayment>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [DebtRepayment]s in the list and returns the resulting rows.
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
  /// The returned [DebtRepayment]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<DebtRepayment>> upsert(
    _is.DatabaseSession session,
    List<DebtRepayment> rows, {
    required _is.ColumnSelections<DebtRepaymentTable> conflictColumns,
    _is.ColumnSelections<DebtRepaymentTable>? updateColumns,
    _is.WhereExpressionBuilder<DebtRepaymentTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<DebtRepayment>(
      rows,
      conflictColumns: conflictColumns(DebtRepayment.t),
      updateColumns: updateColumns?.call(DebtRepayment.t),
      updateWhere: updateWhere?.call(DebtRepayment.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [DebtRepayment] and returns the resulting row.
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
  /// The returned [DebtRepayment] will have its `id` field set.
  Future<DebtRepayment?> upsertRow(
    _is.DatabaseSession session,
    DebtRepayment row, {
    required _is.ColumnSelections<DebtRepaymentTable> conflictColumns,
    _is.ColumnSelections<DebtRepaymentTable>? updateColumns,
    _is.WhereExpressionBuilder<DebtRepaymentTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<DebtRepayment>(
      row,
      conflictColumns: conflictColumns(DebtRepayment.t),
      updateColumns: updateColumns?.call(DebtRepayment.t),
      updateWhere: updateWhere?.call(DebtRepayment.t),
      transaction: transaction,
    );
  }

  /// Updates all [DebtRepayment]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<DebtRepayment>> update(
    _is.DatabaseSession session,
    List<DebtRepayment> rows, {
    _is.ColumnSelections<DebtRepaymentTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<DebtRepayment>(
      rows,
      columns: columns?.call(DebtRepayment.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [DebtRepayment]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<DebtRepayment> updateRow(
    _is.DatabaseSession session,
    DebtRepayment row, {
    _is.ColumnSelections<DebtRepaymentTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<DebtRepayment>(
      row,
      columns: columns?.call(DebtRepayment.t),
      transaction: transaction,
    );
  }

  /// Updates a single [DebtRepayment] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<DebtRepayment?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<DebtRepaymentUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<DebtRepayment>(
      id,
      columnValues: columnValues(DebtRepayment.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [DebtRepayment]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<DebtRepayment>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<DebtRepaymentUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<DebtRepaymentTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<DebtRepaymentTable>? orderBy,
    _is.OrderByListBuilder<DebtRepaymentTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<DebtRepayment>(
      columnValues: columnValues(DebtRepayment.t.updateTable),
      where: where(DebtRepayment.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(DebtRepayment.t),
      orderByList: orderByList?.call(DebtRepayment.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [DebtRepayment]s in the list and returns the deleted rows.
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
  Future<List<DebtRepayment>> delete(
    _is.DatabaseSession session,
    List<DebtRepayment> rows, {
    _is.OrderByBuilder<DebtRepaymentTable>? orderBy,
    _is.OrderByListBuilder<DebtRepaymentTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<DebtRepayment>(
      rows,
      orderBy: orderBy?.call(DebtRepayment.t),
      orderByList: orderByList?.call(DebtRepayment.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [DebtRepayment].
  Future<DebtRepayment> deleteRow(
    _is.DatabaseSession session,
    DebtRepayment row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<DebtRepayment>(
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
  Future<List<DebtRepayment>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<DebtRepaymentTable> where,
    _is.OrderByBuilder<DebtRepaymentTable>? orderBy,
    _is.OrderByListBuilder<DebtRepaymentTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<DebtRepayment>(
      where: where(DebtRepayment.t),
      orderBy: orderBy?.call(DebtRepayment.t),
      orderByList: orderByList?.call(DebtRepayment.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<DebtRepaymentTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<DebtRepayment>(
      where: where?.call(DebtRepayment.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [DebtRepayment] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<DebtRepaymentTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<DebtRepayment>(
      where: where(DebtRepayment.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
