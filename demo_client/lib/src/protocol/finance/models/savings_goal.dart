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
import '../../finance/models/goal_status.dart' as _iv2tx5q5;

abstract class SavingsGoal
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  SavingsGoal._({
    this.id,
    required this.userId,
    required this.name,
    required this.targetMinor,
    int? savedMinor,
    this.targetDate,
    _iv2tx5q5.GoalStatus? status,
    String? emoji,
    DateTime? createdAt,
  }) : savedMinor = savedMinor ?? 0,
       status = status ?? _iv2tx5q5.GoalStatus.active,
       emoji = emoji ?? 'target',
       createdAt = createdAt ?? DateTime.now();

  factory SavingsGoal({
    int? id,
    required _isc.UuidValue userId,
    required String name,
    required int targetMinor,
    int? savedMinor,
    DateTime? targetDate,
    _iv2tx5q5.GoalStatus? status,
    String? emoji,
    DateTime? createdAt,
  }) = _SavingsGoalImpl;

  factory SavingsGoal.fromJson(Map<String, dynamic> jsonSerialization) {
    return SavingsGoal(
      id: jsonSerialization['id'] as int?,
      userId: _isc.UuidValueJsonExtension.fromJson(jsonSerialization['userId']),
      name: jsonSerialization['name'] as String,
      targetMinor: jsonSerialization['targetMinor'] as int,
      savedMinor: jsonSerialization['savedMinor'] as int?,
      targetDate: jsonSerialization['targetDate'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['targetDate'],
            ),
      status: jsonSerialization['status'] == null
          ? null
          : _iv2tx5q5.GoalStatus.fromJson(
              (jsonSerialization['status'] as String),
            ),
      emoji: jsonSerialization['emoji'] as String?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  _isc.UuidValue userId;

  String name;

  int targetMinor;

  int savedMinor;

  DateTime? targetDate;

  _iv2tx5q5.GoalStatus status;

  String emoji;

  DateTime createdAt;

  /// Returns a shallow copy of this [SavingsGoal]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  SavingsGoal copyWith({
    int? id,
    _isc.UuidValue? userId,
    String? name,
    int? targetMinor,
    int? savedMinor,
    DateTime? targetDate = const _isc.$UndefinedDateTime(),
    _iv2tx5q5.GoalStatus? status,
    String? emoji,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SavingsGoal',
      if (id != null) 'id': id,
      'userId': userId.toJson(),
      'name': name,
      'targetMinor': targetMinor,
      'savedMinor': savedMinor,
      if (targetDate != null) 'targetDate': targetDate?.toJson(),
      'status': status.toJson(),
      'emoji': emoji,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SavingsGoal',
      if (id != null) 'id': id,
      'userId': userId.toJson(),
      'name': name,
      'targetMinor': targetMinor,
      'savedMinor': savedMinor,
      if (targetDate != null) 'targetDate': targetDate?.toJson(),
      'status': status.toJson(),
      'emoji': emoji,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _SavingsGoalImpl extends SavingsGoal {
  _SavingsGoalImpl({
    int? id,
    required _isc.UuidValue userId,
    required String name,
    required int targetMinor,
    int? savedMinor,
    DateTime? targetDate,
    _iv2tx5q5.GoalStatus? status,
    String? emoji,
    DateTime? createdAt,
  }) : super._(
         id: id,
         userId: userId,
         name: name,
         targetMinor: targetMinor,
         savedMinor: savedMinor,
         targetDate: targetDate,
         status: status,
         emoji: emoji,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [SavingsGoal]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  SavingsGoal copyWith({
    Object? id = _Undefined,
    _isc.UuidValue? userId,
    String? name,
    int? targetMinor,
    int? savedMinor,
    DateTime? targetDate = const _isc.$UndefinedDateTime(),
    _iv2tx5q5.GoalStatus? status,
    String? emoji,
    DateTime? createdAt,
  }) {
    return SavingsGoal(
      id: id is int? ? id : this.id,
      userId: userId ?? this.userId,
      name: name ?? this.name,
      targetMinor: targetMinor ?? this.targetMinor,
      savedMinor: savedMinor ?? this.savedMinor,
      targetDate: targetDate is _isc.UndefinedSentinel
          ? this.targetDate
          : targetDate,
      status: status ?? this.status,
      emoji: emoji ?? this.emoji,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
