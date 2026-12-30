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
import 'alert_severity.dart' as _iqxe8ntr;
import 'alert_status.dart' as _icv0cc08;

/// An inspection alert generated when visible condition signals deteriorate or warrant review.
abstract class Alert
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Alert._({
    this.id,
    required this.drainPointId,
    this.observationId,
    this.analysisId,
    required this.title,
    required this.summary,
    required this.severity,
    required this.status,
    required this.reasonCode,
    required this.isSimulated,
    required this.createdAt,
    required this.updatedAt,
    this.resolvedAt,
    this.resolvedByUserId,
  });

  factory Alert({
    int? id,
    required int drainPointId,
    int? observationId,
    int? analysisId,
    required String title,
    required String summary,
    required _iqxe8ntr.AlertSeverity severity,
    required _icv0cc08.AlertStatus status,
    required String reasonCode,
    required bool isSimulated,
    required DateTime createdAt,
    required DateTime updatedAt,
    DateTime? resolvedAt,
    String? resolvedByUserId,
  }) = _AlertImpl;

  factory Alert.fromJson(Map<String, dynamic> jsonSerialization) {
    return Alert(
      id: jsonSerialization['id'] as int?,
      drainPointId: jsonSerialization['drainPointId'] as int,
      observationId: jsonSerialization['observationId'] as int?,
      analysisId: jsonSerialization['analysisId'] as int?,
      title: jsonSerialization['title'] as String,
      summary: jsonSerialization['summary'] as String,
      severity: _iqxe8ntr.AlertSeverity.fromJson(
        (jsonSerialization['severity'] as String),
      ),
      status: _icv0cc08.AlertStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      reasonCode: jsonSerialization['reasonCode'] as String,
      isSimulated: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['isSimulated'],
      ),
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
      resolvedAt: jsonSerialization['resolvedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['resolvedAt'],
            ),
      resolvedByUserId: jsonSerialization['resolvedByUserId'] as String?,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int drainPointId;

  int? observationId;

  int? analysisId;

  String title;

  String summary;

  _iqxe8ntr.AlertSeverity severity;

  _icv0cc08.AlertStatus status;

  String reasonCode;

  bool isSimulated;

  DateTime createdAt;

  DateTime updatedAt;

  DateTime? resolvedAt;

  String? resolvedByUserId;

  /// Returns a shallow copy of this [Alert]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Alert copyWith({
    int? id,
    int? drainPointId,
    int? observationId,
    int? analysisId,
    String? title,
    String? summary,
    _iqxe8ntr.AlertSeverity? severity,
    _icv0cc08.AlertStatus? status,
    String? reasonCode,
    bool? isSimulated,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? resolvedAt = const _isc.$UndefinedDateTime(),
    String? resolvedByUserId,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Alert',
      if (id != null) 'id': id,
      'drainPointId': drainPointId,
      if (observationId != null) 'observationId': observationId,
      if (analysisId != null) 'analysisId': analysisId,
      'title': title,
      'summary': summary,
      'severity': severity.toJson(),
      'status': status.toJson(),
      'reasonCode': reasonCode,
      'isSimulated': isSimulated,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
      if (resolvedAt != null) 'resolvedAt': resolvedAt?.toJson(),
      if (resolvedByUserId != null) 'resolvedByUserId': resolvedByUserId,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Alert',
      if (id != null) 'id': id,
      'drainPointId': drainPointId,
      if (observationId != null) 'observationId': observationId,
      if (analysisId != null) 'analysisId': analysisId,
      'title': title,
      'summary': summary,
      'severity': severity.toJson(),
      'status': status.toJson(),
      'reasonCode': reasonCode,
      'isSimulated': isSimulated,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
      if (resolvedAt != null) 'resolvedAt': resolvedAt?.toJson(),
      if (resolvedByUserId != null) 'resolvedByUserId': resolvedByUserId,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _AlertImpl extends Alert {
  _AlertImpl({
    int? id,
    required int drainPointId,
    int? observationId,
    int? analysisId,
    required String title,
    required String summary,
    required _iqxe8ntr.AlertSeverity severity,
    required _icv0cc08.AlertStatus status,
    required String reasonCode,
    required bool isSimulated,
    required DateTime createdAt,
    required DateTime updatedAt,
    DateTime? resolvedAt,
    String? resolvedByUserId,
  }) : super._(
         id: id,
         drainPointId: drainPointId,
         observationId: observationId,
         analysisId: analysisId,
         title: title,
         summary: summary,
         severity: severity,
         status: status,
         reasonCode: reasonCode,
         isSimulated: isSimulated,
         createdAt: createdAt,
         updatedAt: updatedAt,
         resolvedAt: resolvedAt,
         resolvedByUserId: resolvedByUserId,
       );

  /// Returns a shallow copy of this [Alert]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Alert copyWith({
    Object? id = _Undefined,
    int? drainPointId,
    Object? observationId = _Undefined,
    Object? analysisId = _Undefined,
    String? title,
    String? summary,
    _iqxe8ntr.AlertSeverity? severity,
    _icv0cc08.AlertStatus? status,
    String? reasonCode,
    bool? isSimulated,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? resolvedAt = const _isc.$UndefinedDateTime(),
    Object? resolvedByUserId = _Undefined,
  }) {
    return Alert(
      id: id is int? ? id : this.id,
      drainPointId: drainPointId ?? this.drainPointId,
      observationId: observationId is int? ? observationId : this.observationId,
      analysisId: analysisId is int? ? analysisId : this.analysisId,
      title: title ?? this.title,
      summary: summary ?? this.summary,
      severity: severity ?? this.severity,
      status: status ?? this.status,
      reasonCode: reasonCode ?? this.reasonCode,
      isSimulated: isSimulated ?? this.isSimulated,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      resolvedAt: resolvedAt is _isc.UndefinedSentinel
          ? this.resolvedAt
          : resolvedAt,
      resolvedByUserId: resolvedByUserId is String?
          ? resolvedByUserId
          : this.resolvedByUserId,
    );
  }
}
