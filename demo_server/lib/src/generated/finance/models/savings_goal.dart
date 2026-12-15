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
import '../../finance/models/goal_status.dart' as _iv2tx5q5;

abstract class SavingsGoal
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  SavingsGoal._({
    this.id,
    required this.userId,
    required this.name,
    required this.targetMinor,
    int? savedMinor,
    this.targetDate,
    _iv2tx5q5.GoalStatus? status,
    String? emoji,
    DateTime? createdAt,
  }) : savedMinor = savedMinor ?? 0,
       status = status ?? _iv2tx5q5.GoalStatus.active,
       emoji = emoji ?? 'target',
       createdAt = createdAt ?? DateTime.now();

  factory SavingsGoal({
    int? id,
    required _is.UuidValue userId,
    required String name,
    required int targetMinor,
    int? savedMinor,
    DateTime? targetDate,
    _iv2tx5q5.GoalStatus? status,
    String? emoji,
    DateTime? createdAt,
  }) = _SavingsGoalImpl;

  factory SavingsGoal.fromJson(Map<String, dynamic> jsonSerialization) {
    return SavingsGoal(
      id: jsonSerialization['id'] as int?,
      userId: _is.UuidValueJsonExtension.fromJson(jsonSerialization['userId']),
      name: jsonSerialization['name'] as String,
      targetMinor: jsonSerialization['targetMinor'] as int,
      savedMinor: jsonSerialization['savedMinor'] as int?,
      targetDate: jsonSerialization['targetDate'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['targetDate']),
      status: jsonSerialization['status'] == null
          ? null
          : _iv2tx5q5.GoalStatus.fromJson(
              (jsonSerialization['status'] as String),
            ),
      emoji: jsonSerialization['emoji'] as String?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = SavingsGoalTable();

  static const db = SavingsGoalRepository._();

  @override
  int? id;

  _is.UuidValue userId;

  String name;

  int targetMinor;

  int savedMinor;

  DateTime? targetDate;

  _iv2tx5q5.GoalStatus status;

  String emoji;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [SavingsGoal]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  SavingsGoal copyWith({
    int? id,
    _is.UuidValue? userId,
    String? name,
    int? targetMinor,
    int? savedMinor,
    DateTime? targetDate = const _is.$UndefinedDateTime(),
    _iv2tx5q5.GoalStatus? status,
    String? emoji,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SavingsGoal',
      if (id != null) 'id': id,
      'userId': userId.toJson(),
      'name': name,
      'targetMinor': targetMinor,
      'savedMinor': savedMinor,
      if (targetDate != null) 'targetDate': targetDate?.toJson(),
      'status': status.toJson(),
      'emoji': emoji,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SavingsGoal',
      if (id != null) 'id': id,
      'userId': userId.toJson(),
      'name': name,
      'targetMinor': targetMinor,
      'savedMinor': savedMinor,
      if (targetDate != null) 'targetDate': targetDate?.toJson(),
      'status': status.toJson(),
      'emoji': emoji,
      'createdAt': createdAt.toJson(),
    };
  }

  static SavingsGoalInclude include() {
    return SavingsGoalInclude._();
  }

  static SavingsGoalIncludeList includeList({
    _is.WhereExpressionBuilder<SavingsGoalTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SavingsGoalTable>? orderBy,
    _is.OrderByListBuilder<SavingsGoalTable>? orderByList,
    SavingsGoalInclude? include,
  }) {
    return SavingsGoalIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(SavingsGoal.t),
      orderByList: orderByList?.call(SavingsGoal.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _SavingsGoalImpl extends SavingsGoal {
  _SavingsGoalImpl({
    int? id,
    required _is.UuidValue userId,
    required String name,
    required int targetMinor,
    int? savedMinor,
    DateTime? targetDate,
    _iv2tx5q5.GoalStatus? status,
    String? emoji,
    DateTime? createdAt,
  }) : super._(
         id: id,
         userId: userId,
         name: name,
         targetMinor: targetMinor,
         savedMinor: savedMinor,
         targetDate: targetDate,
         status: status,
         emoji: emoji,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [SavingsGoal]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  SavingsGoal copyWith({
    Object? id = _Undefined,
    _is.UuidValue? userId,
    String? name,
    int? targetMinor,
    int? savedMinor,
    DateTime? targetDate = const _is.$UndefinedDateTime(),
    _iv2tx5q5.GoalStatus? status,
    String? emoji,
    DateTime? createdAt,
  }) {
    return SavingsGoal(
      id: id is int? ? id : this.id,
      userId: userId ?? this.userId,
      name: name ?? this.name,
      targetMinor: targetMinor ?? this.targetMinor,
      savedMinor: savedMinor ?? this.savedMinor,
      targetDate: targetDate is _is.UndefinedSentinel
          ? this.targetDate
          : targetDate,
      status: status ?? this.status,
      emoji: emoji ?? this.emoji,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class SavingsGoalUpdateTable extends _is.UpdateTable<SavingsGoalTable> {
  SavingsGoalUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> userId(_is.UuidValue value) =>
      _is.ColumnValue(
        table.userId,
        value,
      );

  _is.ColumnValue<String, String> name(String value) => _is.ColumnValue(
    table.name,
    value,
  );

  _is.ColumnValue<int, int> targetMinor(int value) => _is.ColumnValue(
    table.targetMinor,
    value,
  );

  _is.ColumnValue<int, int> savedMinor(int value) => _is.ColumnValue(
    table.savedMinor,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> targetDate(DateTime? value) =>
      _is.ColumnValue(
        table.targetDate,
        value,
      );

  _is.ColumnValue<_iv2tx5q5.GoalStatus, _iv2tx5q5.GoalStatus> status(
    _iv2tx5q5.GoalStatus value,
  ) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<String, String> emoji(String value) => _is.ColumnValue(
    table.emoji,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class SavingsGoalTable extends _is.Table<int?> {
  SavingsGoalTable({super.tableRelation}) : super(tableName: 'savings_goal') {
    updateTable = SavingsGoalUpdateTable(this);
    userId = _is.ColumnUuid(
      'userId',
      this,
    );
    name = _is.ColumnString(
      'name',
      this,
    );
    targetMinor = _is.ColumnInt(
      'targetMinor',
      this,
    );
    savedMinor = _is.ColumnInt(
      'savedMinor',
      this,
      hasDefault: true,
    );
    targetDate = _is.ColumnDateTime(
      'targetDate',
      this,
    );
    status = _is.ColumnEnum(
      'status',
      this,
      _is.EnumSerialization.byName,
      hasDefault: true,
    );
    emoji = _is.ColumnString(
      'emoji',
      this,
      hasDefault: true,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final SavingsGoalUpdateTable updateTable;

  late final _is.ColumnUuid userId;

  late final _is.ColumnString name;

  late final _is.ColumnInt targetMinor;

  late final _is.ColumnInt savedMinor;

  late final _is.ColumnDateTime targetDate;

  late final _is.ColumnEnum<_iv2tx5q5.GoalStatus> status;

  late final _is.ColumnString emoji;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    userId,
    name,
    targetMinor,
    savedMinor,
    targetDate,
    status,
    emoji,
    createdAt,
  ];
}

class SavingsGoalInclude extends _is.IncludeObject {
  SavingsGoalInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => SavingsGoal.t;
}

class SavingsGoalIncludeList extends _is.IncludeList {
  SavingsGoalIncludeList._({
    _is.WhereExpressionBuilder<SavingsGoalTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(SavingsGoal.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => SavingsGoal.t;
}

class SavingsGoalRepository {
  const SavingsGoalRepository._();

  /// Returns a list of [SavingsGoal]s matching the given query parameters.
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
  Future<List<SavingsGoal>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SavingsGoalTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SavingsGoalTable>? orderBy,
    _is.OrderByListBuilder<SavingsGoalTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<SavingsGoal>(
      where: where?.call(SavingsGoal.t),
      orderBy: orderBy?.call(SavingsGoal.t),
      orderByList: orderByList?.call(SavingsGoal.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [SavingsGoal]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `SavingsGoal.t`.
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
  _ida.Stream<List<SavingsGoal>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SavingsGoalTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SavingsGoalTable>? orderBy,
    _is.OrderByListBuilder<SavingsGoalTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<SavingsGoal>(
      where: where?.call(SavingsGoal.t),
      orderBy: orderBy?.call(SavingsGoal.t),
      orderByList: orderByList?.call(SavingsGoal.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [SavingsGoal] matching the given query parameters.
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
  Future<SavingsGoal?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SavingsGoalTable>? where,
    int? offset,
    _is.OrderByBuilder<SavingsGoalTable>? orderBy,
    _is.OrderByListBuilder<SavingsGoalTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<SavingsGoal>(
      where: where?.call(SavingsGoal.t),
      orderBy: orderBy?.call(SavingsGoal.t),
      orderByList: orderByList?.call(SavingsGoal.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [SavingsGoal] by its [id] or null if no such row exists.
  Future<SavingsGoal?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<SavingsGoal>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [SavingsGoal]s in the list and returns the inserted rows.
  ///
  /// The returned [SavingsGoal]s will have their `id` fields set.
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
  Future<List<SavingsGoal>> insert(
    _is.DatabaseSession session,
    List<SavingsGoal> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<SavingsGoal>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [SavingsGoal] and returns the inserted row.
  ///
  /// The returned [SavingsGoal] will have its `id` field set.
  Future<SavingsGoal> insertRow(
    _is.DatabaseSession session,
    SavingsGoal row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<SavingsGoal>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [SavingsGoal]s in the list and returns the resulting rows.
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
  /// The returned [SavingsGoal]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<SavingsGoal>> upsert(
    _is.DatabaseSession session,
    List<SavingsGoal> rows, {
    required _is.ColumnSelections<SavingsGoalTable> conflictColumns,
    _is.ColumnSelections<SavingsGoalTable>? updateColumns,
    _is.WhereExpressionBuilder<SavingsGoalTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<SavingsGoal>(
      rows,
      conflictColumns: conflictColumns(SavingsGoal.t),
      updateColumns: updateColumns?.call(SavingsGoal.t),
      updateWhere: updateWhere?.call(SavingsGoal.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [SavingsGoal] and returns the resulting row.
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
  /// The returned [SavingsGoal] will have its `id` field set.
  Future<SavingsGoal?> upsertRow(
    _is.DatabaseSession session,
    SavingsGoal row, {
    required _is.ColumnSelections<SavingsGoalTable> conflictColumns,
    _is.ColumnSelections<SavingsGoalTable>? updateColumns,
    _is.WhereExpressionBuilder<SavingsGoalTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<SavingsGoal>(
      row,
      conflictColumns: conflictColumns(SavingsGoal.t),
      updateColumns: updateColumns?.call(SavingsGoal.t),
      updateWhere: updateWhere?.call(SavingsGoal.t),
      transaction: transaction,
    );
  }

  /// Updates all [SavingsGoal]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<SavingsGoal>> update(
    _is.DatabaseSession session,
    List<SavingsGoal> rows, {
    _is.ColumnSelections<SavingsGoalTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<SavingsGoal>(
      rows,
      columns: columns?.call(SavingsGoal.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [SavingsGoal]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<SavingsGoal> updateRow(
    _is.DatabaseSession session,
    SavingsGoal row, {
    _is.ColumnSelections<SavingsGoalTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<SavingsGoal>(
      row,
      columns: columns?.call(SavingsGoal.t),
      transaction: transaction,
    );
  }

  /// Updates a single [SavingsGoal] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<SavingsGoal?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<SavingsGoalUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<SavingsGoal>(
      id,
      columnValues: columnValues(SavingsGoal.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [SavingsGoal]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<SavingsGoal>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<SavingsGoalUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<SavingsGoalTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SavingsGoalTable>? orderBy,
    _is.OrderByListBuilder<SavingsGoalTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<SavingsGoal>(
      columnValues: columnValues(SavingsGoal.t.updateTable),
      where: where(SavingsGoal.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(SavingsGoal.t),
      orderByList: orderByList?.call(SavingsGoal.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [SavingsGoal]s in the list and returns the deleted rows.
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
  Future<List<SavingsGoal>> delete(
    _is.DatabaseSession session,
    List<SavingsGoal> rows, {
    _is.OrderByBuilder<SavingsGoalTable>? orderBy,
    _is.OrderByListBuilder<SavingsGoalTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<SavingsGoal>(
      rows,
      orderBy: orderBy?.call(SavingsGoal.t),
      orderByList: orderByList?.call(SavingsGoal.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [SavingsGoal].
  Future<SavingsGoal> deleteRow(
    _is.DatabaseSession session,
    SavingsGoal row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<SavingsGoal>(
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
  Future<List<SavingsGoal>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<SavingsGoalTable> where,
    _is.OrderByBuilder<SavingsGoalTable>? orderBy,
    _is.OrderByListBuilder<SavingsGoalTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<SavingsGoal>(
      where: where(SavingsGoal.t),
      orderBy: orderBy?.call(SavingsGoal.t),
      orderByList: orderByList?.call(SavingsGoal.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SavingsGoalTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<SavingsGoal>(
      where: where?.call(SavingsGoal.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [SavingsGoal] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<SavingsGoalTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<SavingsGoal>(
      where: where(SavingsGoal.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
