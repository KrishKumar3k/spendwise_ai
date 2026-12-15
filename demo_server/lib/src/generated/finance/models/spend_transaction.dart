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
import '../../finance/models/transaction_type.dart' as _izk1r4m7;

abstract class SpendTransaction
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  SpendTransaction._({
    this.id,
    required this.userId,
    this.walletId,
    this.toWalletId,
    this.categoryId,
    required this.amountMinor,
    _izk1r4m7.TransactionType? type,
    required this.description,
    this.merchant,
    this.note,
    DateTime? occurredAt,
    DateTime? createdAt,
    this.receiptUrl,
  }) : type = type ?? _izk1r4m7.TransactionType.expense,
       occurredAt = occurredAt ?? DateTime.now(),
       createdAt = createdAt ?? DateTime.now();

  factory SpendTransaction({
    int? id,
    required _is.UuidValue userId,
    int? walletId,
    int? toWalletId,
    int? categoryId,
    required int amountMinor,
    _izk1r4m7.TransactionType? type,
    required String description,
    String? merchant,
    String? note,
    DateTime? occurredAt,
    DateTime? createdAt,
    String? receiptUrl,
  }) = _SpendTransactionImpl;

  factory SpendTransaction.fromJson(Map<String, dynamic> jsonSerialization) {
    return SpendTransaction(
      id: jsonSerialization['id'] as int?,
      userId: _is.UuidValueJsonExtension.fromJson(jsonSerialization['userId']),
      walletId: jsonSerialization['walletId'] as int?,
      toWalletId: jsonSerialization['toWalletId'] as int?,
      categoryId: jsonSerialization['categoryId'] as int?,
      amountMinor: jsonSerialization['amountMinor'] as int,
      type: jsonSerialization['type'] == null
          ? null
          : _izk1r4m7.TransactionType.fromJson(
              (jsonSerialization['type'] as String),
            ),
      description: jsonSerialization['description'] as String,
      merchant: jsonSerialization['merchant'] as String?,
      note: jsonSerialization['note'] as String?,
      occurredAt: jsonSerialization['occurredAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['occurredAt']),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      receiptUrl: jsonSerialization['receiptUrl'] as String?,
    );
  }

  static final t = SpendTransactionTable();

  static const db = SpendTransactionRepository._();

  @override
  int? id;

  _is.UuidValue userId;

  int? walletId;

  int? toWalletId;

  int? categoryId;

  int amountMinor;

  _izk1r4m7.TransactionType type;

  String description;

  String? merchant;

  String? note;

  DateTime occurredAt;

  DateTime createdAt;

  String? receiptUrl;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [SpendTransaction]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  SpendTransaction copyWith({
    int? id,
    _is.UuidValue? userId,
    int? walletId,
    int? toWalletId,
    int? categoryId,
    int? amountMinor,
    _izk1r4m7.TransactionType? type,
    String? description,
    String? merchant,
    String? note,
    DateTime? occurredAt,
    DateTime? createdAt,
    String? receiptUrl,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SpendTransaction',
      if (id != null) 'id': id,
      'userId': userId.toJson(),
      if (walletId != null) 'walletId': walletId,
      if (toWalletId != null) 'toWalletId': toWalletId,
      if (categoryId != null) 'categoryId': categoryId,
      'amountMinor': amountMinor,
      'type': type.toJson(),
      'description': description,
      if (merchant != null) 'merchant': merchant,
      if (note != null) 'note': note,
      'occurredAt': occurredAt.toJson(),
      'createdAt': createdAt.toJson(),
      if (receiptUrl != null) 'receiptUrl': receiptUrl,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SpendTransaction',
      if (id != null) 'id': id,
      'userId': userId.toJson(),
      if (walletId != null) 'walletId': walletId,
      if (toWalletId != null) 'toWalletId': toWalletId,
      if (categoryId != null) 'categoryId': categoryId,
      'amountMinor': amountMinor,
      'type': type.toJson(),
      'description': description,
      if (merchant != null) 'merchant': merchant,
      if (note != null) 'note': note,
      'occurredAt': occurredAt.toJson(),
      'createdAt': createdAt.toJson(),
      if (receiptUrl != null) 'receiptUrl': receiptUrl,
    };
  }

  static SpendTransactionInclude include() {
    return SpendTransactionInclude._();
  }

  static SpendTransactionIncludeList includeList({
    _is.WhereExpressionBuilder<SpendTransactionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SpendTransactionTable>? orderBy,
    _is.OrderByListBuilder<SpendTransactionTable>? orderByList,
    SpendTransactionInclude? include,
  }) {
    return SpendTransactionIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(SpendTransaction.t),
      orderByList: orderByList?.call(SpendTransaction.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _SpendTransactionImpl extends SpendTransaction {
  _SpendTransactionImpl({
    int? id,
    required _is.UuidValue userId,
    int? walletId,
    int? toWalletId,
    int? categoryId,
    required int amountMinor,
    _izk1r4m7.TransactionType? type,
    required String description,
    String? merchant,
    String? note,
    DateTime? occurredAt,
    DateTime? createdAt,
    String? receiptUrl,
  }) : super._(
         id: id,
         userId: userId,
         walletId: walletId,
         toWalletId: toWalletId,
         categoryId: categoryId,
         amountMinor: amountMinor,
         type: type,
         description: description,
         merchant: merchant,
         note: note,
         occurredAt: occurredAt,
         createdAt: createdAt,
         receiptUrl: receiptUrl,
       );

  /// Returns a shallow copy of this [SpendTransaction]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  SpendTransaction copyWith({
    Object? id = _Undefined,
    _is.UuidValue? userId,
    Object? walletId = _Undefined,
    Object? toWalletId = _Undefined,
    Object? categoryId = _Undefined,
    int? amountMinor,
    _izk1r4m7.TransactionType? type,
    String? description,
    Object? merchant = _Undefined,
    Object? note = _Undefined,
    DateTime? occurredAt,
    DateTime? createdAt,
    Object? receiptUrl = _Undefined,
  }) {
    return SpendTransaction(
      id: id is int? ? id : this.id,
      userId: userId ?? this.userId,
      walletId: walletId is int? ? walletId : this.walletId,
      toWalletId: toWalletId is int? ? toWalletId : this.toWalletId,
      categoryId: categoryId is int? ? categoryId : this.categoryId,
      amountMinor: amountMinor ?? this.amountMinor,
      type: type ?? this.type,
      description: description ?? this.description,
      merchant: merchant is String? ? merchant : this.merchant,
      note: note is String? ? note : this.note,
      occurredAt: occurredAt ?? this.occurredAt,
      createdAt: createdAt ?? this.createdAt,
      receiptUrl: receiptUrl is String? ? receiptUrl : this.receiptUrl,
    );
  }
}

class SpendTransactionUpdateTable
    extends _is.UpdateTable<SpendTransactionTable> {
  SpendTransactionUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> userId(_is.UuidValue value) =>
      _is.ColumnValue(
        table.userId,
        value,
      );

  _is.ColumnValue<int, int> walletId(int? value) => _is.ColumnValue(
    table.walletId,
    value,
  );

  _is.ColumnValue<int, int> toWalletId(int? value) => _is.ColumnValue(
    table.toWalletId,
    value,
  );

  _is.ColumnValue<int, int> categoryId(int? value) => _is.ColumnValue(
    table.categoryId,
    value,
  );

  _is.ColumnValue<int, int> amountMinor(int value) => _is.ColumnValue(
    table.amountMinor,
    value,
  );

  _is.ColumnValue<_izk1r4m7.TransactionType, _izk1r4m7.TransactionType> type(
    _izk1r4m7.TransactionType value,
  ) => _is.ColumnValue(
    table.type,
    value,
  );

  _is.ColumnValue<String, String> description(String value) => _is.ColumnValue(
    table.description,
    value,
  );

  _is.ColumnValue<String, String> merchant(String? value) => _is.ColumnValue(
    table.merchant,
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

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );

  _is.ColumnValue<String, String> receiptUrl(String? value) => _is.ColumnValue(
    table.receiptUrl,
    value,
  );
}

class SpendTransactionTable extends _is.Table<int?> {
  SpendTransactionTable({super.tableRelation})
    : super(tableName: 'spend_transaction') {
    updateTable = SpendTransactionUpdateTable(this);
    userId = _is.ColumnUuid(
      'userId',
      this,
    );
    walletId = _is.ColumnInt(
      'walletId',
      this,
    );
    toWalletId = _is.ColumnInt(
      'toWalletId',
      this,
    );
    categoryId = _is.ColumnInt(
      'categoryId',
      this,
    );
    amountMinor = _is.ColumnInt(
      'amountMinor',
      this,
    );
    type = _is.ColumnEnum(
      'type',
      this,
      _is.EnumSerialization.byName,
      hasDefault: true,
    );
    description = _is.ColumnString(
      'description',
      this,
    );
    merchant = _is.ColumnString(
      'merchant',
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
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
    receiptUrl = _is.ColumnString(
      'receiptUrl',
      this,
    );
  }

  late final SpendTransactionUpdateTable updateTable;

  late final _is.ColumnUuid userId;

  late final _is.ColumnInt walletId;

  late final _is.ColumnInt toWalletId;

  late final _is.ColumnInt categoryId;

  late final _is.ColumnInt amountMinor;

  late final _is.ColumnEnum<_izk1r4m7.TransactionType> type;

  late final _is.ColumnString description;

  late final _is.ColumnString merchant;

  late final _is.ColumnString note;

  late final _is.ColumnDateTime occurredAt;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnString receiptUrl;

  @override
  List<_is.Column> get columns => [
    id,
    userId,
    walletId,
    toWalletId,
    categoryId,
    amountMinor,
    type,
    description,
    merchant,
    note,
    occurredAt,
    createdAt,
    receiptUrl,
  ];
}

class SpendTransactionInclude extends _is.IncludeObject {
  SpendTransactionInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => SpendTransaction.t;
}

class SpendTransactionIncludeList extends _is.IncludeList {
  SpendTransactionIncludeList._({
    _is.WhereExpressionBuilder<SpendTransactionTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(SpendTransaction.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => SpendTransaction.t;
}

class SpendTransactionRepository {
  const SpendTransactionRepository._();

  /// Returns a list of [SpendTransaction]s matching the given query parameters.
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
  Future<List<SpendTransaction>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SpendTransactionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SpendTransactionTable>? orderBy,
    _is.OrderByListBuilder<SpendTransactionTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<SpendTransaction>(
      where: where?.call(SpendTransaction.t),
      orderBy: orderBy?.call(SpendTransaction.t),
      orderByList: orderByList?.call(SpendTransaction.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [SpendTransaction]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `SpendTransaction.t`.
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
  _ida.Stream<List<SpendTransaction>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SpendTransactionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SpendTransactionTable>? orderBy,
    _is.OrderByListBuilder<SpendTransactionTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<SpendTransaction>(
      where: where?.call(SpendTransaction.t),
      orderBy: orderBy?.call(SpendTransaction.t),
      orderByList: orderByList?.call(SpendTransaction.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [SpendTransaction] matching the given query parameters.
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
  Future<SpendTransaction?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SpendTransactionTable>? where,
    int? offset,
    _is.OrderByBuilder<SpendTransactionTable>? orderBy,
    _is.OrderByListBuilder<SpendTransactionTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<SpendTransaction>(
      where: where?.call(SpendTransaction.t),
      orderBy: orderBy?.call(SpendTransaction.t),
      orderByList: orderByList?.call(SpendTransaction.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [SpendTransaction] by its [id] or null if no such row exists.
  Future<SpendTransaction?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<SpendTransaction>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [SpendTransaction]s in the list and returns the inserted rows.
  ///
  /// The returned [SpendTransaction]s will have their `id` fields set.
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
  Future<List<SpendTransaction>> insert(
    _is.DatabaseSession session,
    List<SpendTransaction> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<SpendTransaction>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [SpendTransaction] and returns the inserted row.
  ///
  /// The returned [SpendTransaction] will have its `id` field set.
  Future<SpendTransaction> insertRow(
    _is.DatabaseSession session,
    SpendTransaction row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<SpendTransaction>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [SpendTransaction]s in the list and returns the resulting rows.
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
  /// The returned [SpendTransaction]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<SpendTransaction>> upsert(
    _is.DatabaseSession session,
    List<SpendTransaction> rows, {
    required _is.ColumnSelections<SpendTransactionTable> conflictColumns,
    _is.ColumnSelections<SpendTransactionTable>? updateColumns,
    _is.WhereExpressionBuilder<SpendTransactionTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<SpendTransaction>(
      rows,
      conflictColumns: conflictColumns(SpendTransaction.t),
      updateColumns: updateColumns?.call(SpendTransaction.t),
      updateWhere: updateWhere?.call(SpendTransaction.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [SpendTransaction] and returns the resulting row.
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
  /// The returned [SpendTransaction] will have its `id` field set.
  Future<SpendTransaction?> upsertRow(
    _is.DatabaseSession session,
    SpendTransaction row, {
    required _is.ColumnSelections<SpendTransactionTable> conflictColumns,
    _is.ColumnSelections<SpendTransactionTable>? updateColumns,
    _is.WhereExpressionBuilder<SpendTransactionTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<SpendTransaction>(
      row,
      conflictColumns: conflictColumns(SpendTransaction.t),
      updateColumns: updateColumns?.call(SpendTransaction.t),
      updateWhere: updateWhere?.call(SpendTransaction.t),
      transaction: transaction,
    );
  }

  /// Updates all [SpendTransaction]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<SpendTransaction>> update(
    _is.DatabaseSession session,
    List<SpendTransaction> rows, {
    _is.ColumnSelections<SpendTransactionTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<SpendTransaction>(
      rows,
      columns: columns?.call(SpendTransaction.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [SpendTransaction]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<SpendTransaction> updateRow(
    _is.DatabaseSession session,
    SpendTransaction row, {
    _is.ColumnSelections<SpendTransactionTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<SpendTransaction>(
      row,
      columns: columns?.call(SpendTransaction.t),
      transaction: transaction,
    );
  }

  /// Updates a single [SpendTransaction] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<SpendTransaction?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<SpendTransactionUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<SpendTransaction>(
      id,
      columnValues: columnValues(SpendTransaction.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [SpendTransaction]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<SpendTransaction>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<SpendTransactionUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<SpendTransactionTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SpendTransactionTable>? orderBy,
    _is.OrderByListBuilder<SpendTransactionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<SpendTransaction>(
      columnValues: columnValues(SpendTransaction.t.updateTable),
      where: where(SpendTransaction.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(SpendTransaction.t),
      orderByList: orderByList?.call(SpendTransaction.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [SpendTransaction]s in the list and returns the deleted rows.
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
  Future<List<SpendTransaction>> delete(
    _is.DatabaseSession session,
    List<SpendTransaction> rows, {
    _is.OrderByBuilder<SpendTransactionTable>? orderBy,
    _is.OrderByListBuilder<SpendTransactionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<SpendTransaction>(
      rows,
      orderBy: orderBy?.call(SpendTransaction.t),
      orderByList: orderByList?.call(SpendTransaction.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [SpendTransaction].
  Future<SpendTransaction> deleteRow(
    _is.DatabaseSession session,
    SpendTransaction row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<SpendTransaction>(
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
  Future<List<SpendTransaction>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<SpendTransactionTable> where,
    _is.OrderByBuilder<SpendTransactionTable>? orderBy,
    _is.OrderByListBuilder<SpendTransactionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<SpendTransaction>(
      where: where(SpendTransaction.t),
      orderBy: orderBy?.call(SpendTransaction.t),
      orderByList: orderByList?.call(SpendTransaction.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SpendTransactionTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<SpendTransaction>(
      where: where?.call(SpendTransaction.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [SpendTransaction] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<SpendTransactionTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<SpendTransaction>(
      where: where(SpendTransaction.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
