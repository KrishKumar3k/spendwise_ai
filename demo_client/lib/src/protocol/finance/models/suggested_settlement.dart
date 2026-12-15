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

abstract class SuggestedSettlement
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  SuggestedSettlement._({
    required this.fromMemberId,
    required this.fromMemberName,
    required this.toMemberId,
    required this.toMemberName,
    required this.amountMinor,
  });

  factory SuggestedSettlement({
    required int fromMemberId,
    required String fromMemberName,
    required int toMemberId,
    required String toMemberName,
    required int amountMinor,
  }) = _SuggestedSettlementImpl;

  factory SuggestedSettlement.fromJson(Map<String, dynamic> jsonSerialization) {
    return SuggestedSettlement(
      fromMemberId: jsonSerialization['fromMemberId'] as int,
      fromMemberName: jsonSerialization['fromMemberName'] as String,
      toMemberId: jsonSerialization['toMemberId'] as int,
      toMemberName: jsonSerialization['toMemberName'] as String,
      amountMinor: jsonSerialization['amountMinor'] as int,
    );
  }

  int fromMemberId;

  String fromMemberName;

  int toMemberId;

  String toMemberName;

  int amountMinor;

  /// Returns a shallow copy of this [SuggestedSettlement]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  SuggestedSettlement copyWith({
    int? fromMemberId,
    String? fromMemberName,
    int? toMemberId,
    String? toMemberName,
    int? amountMinor,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SuggestedSettlement',
      'fromMemberId': fromMemberId,
      'fromMemberName': fromMemberName,
      'toMemberId': toMemberId,
      'toMemberName': toMemberName,
      'amountMinor': amountMinor,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SuggestedSettlement',
      'fromMemberId': fromMemberId,
      'fromMemberName': fromMemberName,
      'toMemberId': toMemberId,
      'toMemberName': toMemberName,
      'amountMinor': amountMinor,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _SuggestedSettlementImpl extends SuggestedSettlement {
  _SuggestedSettlementImpl({
    required int fromMemberId,
    required String fromMemberName,
    required int toMemberId,
    required String toMemberName,
    required int amountMinor,
  }) : super._(
         fromMemberId: fromMemberId,
         fromMemberName: fromMemberName,
         toMemberId: toMemberId,
         toMemberName: toMemberName,
         amountMinor: amountMinor,
       );

  /// Returns a shallow copy of this [SuggestedSettlement]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  SuggestedSettlement copyWith({
    int? fromMemberId,
    String? fromMemberName,
    int? toMemberId,
    String? toMemberName,
    int? amountMinor,
  }) {
    return SuggestedSettlement(
      fromMemberId: fromMemberId ?? this.fromMemberId,
      fromMemberName: fromMemberName ?? this.fromMemberName,
      toMemberId: toMemberId ?? this.toMemberId,
      toMemberName: toMemberName ?? this.toMemberName,
      amountMinor: amountMinor ?? this.amountMinor,
    );
  }
}
