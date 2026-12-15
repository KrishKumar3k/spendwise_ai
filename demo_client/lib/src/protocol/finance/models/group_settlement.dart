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

abstract class GroupSettlement
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  GroupSettlement._({
    this.id,
    required this.groupId,
    required this.fromMemberId,
    required this.toMemberId,
    required this.amountMinor,
    this.note,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory GroupSettlement({
    int? id,
    required int groupId,
    required int fromMemberId,
    required int toMemberId,
    required int amountMinor,
    String? note,
    DateTime? createdAt,
  }) = _GroupSettlementImpl;

  factory GroupSettlement.fromJson(Map<String, dynamic> jsonSerialization) {
    return GroupSettlement(
      id: jsonSerialization['id'] as int?,
      groupId: jsonSerialization['groupId'] as int,
      fromMemberId: jsonSerialization['fromMemberId'] as int,
      toMemberId: jsonSerialization['toMemberId'] as int,
      amountMinor: jsonSerialization['amountMinor'] as int,
      note: jsonSerialization['note'] as String?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int groupId;

  int fromMemberId;

  int toMemberId;

  int amountMinor;

  String? note;

  DateTime createdAt;

  /// Returns a shallow copy of this [GroupSettlement]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  GroupSettlement copyWith({
    int? id,
    int? groupId,
    int? fromMemberId,
    int? toMemberId,
    int? amountMinor,
    String? note,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'GroupSettlement',
      if (id != null) 'id': id,
      'groupId': groupId,
      'fromMemberId': fromMemberId,
      'toMemberId': toMemberId,
      'amountMinor': amountMinor,
      if (note != null) 'note': note,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'GroupSettlement',
      if (id != null) 'id': id,
      'groupId': groupId,
      'fromMemberId': fromMemberId,
      'toMemberId': toMemberId,
      'amountMinor': amountMinor,
      if (note != null) 'note': note,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _GroupSettlementImpl extends GroupSettlement {
  _GroupSettlementImpl({
    int? id,
    required int groupId,
    required int fromMemberId,
    required int toMemberId,
    required int amountMinor,
    String? note,
    DateTime? createdAt,
  }) : super._(
         id: id,
         groupId: groupId,
         fromMemberId: fromMemberId,
         toMemberId: toMemberId,
         amountMinor: amountMinor,
         note: note,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [GroupSettlement]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  GroupSettlement copyWith({
    Object? id = _Undefined,
    int? groupId,
    int? fromMemberId,
    int? toMemberId,
    int? amountMinor,
    Object? note = _Undefined,
    DateTime? createdAt,
  }) {
    return GroupSettlement(
      id: id is int? ? id : this.id,
      groupId: groupId ?? this.groupId,
      fromMemberId: fromMemberId ?? this.fromMemberId,
      toMemberId: toMemberId ?? this.toMemberId,
      amountMinor: amountMinor ?? this.amountMinor,
      note: note is String? ? note : this.note,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
