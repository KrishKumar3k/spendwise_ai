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

abstract class DailySpend
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  DailySpend._({
    required this.date,
    required this.amountMinor,
  });

  factory DailySpend({
    required DateTime date,
    required int amountMinor,
  }) = _DailySpendImpl;

  factory DailySpend.fromJson(Map<String, dynamic> jsonSerialization) {
    return DailySpend(
      date: _isc.DateTimeJsonExtension.fromJson(jsonSerialization['date']),
      amountMinor: jsonSerialization['amountMinor'] as int,
    );
  }

  DateTime date;

  int amountMinor;

  /// Returns a shallow copy of this [DailySpend]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  DailySpend copyWith({
    DateTime? date,
    int? amountMinor,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DailySpend',
      'date': date.toJson(),
      'amountMinor': amountMinor,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DailySpend',
      'date': date.toJson(),
      'amountMinor': amountMinor,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _DailySpendImpl extends DailySpend {
  _DailySpendImpl({
    required DateTime date,
    required int amountMinor,
  }) : super._(
         date: date,
         amountMinor: amountMinor,
       );

  /// Returns a shallow copy of this [DailySpend]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  DailySpend copyWith({
    DateTime? date,
    int? amountMinor,
  }) {
    return DailySpend(
      date: date ?? this.date,
      amountMinor: amountMinor ?? this.amountMinor,
    );
  }
}
