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

abstract class MemberBalance
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  MemberBalance._({
    required this.memberId,
    required this.displayName,
    required this.netMinor,
  });

  factory MemberBalance({
    required int memberId,
    required String displayName,
    required int netMinor,
  }) = _MemberBalanceImpl;

  factory MemberBalance.fromJson(Map<String, dynamic> jsonSerialization) {
    return MemberBalance(
      memberId: jsonSerialization['memberId'] as int,
      displayName: jsonSerialization['displayName'] as String,
      netMinor: jsonSerialization['netMinor'] as int,
    );
  }

  int memberId;

  String displayName;

  int netMinor;

  /// Returns a shallow copy of this [MemberBalance]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  MemberBalance copyWith({
    int? memberId,
    String? displayName,
    int? netMinor,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'MemberBalance',
      'memberId': memberId,
      'displayName': displayName,
      'netMinor': netMinor,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'MemberBalance',
      'memberId': memberId,
      'displayName': displayName,
      'netMinor': netMinor,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _MemberBalanceImpl extends MemberBalance {
  _MemberBalanceImpl({
    required int memberId,
    required String displayName,
    required int netMinor,
  }) : super._(
         memberId: memberId,
         displayName: displayName,
         netMinor: netMinor,
       );

  /// Returns a shallow copy of this [MemberBalance]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  MemberBalance copyWith({
    int? memberId,
    String? displayName,
    int? netMinor,
  }) {
    return MemberBalance(
      memberId: memberId ?? this.memberId,
      displayName: displayName ?? this.displayName,
      netMinor: netMinor ?? this.netMinor,
    );
  }
}
