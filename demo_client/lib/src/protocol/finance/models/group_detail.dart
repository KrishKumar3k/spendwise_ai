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
import '../../finance/models/group_member.dart' as _ibmhkxob;
import '../../finance/models/group_settlement.dart' as _imkn5rlt;
import '../../finance/models/member_balance.dart' as _i5ojnhh4;
import '../../finance/models/shared_expense.dart' as _i685z6f8;
import '../../finance/models/spend_group.dart' as _iinuv8jt;
import '../../finance/models/suggested_settlement.dart' as _i9sbxjh5;

abstract class GroupDetail
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  GroupDetail._({
    required this.group,
    required this.members,
    required this.expenses,
    required this.settlements,
    required this.balances,
    required this.suggestedSettlements,
  });

  factory GroupDetail({
    required _iinuv8jt.SpendGroup group,
    required List<_ibmhkxob.GroupMember> members,
    required List<_i685z6f8.SharedExpense> expenses,
    required List<_imkn5rlt.GroupSettlement> settlements,
    required List<_i5ojnhh4.MemberBalance> balances,
    required List<_i9sbxjh5.SuggestedSettlement> suggestedSettlements,
  }) = _GroupDetailImpl;

  factory GroupDetail.fromJson(Map<String, dynamic> jsonSerialization) {
    return GroupDetail(
      group: _icwc2jo9.Protocol().deserialize<_iinuv8jt.SpendGroup>(
        jsonSerialization['group'],
      ),
      members: _icwc2jo9.Protocol().deserialize<List<_ibmhkxob.GroupMember>>(
        jsonSerialization['members'],
      ),
      expenses: _icwc2jo9.Protocol().deserialize<List<_i685z6f8.SharedExpense>>(
        jsonSerialization['expenses'],
      ),
      settlements: _icwc2jo9.Protocol()
          .deserialize<List<_imkn5rlt.GroupSettlement>>(
            jsonSerialization['settlements'],
          ),
      balances: _icwc2jo9.Protocol().deserialize<List<_i5ojnhh4.MemberBalance>>(
        jsonSerialization['balances'],
      ),
      suggestedSettlements: _icwc2jo9.Protocol()
          .deserialize<List<_i9sbxjh5.SuggestedSettlement>>(
            jsonSerialization['suggestedSettlements'],
          ),
    );
  }

  _iinuv8jt.SpendGroup group;

  List<_ibmhkxob.GroupMember> members;

  List<_i685z6f8.SharedExpense> expenses;

  List<_imkn5rlt.GroupSettlement> settlements;

  List<_i5ojnhh4.MemberBalance> balances;

  List<_i9sbxjh5.SuggestedSettlement> suggestedSettlements;

  /// Returns a shallow copy of this [GroupDetail]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  GroupDetail copyWith({
    _iinuv8jt.SpendGroup? group,
    List<_ibmhkxob.GroupMember>? members,
    List<_i685z6f8.SharedExpense>? expenses,
    List<_imkn5rlt.GroupSettlement>? settlements,
    List<_i5ojnhh4.MemberBalance>? balances,
    List<_i9sbxjh5.SuggestedSettlement>? suggestedSettlements,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'GroupDetail',
      'group': group.toJson(),
      'members': members.toJson(valueToJson: (v) => v.toJson()),
      'expenses': expenses.toJson(valueToJson: (v) => v.toJson()),
      'settlements': settlements.toJson(valueToJson: (v) => v.toJson()),
      'balances': balances.toJson(valueToJson: (v) => v.toJson()),
      'suggestedSettlements': suggestedSettlements.toJson(
        valueToJson: (v) => v.toJson(),
      ),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'GroupDetail',
      'group': group.toJsonForProtocol(),
      'members': members.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'expenses': expenses.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'settlements': settlements.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'balances': balances.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'suggestedSettlements': suggestedSettlements.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _GroupDetailImpl extends GroupDetail {
  _GroupDetailImpl({
    required _iinuv8jt.SpendGroup group,
    required List<_ibmhkxob.GroupMember> members,
    required List<_i685z6f8.SharedExpense> expenses,
    required List<_imkn5rlt.GroupSettlement> settlements,
    required List<_i5ojnhh4.MemberBalance> balances,
    required List<_i9sbxjh5.SuggestedSettlement> suggestedSettlements,
  }) : super._(
         group: group,
         members: members,
         expenses: expenses,
         settlements: settlements,
         balances: balances,
         suggestedSettlements: suggestedSettlements,
       );

  /// Returns a shallow copy of this [GroupDetail]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  GroupDetail copyWith({
    _iinuv8jt.SpendGroup? group,
    List<_ibmhkxob.GroupMember>? members,
    List<_i685z6f8.SharedExpense>? expenses,
    List<_imkn5rlt.GroupSettlement>? settlements,
    List<_i5ojnhh4.MemberBalance>? balances,
    List<_i9sbxjh5.SuggestedSettlement>? suggestedSettlements,
  }) {
    return GroupDetail(
      group: group ?? this.group.copyWith(),
      members: members ?? this.members.map((e0) => e0.copyWith()).toList(),
      expenses: expenses ?? this.expenses.map((e0) => e0.copyWith()).toList(),
      settlements:
          settlements ?? this.settlements.map((e0) => e0.copyWith()).toList(),
      balances: balances ?? this.balances.map((e0) => e0.copyWith()).toList(),
      suggestedSettlements:
          suggestedSettlements ??
          this.suggestedSettlements.map((e0) => e0.copyWith()).toList(),
    );
  }
}
