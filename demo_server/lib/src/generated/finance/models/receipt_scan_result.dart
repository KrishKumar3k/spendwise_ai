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
import 'package:demo_server/src/generated/protocol.dart' as _ippdv4lq;
import 'package:serverpod/serverpod.dart' as _is;

abstract class ReceiptScanResult
    implements _is.SerializableModel, _is.ProtocolSerialization {
  ReceiptScanResult._({
    this.merchant,
    this.amountMinor,
    this.categoryName,
    this.occurredAt,
    required this.items,
    required this.confidence,
    this.rawText,
  });

  factory ReceiptScanResult({
    String? merchant,
    int? amountMinor,
    String? categoryName,
    DateTime? occurredAt,
    required List<String> items,
    required int confidence,
    String? rawText,
  }) = _ReceiptScanResultImpl;

  factory ReceiptScanResult.fromJson(Map<String, dynamic> jsonSerialization) {
    return ReceiptScanResult(
      merchant: jsonSerialization['merchant'] as String?,
      amountMinor: jsonSerialization['amountMinor'] as int?,
      categoryName: jsonSerialization['categoryName'] as String?,
      occurredAt: jsonSerialization['occurredAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['occurredAt']),
      items: _ippdv4lq.Protocol().deserialize<List<String>>(
        jsonSerialization['items'],
      ),
      confidence: jsonSerialization['confidence'] as int,
      rawText: jsonSerialization['rawText'] as String?,
    );
  }

  String? merchant;

  int? amountMinor;

  String? categoryName;

  DateTime? occurredAt;

  List<String> items;

  int confidence;

  String? rawText;

  /// Returns a shallow copy of this [ReceiptScanResult]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  ReceiptScanResult copyWith({
    String? merchant,
    int? amountMinor,
    String? categoryName,
    DateTime? occurredAt = const _is.$UndefinedDateTime(),
    List<String>? items,
    int? confidence,
    String? rawText,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ReceiptScanResult',
      if (merchant != null) 'merchant': merchant,
      if (amountMinor != null) 'amountMinor': amountMinor,
      if (categoryName != null) 'categoryName': categoryName,
      if (occurredAt != null) 'occurredAt': occurredAt?.toJson(),
      'items': items.toJson(),
      'confidence': confidence,
      if (rawText != null) 'rawText': rawText,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ReceiptScanResult',
      if (merchant != null) 'merchant': merchant,
      if (amountMinor != null) 'amountMinor': amountMinor,
      if (categoryName != null) 'categoryName': categoryName,
      if (occurredAt != null) 'occurredAt': occurredAt?.toJson(),
      'items': items.toJson(),
      'confidence': confidence,
      if (rawText != null) 'rawText': rawText,
    };
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ReceiptScanResultImpl extends ReceiptScanResult {
  _ReceiptScanResultImpl({
    String? merchant,
    int? amountMinor,
    String? categoryName,
    DateTime? occurredAt,
    required List<String> items,
    required int confidence,
    String? rawText,
  }) : super._(
         merchant: merchant,
         amountMinor: amountMinor,
         categoryName: categoryName,
         occurredAt: occurredAt,
         items: items,
         confidence: confidence,
         rawText: rawText,
       );

  /// Returns a shallow copy of this [ReceiptScanResult]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  ReceiptScanResult copyWith({
    Object? merchant = _Undefined,
    Object? amountMinor = _Undefined,
    Object? categoryName = _Undefined,
    DateTime? occurredAt = const _is.$UndefinedDateTime(),
    List<String>? items,
    int? confidence,
    Object? rawText = _Undefined,
  }) {
    return ReceiptScanResult(
      merchant: merchant is String? ? merchant : this.merchant,
      amountMinor: amountMinor is int? ? amountMinor : this.amountMinor,
      categoryName: categoryName is String? ? categoryName : this.categoryName,
      occurredAt: occurredAt is _is.UndefinedSentinel
          ? this.occurredAt
          : occurredAt,
      items: items ?? this.items.map((e0) => e0).toList(),
      confidence: confidence ?? this.confidence,
      rawText: rawText is String? ? rawText : this.rawText,
    );
  }
}
