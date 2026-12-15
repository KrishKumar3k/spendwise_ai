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
import '../../finance/models/bill_frequency.dart' as _iwlsfdo2;

abstract class RecurringBill
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RecurringBill._({
    this.id,
    required this.userId,
    required this.name,
    required this.amountMinor,
    required this.dueDate,
    _iwlsfdo2.BillFrequency? frequency,
    int? reminderDaysBefore,
    bool? isPaid,
    this.lastPaidAt,
    DateTime? createdAt,
  }) : frequency = frequency ?? _iwlsfdo2.BillFrequency.monthly,
       reminderDaysBefore = reminderDaysBefore ?? 3,
       isPaid = isPaid ?? false,
       createdAt = createdAt ?? DateTime.now();

  factory RecurringBill({
    int? id,
    required _isc.UuidValue userId,
    required String name,
    required int amountMinor,
    required DateTime dueDate,
    _iwlsfdo2.BillFrequency? frequency,
    int? reminderDaysBefore,
    bool? isPaid,
    DateTime? lastPaidAt,
    DateTime? createdAt,
  }) = _RecurringBillImpl;

  factory RecurringBill.fromJson(Map<String, dynamic> jsonSerialization) {
    return RecurringBill(
      id: jsonSerialization['id'] as int?,
      userId: _isc.UuidValueJsonExtension.fromJson(jsonSerialization['userId']),
      name: jsonSerialization['name'] as String,
      amountMinor: jsonSerialization['amountMinor'] as int,
      dueDate: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['dueDate'],
      ),
      frequency: jsonSerialization['frequency'] == null
          ? null
          : _iwlsfdo2.BillFrequency.fromJson(
              (jsonSerialization['frequency'] as String),
            ),
      reminderDaysBefore: jsonSerialization['reminderDaysBefore'] as int?,
      isPaid: jsonSerialization['isPaid'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isPaid']),
      lastPaidAt: jsonSerialization['lastPaidAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['lastPaidAt'],
            ),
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

  int amountMinor;

  DateTime dueDate;

  _iwlsfdo2.BillFrequency frequency;

  int reminderDaysBefore;

  bool isPaid;

  DateTime? lastPaidAt;

  DateTime createdAt;

  /// Returns a shallow copy of this [RecurringBill]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RecurringBill copyWith({
    int? id,
    _isc.UuidValue? userId,
    String? name,
    int? amountMinor,
    DateTime? dueDate,
    _iwlsfdo2.BillFrequency? frequency,
    int? reminderDaysBefore,
    bool? isPaid,
    DateTime? lastPaidAt = const _isc.$UndefinedDateTime(),
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RecurringBill',
      if (id != null) 'id': id,
      'userId': userId.toJson(),
      'name': name,
      'amountMinor': amountMinor,
      'dueDate': dueDate.toJson(),
      'frequency': frequency.toJson(),
      'reminderDaysBefore': reminderDaysBefore,
      'isPaid': isPaid,
      if (lastPaidAt != null) 'lastPaidAt': lastPaidAt?.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RecurringBill',
      if (id != null) 'id': id,
      'userId': userId.toJson(),
      'name': name,
      'amountMinor': amountMinor,
      'dueDate': dueDate.toJson(),
      'frequency': frequency.toJson(),
      'reminderDaysBefore': reminderDaysBefore,
      'isPaid': isPaid,
      if (lastPaidAt != null) 'lastPaidAt': lastPaidAt?.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RecurringBillImpl extends RecurringBill {
  _RecurringBillImpl({
    int? id,
    required _isc.UuidValue userId,
    required String name,
    required int amountMinor,
    required DateTime dueDate,
    _iwlsfdo2.BillFrequency? frequency,
    int? reminderDaysBefore,
    bool? isPaid,
    DateTime? lastPaidAt,
    DateTime? createdAt,
  }) : super._(
         id: id,
         userId: userId,
         name: name,
         amountMinor: amountMinor,
         dueDate: dueDate,
         frequency: frequency,
         reminderDaysBefore: reminderDaysBefore,
         isPaid: isPaid,
         lastPaidAt: lastPaidAt,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [RecurringBill]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RecurringBill copyWith({
    Object? id = _Undefined,
    _isc.UuidValue? userId,
    String? name,
    int? amountMinor,
    DateTime? dueDate,
    _iwlsfdo2.BillFrequency? frequency,
    int? reminderDaysBefore,
    bool? isPaid,
    DateTime? lastPaidAt = const _isc.$UndefinedDateTime(),
    DateTime? createdAt,
  }) {
    return RecurringBill(
      id: id is int? ? id : this.id,
      userId: userId ?? this.userId,
      name: name ?? this.name,
      amountMinor: amountMinor ?? this.amountMinor,
      dueDate: dueDate ?? this.dueDate,
      frequency: frequency ?? this.frequency,
      reminderDaysBefore: reminderDaysBefore ?? this.reminderDaysBefore,
      isPaid: isPaid ?? this.isPaid,
      lastPaidAt: lastPaidAt is _isc.UndefinedSentinel
          ? this.lastPaidAt
          : lastPaidAt,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
