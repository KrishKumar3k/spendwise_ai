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

abstract class GroupMember
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  GroupMember._({
    this.id,
    required this.groupId,
    this.userId,
    required this.displayName,
    this.email,
    bool? isOwner,
    DateTime? joinedAt,
  }) : isOwner = isOwner ?? false,
       joinedAt = joinedAt ?? DateTime.now();

  factory GroupMember({
    int? id,
    required int groupId,
    _isc.UuidValue? userId,
    required String displayName,
    String? email,
    bool? isOwner,
    DateTime? joinedAt,
  }) = _GroupMemberImpl;

  factory GroupMember.fromJson(Map<String, dynamic> jsonSerialization) {
    return GroupMember(
      id: jsonSerialization['id'] as int?,
      groupId: jsonSerialization['groupId'] as int,
      userId: jsonSerialization['userId'] == null
          ? null
          : _isc.UuidValueJsonExtension.fromJson(jsonSerialization['userId']),
      displayName: jsonSerialization['displayName'] as String,
      email: jsonSerialization['email'] as String?,
      isOwner: jsonSerialization['isOwner'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isOwner']),
      joinedAt: jsonSerialization['joinedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['joinedAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int groupId;

  _isc.UuidValue? userId;

  String displayName;

  String? email;

  bool isOwner;

  DateTime joinedAt;

  /// Returns a shallow copy of this [GroupMember]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  GroupMember copyWith({
    int? id,
    int? groupId,
    _isc.UuidValue? userId = const _isc.$UndefinedUuidValue(),
    String? displayName,
    String? email,
    bool? isOwner,
    DateTime? joinedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'GroupMember',
      if (id != null) 'id': id,
      'groupId': groupId,
      if (userId != null) 'userId': userId?.toJson(),
      'displayName': displayName,
      if (email != null) 'email': email,
      'isOwner': isOwner,
      'joinedAt': joinedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'GroupMember',
      if (id != null) 'id': id,
      'groupId': groupId,
      if (userId != null) 'userId': userId?.toJson(),
      'displayName': displayName,
      if (email != null) 'email': email,
      'isOwner': isOwner,
      'joinedAt': joinedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _GroupMemberImpl extends GroupMember {
  _GroupMemberImpl({
    int? id,
    required int groupId,
    _isc.UuidValue? userId,
    required String displayName,
    String? email,
    bool? isOwner,
    DateTime? joinedAt,
  }) : super._(
         id: id,
         groupId: groupId,
         userId: userId,
         displayName: displayName,
         email: email,
         isOwner: isOwner,
         joinedAt: joinedAt,
       );

  /// Returns a shallow copy of this [GroupMember]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  GroupMember copyWith({
    Object? id = _Undefined,
    int? groupId,
    _isc.UuidValue? userId = const _isc.$UndefinedUuidValue(),
    String? displayName,
    Object? email = _Undefined,
    bool? isOwner,
    DateTime? joinedAt,
  }) {
    return GroupMember(
      id: id is int? ? id : this.id,
      groupId: groupId ?? this.groupId,
      userId: userId is _isc.UndefinedSentinel ? this.userId : userId,
      displayName: displayName ?? this.displayName,
      email: email is String? ? email : this.email,
      isOwner: isOwner ?? this.isOwner,
      joinedAt: joinedAt ?? this.joinedAt,
    );
  }
}
