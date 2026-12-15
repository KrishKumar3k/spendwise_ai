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
import '../../finance/models/debt_direction.dart' as _igbfhff2;
import '../../finance/models/debt_status.dart' as _i9s4qi1g;

abstract class DebtRecord
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  DebtRecord._({
    this.id,
    required this.userId,
    required this.personName,
    this.personPhone,
    required this.direction,
    required this.principalMinor,
    int? repaidMinor,
    required this.reason,
    this.note,
    DateTime? occurredAt,
    this.dueDate,
    _i9s4qi1g.DebtStatus? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : repaidMinor = repaidMinor ?? 0,
       occurredAt = occurredAt ?? DateTime.now(),
       status = status ?? _i9s4qi1g.DebtStatus.pending,
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory DebtRecord({
    int? id,
    required _isc.UuidValue userId,
    required String personName,
    String? personPhone,
    required _igbfhff2.DebtDirection direction,
    required int principalMinor,
    int? repaidMinor,
    required String reason,
    String? note,
    DateTime? occurredAt,
    DateTime? dueDate,
    _i9s4qi1g.DebtStatus? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _DebtRecordImpl;

  factory DebtRecord.fromJson(Map<String, dynamic> jsonSerialization) {
    return DebtRecord(
      id: jsonSerialization['id'] as int?,
      userId: _isc.UuidValueJsonExtension.fromJson(jsonSerialization['userId']),
      personName: jsonSerialization['personName'] as String,
      personPhone: jsonSerialization['personPhone'] as String?,
      direction: _igbfhff2.DebtDirection.fromJson(
        (jsonSerialization['direction'] as String),
      ),
      principalMinor: jsonSerialization['principalMinor'] as int,
      repaidMinor: jsonSerialization['repaidMinor'] as int?,
      reason: jsonSerialization['reason'] as String,
      note: jsonSerialization['note'] as String?,
      occurredAt: jsonSerialization['occurredAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['occurredAt'],
            ),
      dueDate: jsonSerialization['dueDate'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['dueDate']),
      status: jsonSerialization['status'] == null
          ? null
          : _i9s4qi1g.DebtStatus.fromJson(
              (jsonSerialization['status'] as String),
            ),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  _isc.UuidValue userId;

  String personName;

  String? personPhone;

  _igbfhff2.DebtDirection direction;

  int principalMinor;

  int repaidMinor;

  String reason;

  String? note;

  DateTime occurredAt;

  DateTime? dueDate;

  _i9s4qi1g.DebtStatus status;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [DebtRecord]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  DebtRecord copyWith({
    int? id,
    _isc.UuidValue? userId,
    String? personName,
    String? personPhone,
    _igbfhff2.DebtDirection? direction,
    int? principalMinor,
    int? repaidMinor,
    String? reason,
    String? note,
    DateTime? occurredAt,
    DateTime? dueDate = const _isc.$UndefinedDateTime(),
    _i9s4qi1g.DebtStatus? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DebtRecord',
      if (id != null) 'id': id,
      'userId': userId.toJson(),
      'personName': personName,
      if (personPhone != null) 'personPhone': personPhone,
      'direction': direction.toJson(),
      'principalMinor': principalMinor,
      'repaidMinor': repaidMinor,
      'reason': reason,
      if (note != null) 'note': note,
      'occurredAt': occurredAt.toJson(),
      if (dueDate != null) 'dueDate': dueDate?.toJson(),
      'status': status.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DebtRecord',
      if (id != null) 'id': id,
      'userId': userId.toJson(),
      'personName': personName,
      if (personPhone != null) 'personPhone': personPhone,
      'direction': direction.toJson(),
      'principalMinor': principalMinor,
      'repaidMinor': repaidMinor,
      'reason': reason,
      if (note != null) 'note': note,
      'occurredAt': occurredAt.toJson(),
      if (dueDate != null) 'dueDate': dueDate?.toJson(),
      'status': status.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _DebtRecordImpl extends DebtRecord {
  _DebtRecordImpl({
    int? id,
    required _isc.UuidValue userId,
    required String personName,
    String? personPhone,
    required _igbfhff2.DebtDirection direction,
    required int principalMinor,
    int? repaidMinor,
    required String reason,
    String? note,
    DateTime? occurredAt,
    DateTime? dueDate,
    _i9s4qi1g.DebtStatus? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         userId: userId,
         personName: personName,
         personPhone: personPhone,
         direction: direction,
         principalMinor: principalMinor,
         repaidMinor: repaidMinor,
         reason: reason,
         note: note,
         occurredAt: occurredAt,
         dueDate: dueDate,
         status: status,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [DebtRecord]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  DebtRecord copyWith({
    Object? id = _Undefined,
    _isc.UuidValue? userId,
    String? personName,
    Object? personPhone = _Undefined,
    _igbfhff2.DebtDirection? direction,
    int? principalMinor,
    int? repaidMinor,
    String? reason,
    Object? note = _Undefined,
    DateTime? occurredAt,
    DateTime? dueDate = const _isc.$UndefinedDateTime(),
    _i9s4qi1g.DebtStatus? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return DebtRecord(
      id: id is int? ? id : this.id,
      userId: userId ?? this.userId,
      personName: personName ?? this.personName,
      personPhone: personPhone is String? ? personPhone : this.personPhone,
      direction: direction ?? this.direction,
      principalMinor: principalMinor ?? this.principalMinor,
      repaidMinor: repaidMinor ?? this.repaidMinor,
      reason: reason ?? this.reason,
      note: note is String? ? note : this.note,
      occurredAt: occurredAt ?? this.occurredAt,
      dueDate: dueDate is _isc.UndefinedSentinel ? this.dueDate : dueDate,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
