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

abstract class Budget
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Budget._({
    this.id,
    required this.userId,
    this.categoryId,
    required this.monthKey,
    required this.limitMinor,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory Budget({
    int? id,
    required _isc.UuidValue userId,
    int? categoryId,
    required String monthKey,
    required int limitMinor,
    DateTime? createdAt,
  }) = _BudgetImpl;

  factory Budget.fromJson(Map<String, dynamic> jsonSerialization) {
    return Budget(
      id: jsonSerialization['id'] as int?,
      userId: _isc.UuidValueJsonExtension.fromJson(jsonSerialization['userId']),
      categoryId: jsonSerialization['categoryId'] as int?,
      monthKey: jsonSerialization['monthKey'] as String,
      limitMinor: jsonSerialization['limitMinor'] as int,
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

  int? categoryId;

  String monthKey;

  int limitMinor;

  DateTime createdAt;

  /// Returns a shallow copy of this [Budget]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Budget copyWith({
    int? id,
    _isc.UuidValue? userId,
    int? categoryId,
    String? monthKey,
    int? limitMinor,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Budget',
      if (id != null) 'id': id,
      'userId': userId.toJson(),
      if (categoryId != null) 'categoryId': categoryId,
      'monthKey': monthKey,
      'limitMinor': limitMinor,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Budget',
      if (id != null) 'id': id,
      'userId': userId.toJson(),
      if (categoryId != null) 'categoryId': categoryId,
      'monthKey': monthKey,
      'limitMinor': limitMinor,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _BudgetImpl extends Budget {
  _BudgetImpl({
    int? id,
    required _isc.UuidValue userId,
    int? categoryId,
    required String monthKey,
    required int limitMinor,
    DateTime? createdAt,
  }) : super._(
         id: id,
         userId: userId,
         categoryId: categoryId,
         monthKey: monthKey,
         limitMinor: limitMinor,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [Budget]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Budget copyWith({
    Object? id = _Undefined,
    _isc.UuidValue? userId,
    Object? categoryId = _Undefined,
    String? monthKey,
    int? limitMinor,
    DateTime? createdAt,
  }) {
    return Budget(
      id: id is int? ? id : this.id,
      userId: userId ?? this.userId,
      categoryId: categoryId is int? ? categoryId : this.categoryId,
      monthKey: monthKey ?? this.monthKey,
      limitMinor: limitMinor ?? this.limitMinor,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
