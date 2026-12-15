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
import '../../finance/models/debt_record.dart' as _igu07hsu;

abstract class PersonDebtProfile
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  PersonDebtProfile._({
    required this.personName,
    this.personPhone,
    required this.totalLentMinor,
    required this.totalBorrowedMinor,
    required this.receivableMinor,
    required this.payableMinor,
    required this.records,
  });

  factory PersonDebtProfile({
    required String personName,
    String? personPhone,
    required int totalLentMinor,
    required int totalBorrowedMinor,
    required int receivableMinor,
    required int payableMinor,
    required List<_igu07hsu.DebtRecord> records,
  }) = _PersonDebtProfileImpl;

  factory PersonDebtProfile.fromJson(Map<String, dynamic> jsonSerialization) {
    return PersonDebtProfile(
      personName: jsonSerialization['personName'] as String,
      personPhone: jsonSerialization['personPhone'] as String?,
      totalLentMinor: jsonSerialization['totalLentMinor'] as int,
      totalBorrowedMinor: jsonSerialization['totalBorrowedMinor'] as int,
      receivableMinor: jsonSerialization['receivableMinor'] as int,
      payableMinor: jsonSerialization['payableMinor'] as int,
      records: _icwc2jo9.Protocol().deserialize<List<_igu07hsu.DebtRecord>>(
        jsonSerialization['records'],
      ),
    );
  }

  String personName;

  String? personPhone;

  int totalLentMinor;

  int totalBorrowedMinor;

  int receivableMinor;

  int payableMinor;

  List<_igu07hsu.DebtRecord> records;

  /// Returns a shallow copy of this [PersonDebtProfile]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  PersonDebtProfile copyWith({
    String? personName,
    String? personPhone,
    int? totalLentMinor,
    int? totalBorrowedMinor,
    int? receivableMinor,
    int? payableMinor,
    List<_igu07hsu.DebtRecord>? records,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PersonDebtProfile',
      'personName': personName,
      if (personPhone != null) 'personPhone': personPhone,
      'totalLentMinor': totalLentMinor,
      'totalBorrowedMinor': totalBorrowedMinor,
      'receivableMinor': receivableMinor,
      'payableMinor': payableMinor,
      'records': records.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PersonDebtProfile',
      'personName': personName,
      if (personPhone != null) 'personPhone': personPhone,
      'totalLentMinor': totalLentMinor,
      'totalBorrowedMinor': totalBorrowedMinor,
      'receivableMinor': receivableMinor,
      'payableMinor': payableMinor,
      'records': records.toJson(valueToJson: (v) => v.toJsonForProtocol()),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _PersonDebtProfileImpl extends PersonDebtProfile {
  _PersonDebtProfileImpl({
    required String personName,
    String? personPhone,
    required int totalLentMinor,
    required int totalBorrowedMinor,
    required int receivableMinor,
    required int payableMinor,
    required List<_igu07hsu.DebtRecord> records,
  }) : super._(
         personName: personName,
         personPhone: personPhone,
         totalLentMinor: totalLentMinor,
         totalBorrowedMinor: totalBorrowedMinor,
         receivableMinor: receivableMinor,
         payableMinor: payableMinor,
         records: records,
       );

  /// Returns a shallow copy of this [PersonDebtProfile]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  PersonDebtProfile copyWith({
    String? personName,
    Object? personPhone = _Undefined,
    int? totalLentMinor,
    int? totalBorrowedMinor,
    int? receivableMinor,
    int? payableMinor,
    List<_igu07hsu.DebtRecord>? records,
  }) {
    return PersonDebtProfile(
      personName: personName ?? this.personName,
      personPhone: personPhone is String? ? personPhone : this.personPhone,
      totalLentMinor: totalLentMinor ?? this.totalLentMinor,
      totalBorrowedMinor: totalBorrowedMinor ?? this.totalBorrowedMinor,
      receivableMinor: receivableMinor ?? this.receivableMinor,
      payableMinor: payableMinor ?? this.payableMinor,
      records: records ?? this.records.map((e0) => e0.copyWith()).toList(),
    );
  }
}
