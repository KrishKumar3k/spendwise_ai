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
import '../../finance/models/bill_frequency.dart' as _iwlsfdo2;

abstract class RecurringBill
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  RecurringBill._({
    this.id,
    required this.userId,
    required this.name,
    required this.amountMinor,
    required this.dueDate,
    _iwlsfdo2.BillFrequency? frequency,
    int? reminderDaysBefore,
    bool? isPaid,
    this.lastPaidAt,
    DateTime? createdAt,
  }) : frequency = frequency ?? _iwlsfdo2.BillFrequency.monthly,
       reminderDaysBefore = reminderDaysBefore ?? 3,
       isPaid = isPaid ?? false,
       createdAt = createdAt ?? DateTime.now();

  factory RecurringBill({
    int? id,
    required _is.UuidValue userId,
    required String name,
    required int amountMinor,
    required DateTime dueDate,
    _iwlsfdo2.BillFrequency? frequency,
    int? reminderDaysBefore,
    bool? isPaid,
    DateTime? lastPaidAt,
    DateTime? createdAt,
  }) = _RecurringBillImpl;

  factory RecurringBill.fromJson(Map<String, dynamic> jsonSerialization) {
    return RecurringBill(
      id: jsonSerialization['id'] as int?,
      userId: _is.UuidValueJsonExtension.fromJson(jsonSerialization['userId']),
      name: jsonSerialization['name'] as String,
      amountMinor: jsonSerialization['amountMinor'] as int,
      dueDate: _is.DateTimeJsonExtension.fromJson(jsonSerialization['dueDate']),
      frequency: jsonSerialization['frequency'] == null
          ? null
          : _iwlsfdo2.BillFrequency.fromJson(
              (jsonSerialization['frequency'] as String),
            ),
      reminderDaysBefore: jsonSerialization['reminderDaysBefore'] as int?,
      isPaid: jsonSerialization['isPaid'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isPaid']),
      lastPaidAt: jsonSerialization['lastPaidAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['lastPaidAt']),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = RecurringBillTable();

  static const db = RecurringBillRepository._();

  @override
  int? id;

  _is.UuidValue userId;

  String name;

  int amountMinor;

  DateTime dueDate;

  _iwlsfdo2.BillFrequency frequency;

  int reminderDaysBefore;

  bool isPaid;

  DateTime? lastPaidAt;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [RecurringBill]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  RecurringBill copyWith({
    int? id,
    _is.UuidValue? userId,
    String? name,
    int? amountMinor,
    DateTime? dueDate,
    _iwlsfdo2.BillFrequency? frequency,
    int? reminderDaysBefore,
    bool? isPaid,
    DateTime? lastPaidAt = const _is.$UndefinedDateTime(),
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RecurringBill',
      if (id != null) 'id': id,
      'userId': userId.toJson(),
      'name': name,
      'amountMinor': amountMinor,
      'dueDate': dueDate.toJson(),
      'frequency': frequency.toJson(),
      'reminderDaysBefore': reminderDaysBefore,
      'isPaid': isPaid,
      if (lastPaidAt != null) 'lastPaidAt': lastPaidAt?.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RecurringBill',
      if (id != null) 'id': id,
      'userId': userId.toJson(),
      'name': name,
      'amountMinor': amountMinor,
      'dueDate': dueDate.toJson(),
      'frequency': frequency.toJson(),
      'reminderDaysBefore': reminderDaysBefore,
      'isPaid': isPaid,
      if (lastPaidAt != null) 'lastPaidAt': lastPaidAt?.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  static RecurringBillInclude include() {
    return RecurringBillInclude._();
  }

  static RecurringBillIncludeList includeList({
    _is.WhereExpressionBuilder<RecurringBillTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RecurringBillTable>? orderBy,
    _is.OrderByListBuilder<RecurringBillTable>? orderByList,
    RecurringBillInclude? include,
  }) {
    return RecurringBillIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RecurringBill.t),
      orderByList: orderByList?.call(RecurringBill.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RecurringBillImpl extends RecurringBill {
  _RecurringBillImpl({
    int? id,
    required _is.UuidValue userId,
    required String name,
    required int amountMinor,
    required DateTime dueDate,
    _iwlsfdo2.BillFrequency? frequency,
    int? reminderDaysBefore,
    bool? isPaid,
    DateTime? lastPaidAt,
    DateTime? createdAt,
  }) : super._(
         id: id,
         userId: userId,
         name: name,
         amountMinor: amountMinor,
         dueDate: dueDate,
         frequency: frequency,
         reminderDaysBefore: reminderDaysBefore,
         isPaid: isPaid,
         lastPaidAt: lastPaidAt,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [RecurringBill]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  RecurringBill copyWith({
    Object? id = _Undefined,
    _is.UuidValue? userId,
    String? name,
    int? amountMinor,
    DateTime? dueDate,
    _iwlsfdo2.BillFrequency? frequency,
    int? reminderDaysBefore,
    bool? isPaid,
    DateTime? lastPaidAt = const _is.$UndefinedDateTime(),
    DateTime? createdAt,
  }) {
    return RecurringBill(
      id: id is int? ? id : this.id,
      userId: userId ?? this.userId,
      name: name ?? this.name,
      amountMinor: amountMinor ?? this.amountMinor,
      dueDate: dueDate ?? this.dueDate,
      frequency: frequency ?? this.frequency,
      reminderDaysBefore: reminderDaysBefore ?? this.reminderDaysBefore,
      isPaid: isPaid ?? this.isPaid,
      lastPaidAt: lastPaidAt is _is.UndefinedSentinel
          ? this.lastPaidAt
          : lastPaidAt,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class RecurringBillUpdateTable extends _is.UpdateTable<RecurringBillTable> {
  RecurringBillUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> userId(_is.UuidValue value) =>
      _is.ColumnValue(
        table.userId,
        value,
      );

  _is.ColumnValue<String, String> name(String value) => _is.ColumnValue(
    table.name,
    value,
  );

  _is.ColumnValue<int, int> amountMinor(int value) => _is.ColumnValue(
    table.amountMinor,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> dueDate(DateTime value) =>
      _is.ColumnValue(
        table.dueDate,
        value,
      );

  _is.ColumnValue<_iwlsfdo2.BillFrequency, _iwlsfdo2.BillFrequency> frequency(
    _iwlsfdo2.BillFrequency value,
  ) => _is.ColumnValue(
    table.frequency,
    value,
  );

  _is.ColumnValue<int, int> reminderDaysBefore(int value) => _is.ColumnValue(
    table.reminderDaysBefore,
    value,
  );

  _is.ColumnValue<bool, bool> isPaid(bool value) => _is.ColumnValue(
    table.isPaid,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> lastPaidAt(DateTime? value) =>
      _is.ColumnValue(
        table.lastPaidAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class RecurringBillTable extends _is.Table<int?> {
  RecurringBillTable({super.tableRelation})
    : super(tableName: 'recurring_bill') {
    updateTable = RecurringBillUpdateTable(this);
    userId = _is.ColumnUuid(
      'userId',
      this,
    );
    name = _is.ColumnString(
      'name',
      this,
    );
    amountMinor = _is.ColumnInt(
      'amountMinor',
      this,
    );
    dueDate = _is.ColumnDateTime(
      'dueDate',
      this,
    );
    frequency = _is.ColumnEnum(
      'frequency',
      this,
      _is.EnumSerialization.byName,
      hasDefault: true,
    );
    reminderDaysBefore = _is.ColumnInt(
      'reminderDaysBefore',
      this,
      hasDefault: true,
    );
    isPaid = _is.ColumnBool(
      'isPaid',
      this,
      hasDefault: true,
    );
    lastPaidAt = _is.ColumnDateTime(
      'lastPaidAt',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final RecurringBillUpdateTable updateTable;

  late final _is.ColumnUuid userId;

  late final _is.ColumnString name;

  late final _is.ColumnInt amountMinor;

  late final _is.ColumnDateTime dueDate;

  late final _is.ColumnEnum<_iwlsfdo2.BillFrequency> frequency;

  late final _is.ColumnInt reminderDaysBefore;

  late final _is.ColumnBool isPaid;

  late final _is.ColumnDateTime lastPaidAt;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    userId,
    name,
    amountMinor,
    dueDate,
    frequency,
    reminderDaysBefore,
    isPaid,
    lastPaidAt,
    createdAt,
  ];
}

class RecurringBillInclude extends _is.IncludeObject {
  RecurringBillInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => RecurringBill.t;
}

class RecurringBillIncludeList extends _is.IncludeList {
  RecurringBillIncludeList._({
    _is.WhereExpressionBuilder<RecurringBillTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(RecurringBill.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => RecurringBill.t;
}

class RecurringBillRepository {
  const RecurringBillRepository._();

  /// Returns a list of [RecurringBill]s matching the given query parameters.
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
  Future<List<RecurringBill>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RecurringBillTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RecurringBillTable>? orderBy,
    _is.OrderByListBuilder<RecurringBillTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<RecurringBill>(
      where: where?.call(RecurringBill.t),
      orderBy: orderBy?.call(RecurringBill.t),
      orderByList: orderByList?.call(RecurringBill.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [RecurringBill]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `RecurringBill.t`.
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
  _ida.Stream<List<RecurringBill>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RecurringBillTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RecurringBillTable>? orderBy,
    _is.OrderByListBuilder<RecurringBillTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<RecurringBill>(
      where: where?.call(RecurringBill.t),
      orderBy: orderBy?.call(RecurringBill.t),
      orderByList: orderByList?.call(RecurringBill.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [RecurringBill] matching the given query parameters.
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
  Future<RecurringBill?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RecurringBillTable>? where,
    int? offset,
    _is.OrderByBuilder<RecurringBillTable>? orderBy,
    _is.OrderByListBuilder<RecurringBillTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<RecurringBill>(
      where: where?.call(RecurringBill.t),
      orderBy: orderBy?.call(RecurringBill.t),
      orderByList: orderByList?.call(RecurringBill.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [RecurringBill] by its [id] or null if no such row exists.
  Future<RecurringBill?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<RecurringBill>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [RecurringBill]s in the list and returns the inserted rows.
  ///
  /// The returned [RecurringBill]s will have their `id` fields set.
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
  Future<List<RecurringBill>> insert(
    _is.DatabaseSession session,
    List<RecurringBill> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<RecurringBill>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [RecurringBill] and returns the inserted row.
  ///
  /// The returned [RecurringBill] will have its `id` field set.
  Future<RecurringBill> insertRow(
    _is.DatabaseSession session,
    RecurringBill row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<RecurringBill>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [RecurringBill]s in the list and returns the resulting rows.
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
  /// The returned [RecurringBill]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RecurringBill>> upsert(
    _is.DatabaseSession session,
    List<RecurringBill> rows, {
    required _is.ColumnSelections<RecurringBillTable> conflictColumns,
    _is.ColumnSelections<RecurringBillTable>? updateColumns,
    _is.WhereExpressionBuilder<RecurringBillTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<RecurringBill>(
      rows,
      conflictColumns: conflictColumns(RecurringBill.t),
      updateColumns: updateColumns?.call(RecurringBill.t),
      updateWhere: updateWhere?.call(RecurringBill.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [RecurringBill] and returns the resulting row.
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
  /// The returned [RecurringBill] will have its `id` field set.
  Future<RecurringBill?> upsertRow(
    _is.DatabaseSession session,
    RecurringBill row, {
    required _is.ColumnSelections<RecurringBillTable> conflictColumns,
    _is.ColumnSelections<RecurringBillTable>? updateColumns,
    _is.WhereExpressionBuilder<RecurringBillTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<RecurringBill>(
      row,
      conflictColumns: conflictColumns(RecurringBill.t),
      updateColumns: updateColumns?.call(RecurringBill.t),
      updateWhere: updateWhere?.call(RecurringBill.t),
      transaction: transaction,
    );
  }

  /// Updates all [RecurringBill]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RecurringBill>> update(
    _is.DatabaseSession session,
    List<RecurringBill> rows, {
    _is.ColumnSelections<RecurringBillTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<RecurringBill>(
      rows,
      columns: columns?.call(RecurringBill.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [RecurringBill]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<RecurringBill> updateRow(
    _is.DatabaseSession session,
    RecurringBill row, {
    _is.ColumnSelections<RecurringBillTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<RecurringBill>(
      row,
      columns: columns?.call(RecurringBill.t),
      transaction: transaction,
    );
  }

  /// Updates a single [RecurringBill] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<RecurringBill?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<RecurringBillUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<RecurringBill>(
      id,
      columnValues: columnValues(RecurringBill.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [RecurringBill]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RecurringBill>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<RecurringBillUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<RecurringBillTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RecurringBillTable>? orderBy,
    _is.OrderByListBuilder<RecurringBillTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<RecurringBill>(
      columnValues: columnValues(RecurringBill.t.updateTable),
      where: where(RecurringBill.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RecurringBill.t),
      orderByList: orderByList?.call(RecurringBill.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [RecurringBill]s in the list and returns the deleted rows.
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
  Future<List<RecurringBill>> delete(
    _is.DatabaseSession session,
    List<RecurringBill> rows, {
    _is.OrderByBuilder<RecurringBillTable>? orderBy,
    _is.OrderByListBuilder<RecurringBillTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<RecurringBill>(
      rows,
      orderBy: orderBy?.call(RecurringBill.t),
      orderByList: orderByList?.call(RecurringBill.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [RecurringBill].
  Future<RecurringBill> deleteRow(
    _is.DatabaseSession session,
    RecurringBill row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<RecurringBill>(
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
  Future<List<RecurringBill>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RecurringBillTable> where,
    _is.OrderByBuilder<RecurringBillTable>? orderBy,
    _is.OrderByListBuilder<RecurringBillTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<RecurringBill>(
      where: where(RecurringBill.t),
      orderBy: orderBy?.call(RecurringBill.t),
      orderByList: orderByList?.call(RecurringBill.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RecurringBillTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<RecurringBill>(
      where: where?.call(RecurringBill.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [RecurringBill] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RecurringBillTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<RecurringBill>(
      where: where(RecurringBill.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
