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

abstract class DashboardSummary
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  DashboardSummary._({
    required this.totalBalanceMinor,
    required this.monthIncomeMinor,
    required this.monthExpenseMinor,
    required this.savingsMinor,
    required this.safeToSpendMinor,
    required this.receivableMinor,
    required this.payableMinor,
    required this.upcomingBills,
    required this.activeGoals,
    required this.unreadNotifications,
    required this.profileComplete,
    required this.currencyCode,
    required this.categorySpending,
  });

  factory DashboardSummary({
    required int totalBalanceMinor,
    required int monthIncomeMinor,
    required int monthExpenseMinor,
    required int savingsMinor,
    required int safeToSpendMinor,
    required int receivableMinor,
    required int payableMinor,
    required int upcomingBills,
    required int activeGoals,
    required int unreadNotifications,
    required bool profileComplete,
    required String currencyCode,
    required List<_i5kxr8ls.CategorySpend> categorySpending,
  }) = _DashboardSummaryImpl;

  factory DashboardSummary.fromJson(Map<String, dynamic> jsonSerialization) {
    return DashboardSummary(
      totalBalanceMinor: jsonSerialization['totalBalanceMinor'] as int,
      monthIncomeMinor: jsonSerialization['monthIncomeMinor'] as int,
      monthExpenseMinor: jsonSerialization['monthExpenseMinor'] as int,
      savingsMinor: jsonSerialization['savingsMinor'] as int,
      safeToSpendMinor: jsonSerialization['safeToSpendMinor'] as int,
      receivableMinor: jsonSerialization['receivableMinor'] as int,
      payableMinor: jsonSerialization['payableMinor'] as int,
      upcomingBills: jsonSerialization['upcomingBills'] as int,
      activeGoals: jsonSerialization['activeGoals'] as int,
      unreadNotifications: jsonSerialization['unreadNotifications'] as int,
      profileComplete: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['profileComplete'],
      ),
      currencyCode: jsonSerialization['currencyCode'] as String,
      categorySpending: _icwc2jo9.Protocol()
          .deserialize<List<_i5kxr8ls.CategorySpend>>(
            jsonSerialization['categorySpending'],
          ),
    );
  }

  int totalBalanceMinor;

  int monthIncomeMinor;

  int monthExpenseMinor;

  int savingsMinor;

  int safeToSpendMinor;

  int receivableMinor;

  int payableMinor;

  int upcomingBills;

  int activeGoals;

  int unreadNotifications;

  bool profileComplete;

  String currencyCode;

  List<_i5kxr8ls.CategorySpend> categorySpending;

  /// Returns a shallow copy of this [DashboardSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  DashboardSummary copyWith({
    int? totalBalanceMinor,
    int? monthIncomeMinor,
    int? monthExpenseMinor,
    int? savingsMinor,
    int? safeToSpendMinor,
    int? receivableMinor,
    int? payableMinor,
    int? upcomingBills,
    int? activeGoals,
    int? unreadNotifications,
    bool? profileComplete,
    String? currencyCode,
    List<_i5kxr8ls.CategorySpend>? categorySpending,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DashboardSummary',
      'totalBalanceMinor': totalBalanceMinor,
      'monthIncomeMinor': monthIncomeMinor,
      'monthExpenseMinor': monthExpenseMinor,
      'savingsMinor': savingsMinor,
      'safeToSpendMinor': safeToSpendMinor,
      'receivableMinor': receivableMinor,
      'payableMinor': payableMinor,
      'upcomingBills': upcomingBills,
      'activeGoals': activeGoals,
      'unreadNotifications': unreadNotifications,
      'profileComplete': profileComplete,
      'currencyCode': currencyCode,
      'categorySpending': categorySpending.toJson(
        valueToJson: (v) => v.toJson(),
      ),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DashboardSummary',
      'totalBalanceMinor': totalBalanceMinor,
      'monthIncomeMinor': monthIncomeMinor,
      'monthExpenseMinor': monthExpenseMinor,
      'savingsMinor': savingsMinor,
      'safeToSpendMinor': safeToSpendMinor,
      'receivableMinor': receivableMinor,
      'payableMinor': payableMinor,
      'upcomingBills': upcomingBills,
      'activeGoals': activeGoals,
      'unreadNotifications': unreadNotifications,
      'profileComplete': profileComplete,
      'currencyCode': currencyCode,
      'categorySpending': categorySpending.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _DashboardSummaryImpl extends DashboardSummary {
  _DashboardSummaryImpl({
    required int totalBalanceMinor,
    required int monthIncomeMinor,
    required int monthExpenseMinor,
    required int savingsMinor,
    required int safeToSpendMinor,
    required int receivableMinor,
    required int payableMinor,
    required int upcomingBills,
    required int activeGoals,
    required int unreadNotifications,
    required bool profileComplete,
    required String currencyCode,
    required List<_i5kxr8ls.CategorySpend> categorySpending,
  }) : super._(
         totalBalanceMinor: totalBalanceMinor,
         monthIncomeMinor: monthIncomeMinor,
         monthExpenseMinor: monthExpenseMinor,
         savingsMinor: savingsMinor,
         safeToSpendMinor: safeToSpendMinor,
         receivableMinor: receivableMinor,
         payableMinor: payableMinor,
         upcomingBills: upcomingBills,
         activeGoals: activeGoals,
         unreadNotifications: unreadNotifications,
         profileComplete: profileComplete,
         currencyCode: currencyCode,
         categorySpending: categorySpending,
       );

  /// Returns a shallow copy of this [DashboardSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  DashboardSummary copyWith({
    int? totalBalanceMinor,
    int? monthIncomeMinor,
    int? monthExpenseMinor,
    int? savingsMinor,
    int? safeToSpendMinor,
    int? receivableMinor,
    int? payableMinor,
    int? upcomingBills,
    int? activeGoals,
    int? unreadNotifications,
    bool? profileComplete,
    String? currencyCode,
    List<_i5kxr8ls.CategorySpend>? categorySpending,
  }) {
    return DashboardSummary(
      totalBalanceMinor: totalBalanceMinor ?? this.totalBalanceMinor,
      monthIncomeMinor: monthIncomeMinor ?? this.monthIncomeMinor,
      monthExpenseMinor: monthExpenseMinor ?? this.monthExpenseMinor,
      savingsMinor: savingsMinor ?? this.savingsMinor,
      safeToSpendMinor: safeToSpendMinor ?? this.safeToSpendMinor,
      receivableMinor: receivableMinor ?? this.receivableMinor,
      payableMinor: payableMinor ?? this.payableMinor,
      upcomingBills: upcomingBills ?? this.upcomingBills,
      activeGoals: activeGoals ?? this.activeGoals,
      unreadNotifications: unreadNotifications ?? this.unreadNotifications,
      profileComplete: profileComplete ?? this.profileComplete,
      currencyCode: currencyCode ?? this.currencyCode,
      categorySpending:
          categorySpending ??
          this.categorySpending.map((e0) => e0.copyWith()).toList(),
    );
  }
}
