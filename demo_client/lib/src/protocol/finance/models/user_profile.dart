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

abstract class UserProfile
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  UserProfile._({
    this.id,
    required this.userId,
    String? displayName,
    this.email,
    this.college,
    int? monthlyIncomeMinor,
    String? currencyCode,
    bool? onboardingComplete,
    this.financialGoal,
    String? riskTolerance,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : displayName = displayName ?? 'Student',
       monthlyIncomeMinor = monthlyIncomeMinor ?? 0,
       currencyCode = currencyCode ?? 'INR',
       onboardingComplete = onboardingComplete ?? false,
       riskTolerance = riskTolerance ?? 'balanced',
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory UserProfile({
    int? id,
    required _isc.UuidValue userId,
    String? displayName,
    String? email,
    String? college,
    int? monthlyIncomeMinor,
    String? currencyCode,
    bool? onboardingComplete,
    String? financialGoal,
    String? riskTolerance,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _UserProfileImpl;

  factory UserProfile.fromJson(Map<String, dynamic> jsonSerialization) {
    return UserProfile(
      id: jsonSerialization['id'] as int?,
      userId: _isc.UuidValueJsonExtension.fromJson(jsonSerialization['userId']),
      displayName: jsonSerialization['displayName'] as String?,
      email: jsonSerialization['email'] as String?,
      college: jsonSerialization['college'] as String?,
      monthlyIncomeMinor: jsonSerialization['monthlyIncomeMinor'] as int?,
      currencyCode: jsonSerialization['currencyCode'] as String?,
      onboardingComplete: jsonSerialization['onboardingComplete'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(
              jsonSerialization['onboardingComplete'],
            ),
      financialGoal: jsonSerialization['financialGoal'] as String?,
      riskTolerance: jsonSerialization['riskTolerance'] as String?,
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

  String displayName;

  String? email;

  String? college;

  int monthlyIncomeMinor;

  String currencyCode;

  bool onboardingComplete;

  String? financialGoal;

  String riskTolerance;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [UserProfile]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  UserProfile copyWith({
    int? id,
    _isc.UuidValue? userId,
    String? displayName,
    String? email,
    String? college,
    int? monthlyIncomeMinor,
    String? currencyCode,
    bool? onboardingComplete,
    String? financialGoal,
    String? riskTolerance,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'UserProfile',
      if (id != null) 'id': id,
      'userId': userId.toJson(),
      'displayName': displayName,
      if (email != null) 'email': email,
      if (college != null) 'college': college,
      'monthlyIncomeMinor': monthlyIncomeMinor,
      'currencyCode': currencyCode,
      'onboardingComplete': onboardingComplete,
      if (financialGoal != null) 'financialGoal': financialGoal,
      'riskTolerance': riskTolerance,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'UserProfile',
      if (id != null) 'id': id,
      'userId': userId.toJson(),
      'displayName': displayName,
      if (email != null) 'email': email,
      if (college != null) 'college': college,
      'monthlyIncomeMinor': monthlyIncomeMinor,
      'currencyCode': currencyCode,
      'onboardingComplete': onboardingComplete,
      if (financialGoal != null) 'financialGoal': financialGoal,
      'riskTolerance': riskTolerance,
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

class _UserProfileImpl extends UserProfile {
  _UserProfileImpl({
    int? id,
    required _isc.UuidValue userId,
    String? displayName,
    String? email,
    String? college,
    int? monthlyIncomeMinor,
    String? currencyCode,
    bool? onboardingComplete,
    String? financialGoal,
    String? riskTolerance,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         userId: userId,
         displayName: displayName,
         email: email,
         college: college,
         monthlyIncomeMinor: monthlyIncomeMinor,
         currencyCode: currencyCode,
         onboardingComplete: onboardingComplete,
         financialGoal: financialGoal,
         riskTolerance: riskTolerance,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [UserProfile]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  UserProfile copyWith({
    Object? id = _Undefined,
    _isc.UuidValue? userId,
    String? displayName,
    Object? email = _Undefined,
    Object? college = _Undefined,
    int? monthlyIncomeMinor,
    String? currencyCode,
    bool? onboardingComplete,
    Object? financialGoal = _Undefined,
    String? riskTolerance,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return UserProfile(
      id: id is int? ? id : this.id,
      userId: userId ?? this.userId,
      displayName: displayName ?? this.displayName,
      email: email is String? ? email : this.email,
      college: college is String? ? college : this.college,
      monthlyIncomeMinor: monthlyIncomeMinor ?? this.monthlyIncomeMinor,
      currencyCode: currencyCode ?? this.currencyCode,
      onboardingComplete: onboardingComplete ?? this.onboardingComplete,
      financialGoal: financialGoal is String?
          ? financialGoal
          : this.financialGoal,
      riskTolerance: riskTolerance ?? this.riskTolerance,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
