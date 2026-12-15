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
import '../../finance/models/subscription_status.dart' as _isjl0bzy;

abstract class Subscription
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Subscription._({
    this.id,
    required this.userId,
    required this.name,
    required this.amountMinor,
    required this.nextBillingDate,
    _iwlsfdo2.BillFrequency? frequency,
    _isjl0bzy.SubscriptionStatus? status,
    DateTime? createdAt,
  }) : frequency = frequency ?? _iwlsfdo2.BillFrequency.monthly,
       status = status ?? _isjl0bzy.SubscriptionStatus.active,
       createdAt = createdAt ?? DateTime.now();

  factory Subscription({
    int? id,
    required _isc.UuidValue userId,
    required String name,
    required int amountMinor,
    required DateTime nextBillingDate,
    _iwlsfdo2.BillFrequency? frequency,
    _isjl0bzy.SubscriptionStatus? status,
    DateTime? createdAt,
  }) = _SubscriptionImpl;

  factory Subscription.fromJson(Map<String, dynamic> jsonSerialization) {
    return Subscription(
      id: jsonSerialization['id'] as int?,
      userId: _isc.UuidValueJsonExtension.fromJson(jsonSerialization['userId']),
      name: jsonSerialization['name'] as String,
      amountMinor: jsonSerialization['amountMinor'] as int,
      nextBillingDate: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['nextBillingDate'],
      ),
      frequency: jsonSerialization['frequency'] == null
          ? null
          : _iwlsfdo2.BillFrequency.fromJson(
              (jsonSerialization['frequency'] as String),
            ),
      status: jsonSerialization['status'] == null
          ? null
          : _isjl0bzy.SubscriptionStatus.fromJson(
              (jsonSerialization['status'] as String),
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

  DateTime nextBillingDate;

  _iwlsfdo2.BillFrequency frequency;

  _isjl0bzy.SubscriptionStatus status;

  DateTime createdAt;

  /// Returns a shallow copy of this [Subscription]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Subscription copyWith({
    int? id,
    _isc.UuidValue? userId,
    String? name,
    int? amountMinor,
    DateTime? nextBillingDate,
    _iwlsfdo2.BillFrequency? frequency,
    _isjl0bzy.SubscriptionStatus? status,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Subscription',
      if (id != null) 'id': id,
      'userId': userId.toJson(),
      'name': name,
      'amountMinor': amountMinor,
      'nextBillingDate': nextBillingDate.toJson(),
      'frequency': frequency.toJson(),
      'status': status.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Subscription',
      if (id != null) 'id': id,
      'userId': userId.toJson(),
      'name': name,
      'amountMinor': amountMinor,
      'nextBillingDate': nextBillingDate.toJson(),
      'frequency': frequency.toJson(),
      'status': status.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _SubscriptionImpl extends Subscription {
  _SubscriptionImpl({
    int? id,
    required _isc.UuidValue userId,
    required String name,
    required int amountMinor,
    required DateTime nextBillingDate,
    _iwlsfdo2.BillFrequency? frequency,
    _isjl0bzy.SubscriptionStatus? status,
    DateTime? createdAt,
  }) : super._(
         id: id,
         userId: userId,
         name: name,
         amountMinor: amountMinor,
         nextBillingDate: nextBillingDate,
         frequency: frequency,
         status: status,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [Subscription]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Subscription copyWith({
    Object? id = _Undefined,
    _isc.UuidValue? userId,
    String? name,
    int? amountMinor,
    DateTime? nextBillingDate,
    _iwlsfdo2.BillFrequency? frequency,
    _isjl0bzy.SubscriptionStatus? status,
    DateTime? createdAt,
  }) {
    return Subscription(
      id: id is int? ? id : this.id,
      userId: userId ?? this.userId,
      name: name ?? this.name,
      amountMinor: amountMinor ?? this.amountMinor,
      nextBillingDate: nextBillingDate ?? this.nextBillingDate,
      frequency: frequency ?? this.frequency,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
