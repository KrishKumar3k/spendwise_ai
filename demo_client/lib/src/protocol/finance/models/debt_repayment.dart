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

abstract class DebtRepayment
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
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
    required _isc.UuidValue userId,
    required int debtId,
    required int amountMinor,
    String? note,
    DateTime? paidAt,
    DateTime? createdAt,
  }) = _DebtRepaymentImpl;

  factory DebtRepayment.fromJson(Map<String, dynamic> jsonSerialization) {
    return DebtRepayment(
      id: jsonSerialization['id'] as int?,
      userId: _isc.UuidValueJsonExtension.fromJson(jsonSerialization['userId']),
      debtId: jsonSerialization['debtId'] as int,
      amountMinor: jsonSerialization['amountMinor'] as int,
      note: jsonSerialization['note'] as String?,
      paidAt: jsonSerialization['paidAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['paidAt']),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  _isc.UuidValue userId;

  int debtId;

  int amountMinor;

  String? note;

  DateTime paidAt;

  DateTime createdAt;

  /// Returns a shallow copy of this [DebtRepayment]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  DebtRepayment copyWith({
    int? id,
    _isc.UuidValue? userId,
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

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _DebtRepaymentImpl extends DebtRepayment {
  _DebtRepaymentImpl({
    int? id,
    required _isc.UuidValue userId,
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
  @_isc.useResult
  @override
  DebtRepayment copyWith({
    Object? id = _Undefined,
    _isc.UuidValue? userId,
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
