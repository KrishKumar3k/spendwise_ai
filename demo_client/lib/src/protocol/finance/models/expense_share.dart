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

abstract class ExpenseShare
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ExpenseShare._({
    this.id,
    required this.expenseId,
    required this.memberId,
    required this.amountMinor,
    bool? isSettled,
    DateTime? createdAt,
  }) : isSettled = isSettled ?? false,
       createdAt = createdAt ?? DateTime.now();

  factory ExpenseShare({
    int? id,
    required int expenseId,
    required int memberId,
    required int amountMinor,
    bool? isSettled,
    DateTime? createdAt,
  }) = _ExpenseShareImpl;

  factory ExpenseShare.fromJson(Map<String, dynamic> jsonSerialization) {
    return ExpenseShare(
      id: jsonSerialization['id'] as int?,
      expenseId: jsonSerialization['expenseId'] as int,
      memberId: jsonSerialization['memberId'] as int,
      amountMinor: jsonSerialization['amountMinor'] as int,
      isSettled: jsonSerialization['isSettled'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isSettled']),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int expenseId;

  int memberId;

  int amountMinor;

  bool isSettled;

  DateTime createdAt;

  /// Returns a shallow copy of this [ExpenseShare]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ExpenseShare copyWith({
    int? id,
    int? expenseId,
    int? memberId,
    int? amountMinor,
    bool? isSettled,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ExpenseShare',
      if (id != null) 'id': id,
      'expenseId': expenseId,
      'memberId': memberId,
      'amountMinor': amountMinor,
      'isSettled': isSettled,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ExpenseShare',
      if (id != null) 'id': id,
      'expenseId': expenseId,
      'memberId': memberId,
      'amountMinor': amountMinor,
      'isSettled': isSettled,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ExpenseShareImpl extends ExpenseShare {
  _ExpenseShareImpl({
    int? id,
    required int expenseId,
    required int memberId,
    required int amountMinor,
    bool? isSettled,
    DateTime? createdAt,
  }) : super._(
         id: id,
         expenseId: expenseId,
         memberId: memberId,
         amountMinor: amountMinor,
         isSettled: isSettled,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [ExpenseShare]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ExpenseShare copyWith({
    Object? id = _Undefined,
    int? expenseId,
    int? memberId,
    int? amountMinor,
    bool? isSettled,
    DateTime? createdAt,
  }) {
    return ExpenseShare(
      id: id is int? ? id : this.id,
      expenseId: expenseId ?? this.expenseId,
      memberId: memberId ?? this.memberId,
      amountMinor: amountMinor ?? this.amountMinor,
      isSettled: isSettled ?? this.isSettled,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
