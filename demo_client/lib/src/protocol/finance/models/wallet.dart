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
import '../../finance/models/wallet_type.dart' as _iplzd6n2;

abstract class Wallet
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Wallet._({
    this.id,
    required this.userId,
    required this.name,
    _iplzd6n2.WalletType? type,
    int? balanceMinor,
    bool? isDefault,
    DateTime? createdAt,
  }) : type = type ?? _iplzd6n2.WalletType.cash,
       balanceMinor = balanceMinor ?? 0,
       isDefault = isDefault ?? false,
       createdAt = createdAt ?? DateTime.now();

  factory Wallet({
    int? id,
    required _isc.UuidValue userId,
    required String name,
    _iplzd6n2.WalletType? type,
    int? balanceMinor,
    bool? isDefault,
    DateTime? createdAt,
  }) = _WalletImpl;

  factory Wallet.fromJson(Map<String, dynamic> jsonSerialization) {
    return Wallet(
      id: jsonSerialization['id'] as int?,
      userId: _isc.UuidValueJsonExtension.fromJson(jsonSerialization['userId']),
      name: jsonSerialization['name'] as String,
      type: jsonSerialization['type'] == null
          ? null
          : _iplzd6n2.WalletType.fromJson(
              (jsonSerialization['type'] as String),
            ),
      balanceMinor: jsonSerialization['balanceMinor'] as int?,
      isDefault: jsonSerialization['isDefault'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isDefault']),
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

  _iplzd6n2.WalletType type;

  int balanceMinor;

  bool isDefault;

  DateTime createdAt;

  /// Returns a shallow copy of this [Wallet]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Wallet copyWith({
    int? id,
    _isc.UuidValue? userId,
    String? name,
    _iplzd6n2.WalletType? type,
    int? balanceMinor,
    bool? isDefault,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Wallet',
      if (id != null) 'id': id,
      'userId': userId.toJson(),
      'name': name,
      'type': type.toJson(),
      'balanceMinor': balanceMinor,
      'isDefault': isDefault,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Wallet',
      if (id != null) 'id': id,
      'userId': userId.toJson(),
      'name': name,
      'type': type.toJson(),
      'balanceMinor': balanceMinor,
      'isDefault': isDefault,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _WalletImpl extends Wallet {
  _WalletImpl({
    int? id,
    required _isc.UuidValue userId,
    required String name,
    _iplzd6n2.WalletType? type,
    int? balanceMinor,
    bool? isDefault,
    DateTime? createdAt,
  }) : super._(
         id: id,
         userId: userId,
         name: name,
         type: type,
         balanceMinor: balanceMinor,
         isDefault: isDefault,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [Wallet]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Wallet copyWith({
    Object? id = _Undefined,
    _isc.UuidValue? userId,
    String? name,
    _iplzd6n2.WalletType? type,
    int? balanceMinor,
    bool? isDefault,
    DateTime? createdAt,
  }) {
    return Wallet(
      id: id is int? ? id : this.id,
      userId: userId ?? this.userId,
      name: name ?? this.name,
      type: type ?? this.type,
      balanceMinor: balanceMinor ?? this.balanceMinor,
      isDefault: isDefault ?? this.isDefault,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
