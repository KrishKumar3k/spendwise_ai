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

abstract class DebtSummary
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  DebtSummary._({
    required this.totalLentMinor,
    required this.totalBorrowedMinor,
    required this.receivableMinor,
    required this.payableMinor,
    required this.overdueReceivableMinor,
    required this.overduePayableMinor,
    required this.personCount,
  });

  factory DebtSummary({
    required int totalLentMinor,
    required int totalBorrowedMinor,
    required int receivableMinor,
    required int payableMinor,
    required int overdueReceivableMinor,
    required int overduePayableMinor,
    required int personCount,
  }) = _DebtSummaryImpl;

  factory DebtSummary.fromJson(Map<String, dynamic> jsonSerialization) {
    return DebtSummary(
      totalLentMinor: jsonSerialization['totalLentMinor'] as int,
      totalBorrowedMinor: jsonSerialization['totalBorrowedMinor'] as int,
      receivableMinor: jsonSerialization['receivableMinor'] as int,
      payableMinor: jsonSerialization['payableMinor'] as int,
      overdueReceivableMinor:
          jsonSerialization['overdueReceivableMinor'] as int,
      overduePayableMinor: jsonSerialization['overduePayableMinor'] as int,
      personCount: jsonSerialization['personCount'] as int,
    );
  }

  int totalLentMinor;

  int totalBorrowedMinor;

  int receivableMinor;

  int payableMinor;

  int overdueReceivableMinor;

  int overduePayableMinor;

  int personCount;

  /// Returns a shallow copy of this [DebtSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  DebtSummary copyWith({
    int? totalLentMinor,
    int? totalBorrowedMinor,
    int? receivableMinor,
    int? payableMinor,
    int? overdueReceivableMinor,
    int? overduePayableMinor,
    int? personCount,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DebtSummary',
      'totalLentMinor': totalLentMinor,
      'totalBorrowedMinor': totalBorrowedMinor,
      'receivableMinor': receivableMinor,
      'payableMinor': payableMinor,
      'overdueReceivableMinor': overdueReceivableMinor,
      'overduePayableMinor': overduePayableMinor,
      'personCount': personCount,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DebtSummary',
      'totalLentMinor': totalLentMinor,
      'totalBorrowedMinor': totalBorrowedMinor,
      'receivableMinor': receivableMinor,
      'payableMinor': payableMinor,
      'overdueReceivableMinor': overdueReceivableMinor,
      'overduePayableMinor': overduePayableMinor,
      'personCount': personCount,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _DebtSummaryImpl extends DebtSummary {
  _DebtSummaryImpl({
    required int totalLentMinor,
    required int totalBorrowedMinor,
    required int receivableMinor,
    required int payableMinor,
    required int overdueReceivableMinor,
    required int overduePayableMinor,
    required int personCount,
  }) : super._(
         totalLentMinor: totalLentMinor,
         totalBorrowedMinor: totalBorrowedMinor,
         receivableMinor: receivableMinor,
         payableMinor: payableMinor,
         overdueReceivableMinor: overdueReceivableMinor,
         overduePayableMinor: overduePayableMinor,
         personCount: personCount,
       );

  /// Returns a shallow copy of this [DebtSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  DebtSummary copyWith({
    int? totalLentMinor,
    int? totalBorrowedMinor,
    int? receivableMinor,
    int? payableMinor,
    int? overdueReceivableMinor,
    int? overduePayableMinor,
    int? personCount,
  }) {
    return DebtSummary(
      totalLentMinor: totalLentMinor ?? this.totalLentMinor,
      totalBorrowedMinor: totalBorrowedMinor ?? this.totalBorrowedMinor,
      receivableMinor: receivableMinor ?? this.receivableMinor,
      payableMinor: payableMinor ?? this.payableMinor,
      overdueReceivableMinor:
          overdueReceivableMinor ?? this.overdueReceivableMinor,
      overduePayableMinor: overduePayableMinor ?? this.overduePayableMinor,
      personCount: personCount ?? this.personCount,
    );
  }
}
