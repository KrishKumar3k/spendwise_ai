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
import '../../finance/models/category_kind.dart' as _ia33x04g;

abstract class ExpenseCategory
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ExpenseCategory._({
    this.id,
    required this.userId,
    required this.name,
    String? icon,
    String? colorHex,
    this.monthlyLimitMinor,
    _ia33x04g.CategoryKind? kind,
    bool? isDefault,
    DateTime? createdAt,
  }) : icon = icon ?? 'category',
       colorHex = colorHex ?? '#146B4A',
       kind = kind ?? _ia33x04g.CategoryKind.expense,
       isDefault = isDefault ?? false,
       createdAt = createdAt ?? DateTime.now();

  factory ExpenseCategory({
    int? id,
    required _isc.UuidValue userId,
    required String name,
    String? icon,
    String? colorHex,
    int? monthlyLimitMinor,
    _ia33x04g.CategoryKind? kind,
    bool? isDefault,
    DateTime? createdAt,
  }) = _ExpenseCategoryImpl;

  factory ExpenseCategory.fromJson(Map<String, dynamic> jsonSerialization) {
    return ExpenseCategory(
      id: jsonSerialization['id'] as int?,
      userId: _isc.UuidValueJsonExtension.fromJson(jsonSerialization['userId']),
      name: jsonSerialization['name'] as String,
      icon: jsonSerialization['icon'] as String?,
      colorHex: jsonSerialization['colorHex'] as String?,
      monthlyLimitMinor: jsonSerialization['monthlyLimitMinor'] as int?,
      kind: jsonSerialization['kind'] == null
          ? null
          : _ia33x04g.CategoryKind.fromJson(
              (jsonSerialization['kind'] as String),
            ),
      isDefault: jsonSerialization['isDefault'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isDefault']),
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

  String name;

  String icon;

  String colorHex;

  int? monthlyLimitMinor;

  _ia33x04g.CategoryKind kind;

  bool isDefault;

  DateTime createdAt;

  /// Returns a shallow copy of this [ExpenseCategory]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ExpenseCategory copyWith({
    int? id,
    _isc.UuidValue? userId,
    String? name,
    String? icon,
    String? colorHex,
    int? monthlyLimitMinor,
    _ia33x04g.CategoryKind? kind,
    bool? isDefault,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ExpenseCategory',
      if (id != null) 'id': id,
      'userId': userId.toJson(),
      'name': name,
      'icon': icon,
      'colorHex': colorHex,
      if (monthlyLimitMinor != null) 'monthlyLimitMinor': monthlyLimitMinor,
      'kind': kind.toJson(),
      'isDefault': isDefault,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ExpenseCategory',
      if (id != null) 'id': id,
      'userId': userId.toJson(),
      'name': name,
      'icon': icon,
      'colorHex': colorHex,
      if (monthlyLimitMinor != null) 'monthlyLimitMinor': monthlyLimitMinor,
      'kind': kind.toJson(),
      'isDefault': isDefault,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ExpenseCategoryImpl extends ExpenseCategory {
  _ExpenseCategoryImpl({
    int? id,
    required _isc.UuidValue userId,
    required String name,
    String? icon,
    String? colorHex,
    int? monthlyLimitMinor,
    _ia33x04g.CategoryKind? kind,
    bool? isDefault,
    DateTime? createdAt,
  }) : super._(
         id: id,
         userId: userId,
         name: name,
         icon: icon,
         colorHex: colorHex,
         monthlyLimitMinor: monthlyLimitMinor,
         kind: kind,
         isDefault: isDefault,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [ExpenseCategory]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ExpenseCategory copyWith({
    Object? id = _Undefined,
    _isc.UuidValue? userId,
    String? name,
    String? icon,
    String? colorHex,
    Object? monthlyLimitMinor = _Undefined,
    _ia33x04g.CategoryKind? kind,
    bool? isDefault,
    DateTime? createdAt,
  }) {
    return ExpenseCategory(
      id: id is int? ? id : this.id,
      userId: userId ?? this.userId,
      name: name ?? this.name,
      icon: icon ?? this.icon,
      colorHex: colorHex ?? this.colorHex,
      monthlyLimitMinor: monthlyLimitMinor is int?
          ? monthlyLimitMinor
          : this.monthlyLimitMinor,
      kind: kind ?? this.kind,
      isDefault: isDefault ?? this.isDefault,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
