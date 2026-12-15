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
import '../../finance/models/insight_severity.dart' as _igo002is;

abstract class FinancialInsight
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  FinancialInsight._({
    this.id,
    required this.userId,
    required this.title,
    required this.body,
    _igo002is.InsightSeverity? severity,
    bool? isDismissed,
    DateTime? createdAt,
  }) : severity = severity ?? _igo002is.InsightSeverity.info,
       isDismissed = isDismissed ?? false,
       createdAt = createdAt ?? DateTime.now();

  factory FinancialInsight({
    int? id,
    required _is.UuidValue userId,
    required String title,
    required String body,
    _igo002is.InsightSeverity? severity,
    bool? isDismissed,
    DateTime? createdAt,
  }) = _FinancialInsightImpl;

  factory FinancialInsight.fromJson(Map<String, dynamic> jsonSerialization) {
    return FinancialInsight(
      id: jsonSerialization['id'] as int?,
      userId: _is.UuidValueJsonExtension.fromJson(jsonSerialization['userId']),
      title: jsonSerialization['title'] as String,
      body: jsonSerialization['body'] as String,
      severity: jsonSerialization['severity'] == null
          ? null
          : _igo002is.InsightSeverity.fromJson(
              (jsonSerialization['severity'] as String),
            ),
      isDismissed: jsonSerialization['isDismissed'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isDismissed']),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = FinancialInsightTable();

  static const db = FinancialInsightRepository._();

  @override
  int? id;

  _is.UuidValue userId;

  String title;

  String body;

  _igo002is.InsightSeverity severity;

  bool isDismissed;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [FinancialInsight]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  FinancialInsight copyWith({
    int? id,
    _is.UuidValue? userId,
    String? title,
    String? body,
    _igo002is.InsightSeverity? severity,
    bool? isDismissed,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'FinancialInsight',
      if (id != null) 'id': id,
      'userId': userId.toJson(),
      'title': title,
      'body': body,
      'severity': severity.toJson(),
      'isDismissed': isDismissed,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'FinancialInsight',
      if (id != null) 'id': id,
      'userId': userId.toJson(),
      'title': title,
      'body': body,
      'severity': severity.toJson(),
      'isDismissed': isDismissed,
      'createdAt': createdAt.toJson(),
    };
  }

  static FinancialInsightInclude include() {
    return FinancialInsightInclude._();
  }

  static FinancialInsightIncludeList includeList({
    _is.WhereExpressionBuilder<FinancialInsightTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<FinancialInsightTable>? orderBy,
    _is.OrderByListBuilder<FinancialInsightTable>? orderByList,
    FinancialInsightInclude? include,
  }) {
    return FinancialInsightIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(FinancialInsight.t),
      orderByList: orderByList?.call(FinancialInsight.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _FinancialInsightImpl extends FinancialInsight {
  _FinancialInsightImpl({
    int? id,
    required _is.UuidValue userId,
    required String title,
    required String body,
    _igo002is.InsightSeverity? severity,
    bool? isDismissed,
    DateTime? createdAt,
  }) : super._(
         id: id,
         userId: userId,
         title: title,
         body: body,
         severity: severity,
         isDismissed: isDismissed,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [FinancialInsight]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  FinancialInsight copyWith({
    Object? id = _Undefined,
    _is.UuidValue? userId,
    String? title,
    String? body,
    _igo002is.InsightSeverity? severity,
    bool? isDismissed,
    DateTime? createdAt,
  }) {
    return FinancialInsight(
      id: id is int? ? id : this.id,
      userId: userId ?? this.userId,
      title: title ?? this.title,
      body: body ?? this.body,
      severity: severity ?? this.severity,
      isDismissed: isDismissed ?? this.isDismissed,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class FinancialInsightUpdateTable
    extends _is.UpdateTable<FinancialInsightTable> {
  FinancialInsightUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> userId(_is.UuidValue value) =>
      _is.ColumnValue(
        table.userId,
        value,
      );

  _is.ColumnValue<String, String> title(String value) => _is.ColumnValue(
    table.title,
    value,
  );

  _is.ColumnValue<String, String> body(String value) => _is.ColumnValue(
    table.body,
    value,
  );

  _is.ColumnValue<_igo002is.InsightSeverity, _igo002is.InsightSeverity>
  severity(_igo002is.InsightSeverity value) => _is.ColumnValue(
    table.severity,
    value,
  );

  _is.ColumnValue<bool, bool> isDismissed(bool value) => _is.ColumnValue(
    table.isDismissed,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class FinancialInsightTable extends _is.Table<int?> {
  FinancialInsightTable({super.tableRelation})
    : super(tableName: 'financial_insight') {
    updateTable = FinancialInsightUpdateTable(this);
    userId = _is.ColumnUuid(
      'userId',
      this,
    );
    title = _is.ColumnString(
      'title',
      this,
    );
    body = _is.ColumnString(
      'body',
      this,
    );
    severity = _is.ColumnEnum(
      'severity',
      this,
      _is.EnumSerialization.byName,
      hasDefault: true,
    );
    isDismissed = _is.ColumnBool(
      'isDismissed',
      this,
      hasDefault: true,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final FinancialInsightUpdateTable updateTable;

  late final _is.ColumnUuid userId;

  late final _is.ColumnString title;

  late final _is.ColumnString body;

  late final _is.ColumnEnum<_igo002is.InsightSeverity> severity;

  late final _is.ColumnBool isDismissed;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    userId,
    title,
    body,
    severity,
    isDismissed,
    createdAt,
  ];
}

class FinancialInsightInclude extends _is.IncludeObject {
  FinancialInsightInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => FinancialInsight.t;
}

class FinancialInsightIncludeList extends _is.IncludeList {
  FinancialInsightIncludeList._({
    _is.WhereExpressionBuilder<FinancialInsightTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(FinancialInsight.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => FinancialInsight.t;
}

class FinancialInsightRepository {
  const FinancialInsightRepository._();

  /// Returns a list of [FinancialInsight]s matching the given query parameters.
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
  Future<List<FinancialInsight>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<FinancialInsightTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<FinancialInsightTable>? orderBy,
    _is.OrderByListBuilder<FinancialInsightTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<FinancialInsight>(
      where: where?.call(FinancialInsight.t),
      orderBy: orderBy?.call(FinancialInsight.t),
      orderByList: orderByList?.call(FinancialInsight.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [FinancialInsight]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `FinancialInsight.t`.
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
  _ida.Stream<List<FinancialInsight>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<FinancialInsightTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<FinancialInsightTable>? orderBy,
    _is.OrderByListBuilder<FinancialInsightTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<FinancialInsight>(
      where: where?.call(FinancialInsight.t),
      orderBy: orderBy?.call(FinancialInsight.t),
      orderByList: orderByList?.call(FinancialInsight.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [FinancialInsight] matching the given query parameters.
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
  Future<FinancialInsight?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<FinancialInsightTable>? where,
    int? offset,
    _is.OrderByBuilder<FinancialInsightTable>? orderBy,
    _is.OrderByListBuilder<FinancialInsightTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<FinancialInsight>(
      where: where?.call(FinancialInsight.t),
      orderBy: orderBy?.call(FinancialInsight.t),
      orderByList: orderByList?.call(FinancialInsight.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [FinancialInsight] by its [id] or null if no such row exists.
  Future<FinancialInsight?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<FinancialInsight>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [FinancialInsight]s in the list and returns the inserted rows.
  ///
  /// The returned [FinancialInsight]s will have their `id` fields set.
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
  Future<List<FinancialInsight>> insert(
    _is.DatabaseSession session,
    List<FinancialInsight> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<FinancialInsight>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [FinancialInsight] and returns the inserted row.
  ///
  /// The returned [FinancialInsight] will have its `id` field set.
  Future<FinancialInsight> insertRow(
    _is.DatabaseSession session,
    FinancialInsight row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<FinancialInsight>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [FinancialInsight]s in the list and returns the resulting rows.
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
  /// The returned [FinancialInsight]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<FinancialInsight>> upsert(
    _is.DatabaseSession session,
    List<FinancialInsight> rows, {
    required _is.ColumnSelections<FinancialInsightTable> conflictColumns,
    _is.ColumnSelections<FinancialInsightTable>? updateColumns,
    _is.WhereExpressionBuilder<FinancialInsightTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<FinancialInsight>(
      rows,
      conflictColumns: conflictColumns(FinancialInsight.t),
      updateColumns: updateColumns?.call(FinancialInsight.t),
      updateWhere: updateWhere?.call(FinancialInsight.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [FinancialInsight] and returns the resulting row.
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
  /// The returned [FinancialInsight] will have its `id` field set.
  Future<FinancialInsight?> upsertRow(
    _is.DatabaseSession session,
    FinancialInsight row, {
    required _is.ColumnSelections<FinancialInsightTable> conflictColumns,
    _is.ColumnSelections<FinancialInsightTable>? updateColumns,
    _is.WhereExpressionBuilder<FinancialInsightTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<FinancialInsight>(
      row,
      conflictColumns: conflictColumns(FinancialInsight.t),
      updateColumns: updateColumns?.call(FinancialInsight.t),
      updateWhere: updateWhere?.call(FinancialInsight.t),
      transaction: transaction,
    );
  }

  /// Updates all [FinancialInsight]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<FinancialInsight>> update(
    _is.DatabaseSession session,
    List<FinancialInsight> rows, {
    _is.ColumnSelections<FinancialInsightTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<FinancialInsight>(
      rows,
      columns: columns?.call(FinancialInsight.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [FinancialInsight]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<FinancialInsight> updateRow(
    _is.DatabaseSession session,
    FinancialInsight row, {
    _is.ColumnSelections<FinancialInsightTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<FinancialInsight>(
      row,
      columns: columns?.call(FinancialInsight.t),
      transaction: transaction,
    );
  }

  /// Updates a single [FinancialInsight] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<FinancialInsight?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<FinancialInsightUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<FinancialInsight>(
      id,
      columnValues: columnValues(FinancialInsight.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [FinancialInsight]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<FinancialInsight>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<FinancialInsightUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<FinancialInsightTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<FinancialInsightTable>? orderBy,
    _is.OrderByListBuilder<FinancialInsightTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<FinancialInsight>(
      columnValues: columnValues(FinancialInsight.t.updateTable),
      where: where(FinancialInsight.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(FinancialInsight.t),
      orderByList: orderByList?.call(FinancialInsight.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [FinancialInsight]s in the list and returns the deleted rows.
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
  Future<List<FinancialInsight>> delete(
    _is.DatabaseSession session,
    List<FinancialInsight> rows, {
    _is.OrderByBuilder<FinancialInsightTable>? orderBy,
    _is.OrderByListBuilder<FinancialInsightTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<FinancialInsight>(
      rows,
      orderBy: orderBy?.call(FinancialInsight.t),
      orderByList: orderByList?.call(FinancialInsight.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [FinancialInsight].
  Future<FinancialInsight> deleteRow(
    _is.DatabaseSession session,
    FinancialInsight row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<FinancialInsight>(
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
  Future<List<FinancialInsight>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<FinancialInsightTable> where,
    _is.OrderByBuilder<FinancialInsightTable>? orderBy,
    _is.OrderByListBuilder<FinancialInsightTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<FinancialInsight>(
      where: where(FinancialInsight.t),
      orderBy: orderBy?.call(FinancialInsight.t),
      orderByList: orderByList?.call(FinancialInsight.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<FinancialInsightTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<FinancialInsight>(
      where: where?.call(FinancialInsight.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [FinancialInsight] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<FinancialInsightTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<FinancialInsight>(
      where: where(FinancialInsight.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
