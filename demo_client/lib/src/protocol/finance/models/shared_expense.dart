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
import '../../finance/models/split_type.dart' as _i6boiwra;

abstract class SharedExpense
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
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
    required _isc.UuidValue createdByUserId,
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
      createdByUserId: _isc.UuidValueJsonExtension.fromJson(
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
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int groupId;

  int paidByMemberId;

  _isc.UuidValue createdByUserId;

  String description;

  int amountMinor;

  _i6boiwra.SplitType splitType;

  DateTime createdAt;

  /// Returns a shallow copy of this [SharedExpense]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  SharedExpense copyWith({
    int? id,
    int? groupId,
    int? paidByMemberId,
    _isc.UuidValue? createdByUserId,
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

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _SharedExpenseImpl extends SharedExpense {
  _SharedExpenseImpl({
    int? id,
    required int groupId,
    required int paidByMemberId,
    required _isc.UuidValue createdByUserId,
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
  @_isc.useResult
  @override
  SharedExpense copyWith({
    Object? id = _Undefined,
    int? groupId,
    int? paidByMemberId,
    _isc.UuidValue? createdByUserId,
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
