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

abstract class CategorySpend
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CategorySpend._({
    this.categoryId,
    required this.name,
    required this.colorHex,
    required this.spentMinor,
    this.limitMinor,
  });

  factory CategorySpend({
    int? categoryId,
    required String name,
    required String colorHex,
    required int spentMinor,
    int? limitMinor,
  }) = _CategorySpendImpl;

  factory CategorySpend.fromJson(Map<String, dynamic> jsonSerialization) {
    return CategorySpend(
      categoryId: jsonSerialization['categoryId'] as int?,
      name: jsonSerialization['name'] as String,
      colorHex: jsonSerialization['colorHex'] as String,
      spentMinor: jsonSerialization['spentMinor'] as int,
      limitMinor: jsonSerialization['limitMinor'] as int?,
    );
  }

  int? categoryId;

  String name;

  String colorHex;

  int spentMinor;

  int? limitMinor;

  /// Returns a shallow copy of this [CategorySpend]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CategorySpend copyWith({
    int? categoryId,
    String? name,
    String? colorHex,
    int? spentMinor,
    int? limitMinor,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CategorySpend',
      if (categoryId != null) 'categoryId': categoryId,
      'name': name,
      'colorHex': colorHex,
      'spentMinor': spentMinor,
      if (limitMinor != null) 'limitMinor': limitMinor,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CategorySpend',
      if (categoryId != null) 'categoryId': categoryId,
      'name': name,
      'colorHex': colorHex,
      'spentMinor': spentMinor,
      if (limitMinor != null) 'limitMinor': limitMinor,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CategorySpendImpl extends CategorySpend {
  _CategorySpendImpl({
    int? categoryId,
    required String name,
    required String colorHex,
    required int spentMinor,
    int? limitMinor,
  }) : super._(
         categoryId: categoryId,
         name: name,
         colorHex: colorHex,
         spentMinor: spentMinor,
         limitMinor: limitMinor,
       );

  /// Returns a shallow copy of this [CategorySpend]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CategorySpend copyWith({
    Object? categoryId = _Undefined,
    String? name,
    String? colorHex,
    int? spentMinor,
    Object? limitMinor = _Undefined,
  }) {
    return CategorySpend(
      categoryId: categoryId is int? ? categoryId : this.categoryId,
      name: name ?? this.name,
      colorHex: colorHex ?? this.colorHex,
      spentMinor: spentMinor ?? this.spentMinor,
      limitMinor: limitMinor is int? ? limitMinor : this.limitMinor,
    );
  }
}
