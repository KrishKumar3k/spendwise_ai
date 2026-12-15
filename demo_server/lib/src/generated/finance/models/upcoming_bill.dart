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
import 'package:demo_server/src/generated/protocol.dart' as _ippdv4lq;
import 'package:serverpod/serverpod.dart' as _is;
import '../../finance/models/recurring_bill.dart' as _itrejnhf;

abstract class UpcomingBill
    implements _is.SerializableModel, _is.ProtocolSerialization {
  UpcomingBill._({
    required this.bill,
    required this.daysUntilDue,
    required this.reminderDue,
  });

  factory UpcomingBill({
    required _itrejnhf.RecurringBill bill,
    required int daysUntilDue,
    required bool reminderDue,
  }) = _UpcomingBillImpl;

  factory UpcomingBill.fromJson(Map<String, dynamic> jsonSerialization) {
    return UpcomingBill(
      bill: _ippdv4lq.Protocol().deserialize<_itrejnhf.RecurringBill>(
        jsonSerialization['bill'],
      ),
      daysUntilDue: jsonSerialization['daysUntilDue'] as int,
      reminderDue: _is.BoolJsonExtension.fromJson(
        jsonSerialization['reminderDue'],
      ),
    );
  }

  _itrejnhf.RecurringBill bill;

  int daysUntilDue;

  bool reminderDue;

  /// Returns a shallow copy of this [UpcomingBill]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  UpcomingBill copyWith({
    _itrejnhf.RecurringBill? bill,
    int? daysUntilDue,
    bool? reminderDue,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'UpcomingBill',
      'bill': bill.toJson(),
      'daysUntilDue': daysUntilDue,
      'reminderDue': reminderDue,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'UpcomingBill',
      'bill': bill.toJsonForProtocol(),
      'daysUntilDue': daysUntilDue,
      'reminderDue': reminderDue,
    };
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _UpcomingBillImpl extends UpcomingBill {
  _UpcomingBillImpl({
    required _itrejnhf.RecurringBill bill,
    required int daysUntilDue,
    required bool reminderDue,
  }) : super._(
         bill: bill,
         daysUntilDue: daysUntilDue,
         reminderDue: reminderDue,
       );

  /// Returns a shallow copy of this [UpcomingBill]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  UpcomingBill copyWith({
    _itrejnhf.RecurringBill? bill,
    int? daysUntilDue,
    bool? reminderDue,
  }) {
    return UpcomingBill(
      bill: bill ?? this.bill.copyWith(),
      daysUntilDue: daysUntilDue ?? this.daysUntilDue,
      reminderDue: reminderDue ?? this.reminderDue,
    );
  }
}
