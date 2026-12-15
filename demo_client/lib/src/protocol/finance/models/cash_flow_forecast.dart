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

abstract class CashFlowForecast
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CashFlowForecast._({
    required this.monthKey,
    required this.availableCashMinor,
    required this.expectedIncomeMinor,
    required this.spentSoFarMinor,
    required this.upcomingBillsMinor,
    required this.activeSubscriptionsMinor,
    required this.receivableMinor,
    required this.payableMinor,
    required this.projectedEndOfMonthMinor,
    required this.projectedSavingsMinor,
    required this.daysRemaining,
    required this.confidence,
    required this.assumptions,
  });

  factory CashFlowForecast({
    required String monthKey,
    required int availableCashMinor,
    required int expectedIncomeMinor,
    required int spentSoFarMinor,
    required int upcomingBillsMinor,
    required int activeSubscriptionsMinor,
    required int receivableMinor,
    required int payableMinor,
    required int projectedEndOfMonthMinor,
    required int projectedSavingsMinor,
    required int daysRemaining,
    required String confidence,
    required List<String> assumptions,
  }) = _CashFlowForecastImpl;

  factory CashFlowForecast.fromJson(Map<String, dynamic> jsonSerialization) {
    return CashFlowForecast(
      monthKey: jsonSerialization['monthKey'] as String,
      availableCashMinor: jsonSerialization['availableCashMinor'] as int,
      expectedIncomeMinor: jsonSerialization['expectedIncomeMinor'] as int,
      spentSoFarMinor: jsonSerialization['spentSoFarMinor'] as int,
      upcomingBillsMinor: jsonSerialization['upcomingBillsMinor'] as int,
      activeSubscriptionsMinor:
          jsonSerialization['activeSubscriptionsMinor'] as int,
      receivableMinor: jsonSerialization['receivableMinor'] as int,
      payableMinor: jsonSerialization['payableMinor'] as int,
      projectedEndOfMonthMinor:
          jsonSerialization['projectedEndOfMonthMinor'] as int,
      projectedSavingsMinor: jsonSerialization['projectedSavingsMinor'] as int,
      daysRemaining: jsonSerialization['daysRemaining'] as int,
      confidence: jsonSerialization['confidence'] as String,
      assumptions: _icwc2jo9.Protocol().deserialize<List<String>>(
        jsonSerialization['assumptions'],
      ),
    );
  }

  String monthKey;

  int availableCashMinor;

  int expectedIncomeMinor;

  int spentSoFarMinor;

  int upcomingBillsMinor;

  int activeSubscriptionsMinor;

  int receivableMinor;

  int payableMinor;

  int projectedEndOfMonthMinor;

  int projectedSavingsMinor;

  int daysRemaining;

  String confidence;

  List<String> assumptions;

  /// Returns a shallow copy of this [CashFlowForecast]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CashFlowForecast copyWith({
    String? monthKey,
    int? availableCashMinor,
    int? expectedIncomeMinor,
    int? spentSoFarMinor,
    int? upcomingBillsMinor,
    int? activeSubscriptionsMinor,
    int? receivableMinor,
    int? payableMinor,
    int? projectedEndOfMonthMinor,
    int? projectedSavingsMinor,
    int? daysRemaining,
    String? confidence,
    List<String>? assumptions,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CashFlowForecast',
      'monthKey': monthKey,
      'availableCashMinor': availableCashMinor,
      'expectedIncomeMinor': expectedIncomeMinor,
      'spentSoFarMinor': spentSoFarMinor,
      'upcomingBillsMinor': upcomingBillsMinor,
      'activeSubscriptionsMinor': activeSubscriptionsMinor,
      'receivableMinor': receivableMinor,
      'payableMinor': payableMinor,
      'projectedEndOfMonthMinor': projectedEndOfMonthMinor,
      'projectedSavingsMinor': projectedSavingsMinor,
      'daysRemaining': daysRemaining,
      'confidence': confidence,
      'assumptions': assumptions.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CashFlowForecast',
      'monthKey': monthKey,
      'availableCashMinor': availableCashMinor,
      'expectedIncomeMinor': expectedIncomeMinor,
      'spentSoFarMinor': spentSoFarMinor,
      'upcomingBillsMinor': upcomingBillsMinor,
      'activeSubscriptionsMinor': activeSubscriptionsMinor,
      'receivableMinor': receivableMinor,
      'payableMinor': payableMinor,
      'projectedEndOfMonthMinor': projectedEndOfMonthMinor,
      'projectedSavingsMinor': projectedSavingsMinor,
      'daysRemaining': daysRemaining,
      'confidence': confidence,
      'assumptions': assumptions.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _CashFlowForecastImpl extends CashFlowForecast {
  _CashFlowForecastImpl({
    required String monthKey,
    required int availableCashMinor,
    required int expectedIncomeMinor,
    required int spentSoFarMinor,
    required int upcomingBillsMinor,
    required int activeSubscriptionsMinor,
    required int receivableMinor,
    required int payableMinor,
    required int projectedEndOfMonthMinor,
    required int projectedSavingsMinor,
    required int daysRemaining,
    required String confidence,
    required List<String> assumptions,
  }) : super._(
         monthKey: monthKey,
         availableCashMinor: availableCashMinor,
         expectedIncomeMinor: expectedIncomeMinor,
         spentSoFarMinor: spentSoFarMinor,
         upcomingBillsMinor: upcomingBillsMinor,
         activeSubscriptionsMinor: activeSubscriptionsMinor,
         receivableMinor: receivableMinor,
         payableMinor: payableMinor,
         projectedEndOfMonthMinor: projectedEndOfMonthMinor,
         projectedSavingsMinor: projectedSavingsMinor,
         daysRemaining: daysRemaining,
         confidence: confidence,
         assumptions: assumptions,
       );

  /// Returns a shallow copy of this [CashFlowForecast]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CashFlowForecast copyWith({
    String? monthKey,
    int? availableCashMinor,
    int? expectedIncomeMinor,
    int? spentSoFarMinor,
    int? upcomingBillsMinor,
    int? activeSubscriptionsMinor,
    int? receivableMinor,
    int? payableMinor,
    int? projectedEndOfMonthMinor,
    int? projectedSavingsMinor,
    int? daysRemaining,
    String? confidence,
    List<String>? assumptions,
  }) {
    return CashFlowForecast(
      monthKey: monthKey ?? this.monthKey,
      availableCashMinor: availableCashMinor ?? this.availableCashMinor,
      expectedIncomeMinor: expectedIncomeMinor ?? this.expectedIncomeMinor,
      spentSoFarMinor: spentSoFarMinor ?? this.spentSoFarMinor,
      upcomingBillsMinor: upcomingBillsMinor ?? this.upcomingBillsMinor,
      activeSubscriptionsMinor:
          activeSubscriptionsMinor ?? this.activeSubscriptionsMinor,
      receivableMinor: receivableMinor ?? this.receivableMinor,
      payableMinor: payableMinor ?? this.payableMinor,
      projectedEndOfMonthMinor:
          projectedEndOfMonthMinor ?? this.projectedEndOfMonthMinor,
      projectedSavingsMinor:
          projectedSavingsMinor ?? this.projectedSavingsMinor,
      daysRemaining: daysRemaining ?? this.daysRemaining,
      confidence: confidence ?? this.confidence,
      assumptions: assumptions ?? this.assumptions.map((e0) => e0).toList(),
    );
  }
}
