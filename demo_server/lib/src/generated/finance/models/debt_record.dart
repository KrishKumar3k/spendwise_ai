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
import '../../finance/models/debt_direction.dart' as _igbfhff2;
import '../../finance/models/debt_status.dart' as _i9s4qi1g;

abstract class DebtRecord
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  DebtRecord._({
    this.id,
    required this.userId,
    required this.personName,
    this.personPhone,
    required this.direction,
    required this.principalMinor,
    int? repaidMinor,
    required this.reason,
    this.note,
    DateTime? occurredAt,
    this.dueDate,
    _i9s4qi1g.DebtStatus? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : repaidMinor = repaidMinor ?? 0,
       occurredAt = occurredAt ?? DateTime.now(),
       status = status ?? _i9s4qi1g.DebtStatus.pending,
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory DebtRecord({
    int? id,
    required _is.UuidValue userId,
    required String personName,
    String? personPhone,
    required _igbfhff2.DebtDirection direction,
    required int principalMinor,
    int? repaidMinor,
    required String reason,
    String? note,
    DateTime? occurredAt,
    DateTime? dueDate,
    _i9s4qi1g.DebtStatus? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _DebtRecordImpl;

  factory DebtRecord.fromJson(Map<String, dynamic> jsonSerialization) {
    return DebtRecord(
      id: jsonSerialization['id'] as int?,
      userId: _is.UuidValueJsonExtension.fromJson(jsonSerialization['userId']),
      personName: jsonSerialization['personName'] as String,
      personPhone: jsonSerialization['personPhone'] as String?,
      direction: _igbfhff2.DebtDirection.fromJson(
        (jsonSerialization['direction'] as String),
      ),
      principalMinor: jsonSerialization['principalMinor'] as int,
      repaidMinor: jsonSerialization['repaidMinor'] as int?,
      reason: jsonSerialization['reason'] as String,
      note: jsonSerialization['note'] as String?,
      occurredAt: jsonSerialization['occurredAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['occurredAt']),
      dueDate: jsonSerialization['dueDate'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['dueDate']),
      status: jsonSerialization['status'] == null
          ? null
          : _i9s4qi1g.DebtStatus.fromJson(
              (jsonSerialization['status'] as String),
            ),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  static final t = DebtRecordTable();

  static const db = DebtRecordRepository._();

  @override
  int? id;

  _is.UuidValue userId;

  String personName;

  String? personPhone;

  _igbfhff2.DebtDirection direction;

  int principalMinor;

  int repaidMinor;

  String reason;

  String? note;

  DateTime occurredAt;

  DateTime? dueDate;

  _i9s4qi1g.DebtStatus status;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [DebtRecord]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  DebtRecord copyWith({
    int? id,
    _is.UuidValue? userId,
    String? personName,
    String? personPhone,
    _igbfhff2.DebtDirection? direction,
    int? principalMinor,
    int? repaidMinor,
    String? reason,
    String? note,
    DateTime? occurredAt,
    DateTime? dueDate = const _is.$UndefinedDateTime(),
    _i9s4qi1g.DebtStatus? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DebtRecord',
      if (id != null) 'id': id,
      'userId': userId.toJson(),
      'personName': personName,
      if (personPhone != null) 'personPhone': personPhone,
      'direction': direction.toJson(),
      'principalMinor': principalMinor,
      'repaidMinor': repaidMinor,
      'reason': reason,
      if (note != null) 'note': note,
      'occurredAt': occurredAt.toJson(),
      if (dueDate != null) 'dueDate': dueDate?.toJson(),
      'status': status.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DebtRecord',
      if (id != null) 'id': id,
      'userId': userId.toJson(),
      'personName': personName,
      if (personPhone != null) 'personPhone': personPhone,
      'direction': direction.toJson(),
      'principalMinor': principalMinor,
      'repaidMinor': repaidMinor,
      'reason': reason,
      if (note != null) 'note': note,
      'occurredAt': occurredAt.toJson(),
      if (dueDate != null) 'dueDate': dueDate?.toJson(),
      'status': status.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static DebtRecordInclude include() {
    return DebtRecordInclude._();
  }

  static DebtRecordIncludeList includeList({
    _is.WhereExpressionBuilder<DebtRecordTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<DebtRecordTable>? orderBy,
    _is.OrderByListBuilder<DebtRecordTable>? orderByList,
    DebtRecordInclude? include,
  }) {
    return DebtRecordIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(DebtRecord.t),
      orderByList: orderByList?.call(DebtRecord.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _DebtRecordImpl extends DebtRecord {
  _DebtRecordImpl({
    int? id,
    required _is.UuidValue userId,
    required String personName,
    String? personPhone,
    required _igbfhff2.DebtDirection direction,
    required int principalMinor,
    int? repaidMinor,
    required String reason,
    String? note,
    DateTime? occurredAt,
    DateTime? dueDate,
    _i9s4qi1g.DebtStatus? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         userId: userId,
         personName: personName,
         personPhone: personPhone,
         direction: direction,
         principalMinor: principalMinor,
         repaidMinor: repaidMinor,
         reason: reason,
         note: note,
         occurredAt: occurredAt,
         dueDate: dueDate,
         status: status,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [DebtRecord]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  DebtRecord copyWith({
    Object? id = _Undefined,
    _is.UuidValue? userId,
    String? personName,
    Object? personPhone = _Undefined,
    _igbfhff2.DebtDirection? direction,
    int? principalMinor,
    int? repaidMinor,
    String? reason,
    Object? note = _Undefined,
    DateTime? occurredAt,
    DateTime? dueDate = const _is.$UndefinedDateTime(),
    _i9s4qi1g.DebtStatus? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return DebtRecord(
      id: id is int? ? id : this.id,
      userId: userId ?? this.userId,
      personName: personName ?? this.personName,
      personPhone: personPhone is String? ? personPhone : this.personPhone,
      direction: direction ?? this.direction,
      principalMinor: principalMinor ?? this.principalMinor,
      repaidMinor: repaidMinor ?? this.repaidMinor,
      reason: reason ?? this.reason,
      note: note is String? ? note : this.note,
      occurredAt: occurredAt ?? this.occurredAt,
      dueDate: dueDate is _is.UndefinedSentinel ? this.dueDate : dueDate,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class DebtRecordUpdateTable extends _is.UpdateTable<DebtRecordTable> {
  DebtRecordUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> userId(_is.UuidValue value) =>
      _is.ColumnValue(
        table.userId,
        value,
      );

  _is.ColumnValue<String, String> personName(String value) => _is.ColumnValue(
    table.personName,
    value,
  );

  _is.ColumnValue<String, String> personPhone(String? value) => _is.ColumnValue(
    table.personPhone,
    value,
  );

  _is.ColumnValue<_igbfhff2.DebtDirection, _igbfhff2.DebtDirection> direction(
    _igbfhff2.DebtDirection value,
  ) => _is.ColumnValue(
    table.direction,
    value,
  );

  _is.ColumnValue<int, int> principalMinor(int value) => _is.ColumnValue(
    table.principalMinor,
    value,
  );

  _is.ColumnValue<int, int> repaidMinor(int value) => _is.ColumnValue(
    table.repaidMinor,
    value,
  );

  _is.ColumnValue<String, String> reason(String value) => _is.ColumnValue(
    table.reason,
    value,
  );

  _is.ColumnValue<String, String> note(String? value) => _is.ColumnValue(
    table.note,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> occurredAt(DateTime value) =>
      _is.ColumnValue(
        table.occurredAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> dueDate(DateTime? value) =>
      _is.ColumnValue(
        table.dueDate,
        value,
      );

  _is.ColumnValue<_i9s4qi1g.DebtStatus, _i9s4qi1g.DebtStatus> status(
    _i9s4qi1g.DebtStatus value,
  ) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> updatedAt(DateTime value) =>
      _is.ColumnValue(
        table.updatedAt,
        value,
      );
}

class DebtRecordTable extends _is.Table<int?> {
  DebtRecordTable({super.tableRelation}) : super(tableName: 'debt_record') {
    updateTable = DebtRecordUpdateTable(this);
    userId = _is.ColumnUuid(
      'userId',
      this,
    );
    personName = _is.ColumnString(
      'personName',
      this,
    );
    personPhone = _is.ColumnString(
      'personPhone',
      this,
    );
    direction = _is.ColumnEnum(
      'direction',
      this,
      _is.EnumSerialization.byName,
    );
    principalMinor = _is.ColumnInt(
      'principalMinor',
      this,
    );
    repaidMinor = _is.ColumnInt(
      'repaidMinor',
      this,
      hasDefault: true,
    );
    reason = _is.ColumnString(
      'reason',
      this,
    );
    note = _is.ColumnString(
      'note',
      this,
    );
    occurredAt = _is.ColumnDateTime(
      'occurredAt',
      this,
      hasDefault: true,
    );
    dueDate = _is.ColumnDateTime(
      'dueDate',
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
    updatedAt = _is.ColumnDateTime(
      'updatedAt',
      this,
      hasDefault: true,
    );
  }

  late final DebtRecordUpdateTable updateTable;

  late final _is.ColumnUuid userId;

  late final _is.ColumnString personName;

  late final _is.ColumnString personPhone;

  late final _is.ColumnEnum<_igbfhff2.DebtDirection> direction;

  late final _is.ColumnInt principalMinor;

  late final _is.ColumnInt repaidMinor;

  late final _is.ColumnString reason;

  late final _is.ColumnString note;

  late final _is.ColumnDateTime occurredAt;

  late final _is.ColumnDateTime dueDate;

  late final _is.ColumnEnum<_i9s4qi1g.DebtStatus> status;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    userId,
    personName,
    personPhone,
    direction,
    principalMinor,
    repaidMinor,
    reason,
    note,
    occurredAt,
    dueDate,
    status,
    createdAt,
    updatedAt,
  ];
}

class DebtRecordInclude extends _is.IncludeObject {
  DebtRecordInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => DebtRecord.t;
}

class DebtRecordIncludeList extends _is.IncludeList {
  DebtRecordIncludeList._({
    _is.WhereExpressionBuilder<DebtRecordTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(DebtRecord.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => DebtRecord.t;
}

class DebtRecordRepository {
  const DebtRecordRepository._();

  /// Returns a list of [DebtRecord]s matching the given query parameters.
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
  Future<List<DebtRecord>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<DebtRecordTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<DebtRecordTable>? orderBy,
    _is.OrderByListBuilder<DebtRecordTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<DebtRecord>(
      where: where?.call(DebtRecord.t),
      orderBy: orderBy?.call(DebtRecord.t),
      orderByList: orderByList?.call(DebtRecord.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [DebtRecord]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `DebtRecord.t`.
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
  _ida.Stream<List<DebtRecord>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<DebtRecordTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<DebtRecordTable>? orderBy,
    _is.OrderByListBuilder<DebtRecordTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<DebtRecord>(
      where: where?.call(DebtRecord.t),
      orderBy: orderBy?.call(DebtRecord.t),
      orderByList: orderByList?.call(DebtRecord.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [DebtRecord] matching the given query parameters.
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
  Future<DebtRecord?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<DebtRecordTable>? where,
    int? offset,
    _is.OrderByBuilder<DebtRecordTable>? orderBy,
    _is.OrderByListBuilder<DebtRecordTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<DebtRecord>(
      where: where?.call(DebtRecord.t),
      orderBy: orderBy?.call(DebtRecord.t),
      orderByList: orderByList?.call(DebtRecord.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [DebtRecord] by its [id] or null if no such row exists.
  Future<DebtRecord?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<DebtRecord>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [DebtRecord]s in the list and returns the inserted rows.
  ///
  /// The returned [DebtRecord]s will have their `id` fields set.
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
  Future<List<DebtRecord>> insert(
    _is.DatabaseSession session,
    List<DebtRecord> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<DebtRecord>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [DebtRecord] and returns the inserted row.
  ///
  /// The returned [DebtRecord] will have its `id` field set.
  Future<DebtRecord> insertRow(
    _is.DatabaseSession session,
    DebtRecord row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<DebtRecord>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [DebtRecord]s in the list and returns the resulting rows.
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
  /// The returned [DebtRecord]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<DebtRecord>> upsert(
    _is.DatabaseSession session,
    List<DebtRecord> rows, {
    required _is.ColumnSelections<DebtRecordTable> conflictColumns,
    _is.ColumnSelections<DebtRecordTable>? updateColumns,
    _is.WhereExpressionBuilder<DebtRecordTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<DebtRecord>(
      rows,
      conflictColumns: conflictColumns(DebtRecord.t),
      updateColumns: updateColumns?.call(DebtRecord.t),
      updateWhere: updateWhere?.call(DebtRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [DebtRecord] and returns the resulting row.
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
  /// The returned [DebtRecord] will have its `id` field set.
  Future<DebtRecord?> upsertRow(
    _is.DatabaseSession session,
    DebtRecord row, {
    required _is.ColumnSelections<DebtRecordTable> conflictColumns,
    _is.ColumnSelections<DebtRecordTable>? updateColumns,
    _is.WhereExpressionBuilder<DebtRecordTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<DebtRecord>(
      row,
      conflictColumns: conflictColumns(DebtRecord.t),
      updateColumns: updateColumns?.call(DebtRecord.t),
      updateWhere: updateWhere?.call(DebtRecord.t),
      transaction: transaction,
    );
  }

  /// Updates all [DebtRecord]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<DebtRecord>> update(
    _is.DatabaseSession session,
    List<DebtRecord> rows, {
    _is.ColumnSelections<DebtRecordTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<DebtRecord>(
      rows,
      columns: columns?.call(DebtRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [DebtRecord]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<DebtRecord> updateRow(
    _is.DatabaseSession session,
    DebtRecord row, {
    _is.ColumnSelections<DebtRecordTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<DebtRecord>(
      row,
      columns: columns?.call(DebtRecord.t),
      transaction: transaction,
    );
  }

  /// Updates a single [DebtRecord] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<DebtRecord?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<DebtRecordUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<DebtRecord>(
      id,
      columnValues: columnValues(DebtRecord.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [DebtRecord]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<DebtRecord>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<DebtRecordUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<DebtRecordTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<DebtRecordTable>? orderBy,
    _is.OrderByListBuilder<DebtRecordTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<DebtRecord>(
      columnValues: columnValues(DebtRecord.t.updateTable),
      where: where(DebtRecord.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(DebtRecord.t),
      orderByList: orderByList?.call(DebtRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [DebtRecord]s in the list and returns the deleted rows.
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
  Future<List<DebtRecord>> delete(
    _is.DatabaseSession session,
    List<DebtRecord> rows, {
    _is.OrderByBuilder<DebtRecordTable>? orderBy,
    _is.OrderByListBuilder<DebtRecordTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<DebtRecord>(
      rows,
      orderBy: orderBy?.call(DebtRecord.t),
      orderByList: orderByList?.call(DebtRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [DebtRecord].
  Future<DebtRecord> deleteRow(
    _is.DatabaseSession session,
    DebtRecord row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<DebtRecord>(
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
  Future<List<DebtRecord>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<DebtRecordTable> where,
    _is.OrderByBuilder<DebtRecordTable>? orderBy,
    _is.OrderByListBuilder<DebtRecordTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<DebtRecord>(
      where: where(DebtRecord.t),
      orderBy: orderBy?.call(DebtRecord.t),
      orderByList: orderByList?.call(DebtRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<DebtRecordTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<DebtRecord>(
      where: where?.call(DebtRecord.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [DebtRecord] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<DebtRecordTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<DebtRecord>(
      where: where(DebtRecord.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
