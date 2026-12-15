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

abstract class BudgetStatus
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  BudgetStatus._({
    this.budgetId,
    this.categoryId,
    required this.name,
    required this.colorHex,
    required this.limitMinor,
    required this.spentMinor,
    required this.remainingMinor,
    required this.percentUsed,
    required this.isOverBudget,
  });

  factory BudgetStatus({
    int? budgetId,
    int? categoryId,
    required String name,
    required String colorHex,
    required int limitMinor,
    required int spentMinor,
    required int remainingMinor,
    required int percentUsed,
    required bool isOverBudget,
  }) = _BudgetStatusImpl;

  factory BudgetStatus.fromJson(Map<String, dynamic> jsonSerialization) {
    return BudgetStatus(
      budgetId: jsonSerialization['budgetId'] as int?,
      categoryId: jsonSerialization['categoryId'] as int?,
      name: jsonSerialization['name'] as String,
      colorHex: jsonSerialization['colorHex'] as String,
      limitMinor: jsonSerialization['limitMinor'] as int,
      spentMinor: jsonSerialization['spentMinor'] as int,
      remainingMinor: jsonSerialization['remainingMinor'] as int,
      percentUsed: jsonSerialization['percentUsed'] as int,
      isOverBudget: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['isOverBudget'],
      ),
    );
  }

  int? budgetId;

  int? categoryId;

  String name;

  String colorHex;

  int limitMinor;

  int spentMinor;

  int remainingMinor;

  int percentUsed;

  bool isOverBudget;

  /// Returns a shallow copy of this [BudgetStatus]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  BudgetStatus copyWith({
    int? budgetId,
    int? categoryId,
    String? name,
    String? colorHex,
    int? limitMinor,
    int? spentMinor,
    int? remainingMinor,
    int? percentUsed,
    bool? isOverBudget,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'BudgetStatus',
      if (budgetId != null) 'budgetId': budgetId,
      if (categoryId != null) 'categoryId': categoryId,
      'name': name,
      'colorHex': colorHex,
      'limitMinor': limitMinor,
      'spentMinor': spentMinor,
      'remainingMinor': remainingMinor,
      'percentUsed': percentUsed,
      'isOverBudget': isOverBudget,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'BudgetStatus',
      if (budgetId != null) 'budgetId': budgetId,
      if (categoryId != null) 'categoryId': categoryId,
      'name': name,
      'colorHex': colorHex,
      'limitMinor': limitMinor,
      'spentMinor': spentMinor,
      'remainingMinor': remainingMinor,
      'percentUsed': percentUsed,
      'isOverBudget': isOverBudget,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _BudgetStatusImpl extends BudgetStatus {
  _BudgetStatusImpl({
    int? budgetId,
    int? categoryId,
    required String name,
    required String colorHex,
    required int limitMinor,
    required int spentMinor,
    required int remainingMinor,
    required int percentUsed,
    required bool isOverBudget,
  }) : super._(
         budgetId: budgetId,
         categoryId: categoryId,
         name: name,
         colorHex: colorHex,
         limitMinor: limitMinor,
         spentMinor: spentMinor,
         remainingMinor: remainingMinor,
         percentUsed: percentUsed,
         isOverBudget: isOverBudget,
       );

  /// Returns a shallow copy of this [BudgetStatus]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  BudgetStatus copyWith({
    Object? budgetId = _Undefined,
    Object? categoryId = _Undefined,
    String? name,
    String? colorHex,
    int? limitMinor,
    int? spentMinor,
    int? remainingMinor,
    int? percentUsed,
    bool? isOverBudget,
  }) {
    return BudgetStatus(
      budgetId: budgetId is int? ? budgetId : this.budgetId,
      categoryId: categoryId is int? ? categoryId : this.categoryId,
      name: name ?? this.name,
      colorHex: colorHex ?? this.colorHex,
      limitMinor: limitMinor ?? this.limitMinor,
      spentMinor: spentMinor ?? this.spentMinor,
      remainingMinor: remainingMinor ?? this.remainingMinor,
      percentUsed: percentUsed ?? this.percentUsed,
      isOverBudget: isOverBudget ?? this.isOverBudget,
    );
  }
}
