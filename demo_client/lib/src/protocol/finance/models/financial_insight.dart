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
import '../../finance/models/insight_severity.dart' as _igo002is;

abstract class FinancialInsight
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  FinancialInsight._({
    this.id,
    required this.userId,
    required this.title,
    required this.body,
    _igo002is.InsightSeverity? severity,
    bool? isDismissed,
    DateTime? createdAt,
  }) : severity = severity ?? _igo002is.InsightSeverity.info,
       isDismissed = isDismissed ?? false,
       createdAt = createdAt ?? DateTime.now();

  factory FinancialInsight({
    int? id,
    required _isc.UuidValue userId,
    required String title,
    required String body,
    _igo002is.InsightSeverity? severity,
    bool? isDismissed,
    DateTime? createdAt,
  }) = _FinancialInsightImpl;

  factory FinancialInsight.fromJson(Map<String, dynamic> jsonSerialization) {
    return FinancialInsight(
      id: jsonSerialization['id'] as int?,
      userId: _isc.UuidValueJsonExtension.fromJson(jsonSerialization['userId']),
      title: jsonSerialization['title'] as String,
      body: jsonSerialization['body'] as String,
      severity: jsonSerialization['severity'] == null
          ? null
          : _igo002is.InsightSeverity.fromJson(
              (jsonSerialization['severity'] as String),
            ),
      isDismissed: jsonSerialization['isDismissed'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isDismissed']),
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

  String title;

  String body;

  _igo002is.InsightSeverity severity;

  bool isDismissed;

  DateTime createdAt;

  /// Returns a shallow copy of this [FinancialInsight]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  FinancialInsight copyWith({
    int? id,
    _isc.UuidValue? userId,
    String? title,
    String? body,
    _igo002is.InsightSeverity? severity,
    bool? isDismissed,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'FinancialInsight',
      if (id != null) 'id': id,
      'userId': userId.toJson(),
      'title': title,
      'body': body,
      'severity': severity.toJson(),
      'isDismissed': isDismissed,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'FinancialInsight',
      if (id != null) 'id': id,
      'userId': userId.toJson(),
      'title': title,
      'body': body,
      'severity': severity.toJson(),
      'isDismissed': isDismissed,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _FinancialInsightImpl extends FinancialInsight {
  _FinancialInsightImpl({
    int? id,
    required _isc.UuidValue userId,
    required String title,
    required String body,
    _igo002is.InsightSeverity? severity,
    bool? isDismissed,
    DateTime? createdAt,
  }) : super._(
         id: id,
         userId: userId,
         title: title,
         body: body,
         severity: severity,
         isDismissed: isDismissed,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [FinancialInsight]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  FinancialInsight copyWith({
    Object? id = _Undefined,
    _isc.UuidValue? userId,
    String? title,
    String? body,
    _igo002is.InsightSeverity? severity,
    bool? isDismissed,
    DateTime? createdAt,
  }) {
    return FinancialInsight(
      id: id is int? ? id : this.id,
      userId: userId ?? this.userId,
      title: title ?? this.title,
      body: body ?? this.body,
      severity: severity ?? this.severity,
      isDismissed: isDismissed ?? this.isDismissed,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
