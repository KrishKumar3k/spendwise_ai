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
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import '../../finance/models/transaction_type.dart' as _izk1r4m7;

abstract class SpendTransaction
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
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
    required _isc.UuidValue userId,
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
      userId: _isc.UuidValueJsonExtension.fromJson(jsonSerialization['userId']),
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
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['occurredAt'],
            ),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      receiptUrl: jsonSerialization['receiptUrl'] as String?,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  _isc.UuidValue userId;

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

  /// Returns a shallow copy of this [SpendTransaction]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  SpendTransaction copyWith({
    int? id,
    _isc.UuidValue? userId,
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

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _SpendTransactionImpl extends SpendTransaction {
  _SpendTransactionImpl({
    int? id,
    required _isc.UuidValue userId,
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
  @_isc.useResult
  @override
  SpendTransaction copyWith({
    Object? id = _Undefined,
    _isc.UuidValue? userId,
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
