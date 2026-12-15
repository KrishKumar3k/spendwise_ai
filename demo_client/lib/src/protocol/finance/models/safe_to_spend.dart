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

abstract class SafeToSpend
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  SafeToSpend._({
    required this.amountMinor,
    required this.dailyLimitMinor,
    required this.daysRemaining,
    required this.isOverspent,
    required this.explanation,
  });

  factory SafeToSpend({
    required int amountMinor,
    required int dailyLimitMinor,
    required int daysRemaining,
    required bool isOverspent,
    required String explanation,
  }) = _SafeToSpendImpl;

  factory SafeToSpend.fromJson(Map<String, dynamic> jsonSerialization) {
    return SafeToSpend(
      amountMinor: jsonSerialization['amountMinor'] as int,
      dailyLimitMinor: jsonSerialization['dailyLimitMinor'] as int,
      daysRemaining: jsonSerialization['daysRemaining'] as int,
      isOverspent: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['isOverspent'],
      ),
      explanation: jsonSerialization['explanation'] as String,
    );
  }

  int amountMinor;

  int dailyLimitMinor;

  int daysRemaining;

  bool isOverspent;

  String explanation;

  /// Returns a shallow copy of this [SafeToSpend]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  SafeToSpend copyWith({
    int? amountMinor,
    int? dailyLimitMinor,
    int? daysRemaining,
    bool? isOverspent,
    String? explanation,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SafeToSpend',
      'amountMinor': amountMinor,
      'dailyLimitMinor': dailyLimitMinor,
      'daysRemaining': daysRemaining,
      'isOverspent': isOverspent,
      'explanation': explanation,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SafeToSpend',
      'amountMinor': amountMinor,
      'dailyLimitMinor': dailyLimitMinor,
      'daysRemaining': daysRemaining,
      'isOverspent': isOverspent,
      'explanation': explanation,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _SafeToSpendImpl extends SafeToSpend {
  _SafeToSpendImpl({
    required int amountMinor,
    required int dailyLimitMinor,
    required int daysRemaining,
    required bool isOverspent,
    required String explanation,
  }) : super._(
         amountMinor: amountMinor,
         dailyLimitMinor: dailyLimitMinor,
         daysRemaining: daysRemaining,
         isOverspent: isOverspent,
         explanation: explanation,
       );

  /// Returns a shallow copy of this [SafeToSpend]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  SafeToSpend copyWith({
    int? amountMinor,
    int? dailyLimitMinor,
    int? daysRemaining,
    bool? isOverspent,
    String? explanation,
  }) {
    return SafeToSpend(
      amountMinor: amountMinor ?? this.amountMinor,
      dailyLimitMinor: dailyLimitMinor ?? this.dailyLimitMinor,
      daysRemaining: daysRemaining ?? this.daysRemaining,
      isOverspent: isOverspent ?? this.isOverspent,
      explanation: explanation ?? this.explanation,
    );
  }
}
