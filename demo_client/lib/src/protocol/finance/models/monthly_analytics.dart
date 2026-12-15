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
import 'package:demo_client/src/protocol/protocol.dart' as _icwc2jo9;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import '../../finance/models/category_spend.dart' as _i5kxr8ls;
import '../../finance/models/daily_spend.dart' as _i5v0b6tk;

abstract class MonthlyAnalytics
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  MonthlyAnalytics._({
    required this.monthKey,
    required this.incomeMinor,
    required this.expenseMinor,
    required this.netMinor,
    required this.savingsRatePercent,
    required this.transactionCount,
    this.topMerchant,
    required this.categorySpending,
    required this.dailySpending,
  });

  factory MonthlyAnalytics({
    required String monthKey,
    required int incomeMinor,
    required int expenseMinor,
    required int netMinor,
    required int savingsRatePercent,
    required int transactionCount,
    String? topMerchant,
    required List<_i5kxr8ls.CategorySpend> categorySpending,
    required List<_i5v0b6tk.DailySpend> dailySpending,
  }) = _MonthlyAnalyticsImpl;

  factory MonthlyAnalytics.fromJson(Map<String, dynamic> jsonSerialization) {
    return MonthlyAnalytics(
      monthKey: jsonSerialization['monthKey'] as String,
      incomeMinor: jsonSerialization['incomeMinor'] as int,
      expenseMinor: jsonSerialization['expenseMinor'] as int,
      netMinor: jsonSerialization['netMinor'] as int,
      savingsRatePercent: jsonSerialization['savingsRatePercent'] as int,
      transactionCount: jsonSerialization['transactionCount'] as int,
      topMerchant: jsonSerialization['topMerchant'] as String?,
      categorySpending: _icwc2jo9.Protocol()
          .deserialize<List<_i5kxr8ls.CategorySpend>>(
            jsonSerialization['categorySpending'],
          ),
      dailySpending: _icwc2jo9.Protocol()
          .deserialize<List<_i5v0b6tk.DailySpend>>(
            jsonSerialization['dailySpending'],
          ),
    );
  }

  String monthKey;

  int incomeMinor;

  int expenseMinor;

  int netMinor;

  int savingsRatePercent;

  int transactionCount;

  String? topMerchant;

  List<_i5kxr8ls.CategorySpend> categorySpending;

  List<_i5v0b6tk.DailySpend> dailySpending;

  /// Returns a shallow copy of this [MonthlyAnalytics]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  MonthlyAnalytics copyWith({
    String? monthKey,
    int? incomeMinor,
    int? expenseMinor,
    int? netMinor,
    int? savingsRatePercent,
    int? transactionCount,
    String? topMerchant,
    List<_i5kxr8ls.CategorySpend>? categorySpending,
    List<_i5v0b6tk.DailySpend>? dailySpending,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'MonthlyAnalytics',
      'monthKey': monthKey,
      'incomeMinor': incomeMinor,
      'expenseMinor': expenseMinor,
      'netMinor': netMinor,
      'savingsRatePercent': savingsRatePercent,
      'transactionCount': transactionCount,
      if (topMerchant != null) 'topMerchant': topMerchant,
      'categorySpending': categorySpending.toJson(
        valueToJson: (v) => v.toJson(),
      ),
      'dailySpending': dailySpending.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'MonthlyAnalytics',
      'monthKey': monthKey,
      'incomeMinor': incomeMinor,
      'expenseMinor': expenseMinor,
      'netMinor': netMinor,
      'savingsRatePercent': savingsRatePercent,
      'transactionCount': transactionCount,
      if (topMerchant != null) 'topMerchant': topMerchant,
      'categorySpending': categorySpending.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'dailySpending': dailySpending.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _MonthlyAnalyticsImpl extends MonthlyAnalytics {
  _MonthlyAnalyticsImpl({
    required String monthKey,
    required int incomeMinor,
    required int expenseMinor,
    required int netMinor,
    required int savingsRatePercent,
    required int transactionCount,
    String? topMerchant,
    required List<_i5kxr8ls.CategorySpend> categorySpending,
    required List<_i5v0b6tk.DailySpend> dailySpending,
  }) : super._(
         monthKey: monthKey,
         incomeMinor: incomeMinor,
         expenseMinor: expenseMinor,
         netMinor: netMinor,
         savingsRatePercent: savingsRatePercent,
         transactionCount: transactionCount,
         topMerchant: topMerchant,
         categorySpending: categorySpending,
         dailySpending: dailySpending,
       );

  /// Returns a shallow copy of this [MonthlyAnalytics]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  MonthlyAnalytics copyWith({
    String? monthKey,
    int? incomeMinor,
    int? expenseMinor,
    int? netMinor,
    int? savingsRatePercent,
    int? transactionCount,
    Object? topMerchant = _Undefined,
    List<_i5kxr8ls.CategorySpend>? categorySpending,
    List<_i5v0b6tk.DailySpend>? dailySpending,
  }) {
    return MonthlyAnalytics(
      monthKey: monthKey ?? this.monthKey,
      incomeMinor: incomeMinor ?? this.incomeMinor,
      expenseMinor: expenseMinor ?? this.expenseMinor,
      netMinor: netMinor ?? this.netMinor,
      savingsRatePercent: savingsRatePercent ?? this.savingsRatePercent,
      transactionCount: transactionCount ?? this.transactionCount,
      topMerchant: topMerchant is String? ? topMerchant : this.topMerchant,
      categorySpending:
          categorySpending ??
          this.categorySpending.map((e0) => e0.copyWith()).toList(),
      dailySpending:
          dailySpending ??
          this.dailySpending.map((e0) => e0.copyWith()).toList(),
    );
  }
}
