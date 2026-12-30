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
import 'verification_outcome.dart' as _izmxfswt;

/// Human verification record submitted against an inspection alert.
abstract class Verification
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Verification._({
    this.id,
    required this.alertId,
    required this.drainPointId,
    required this.verifierUserId,
    required this.verifierName,
    required this.outcome,
    this.notes,
    required this.verifiedAt,
    required this.isSimulated,
  });

  factory Verification({
    int? id,
    required int alertId,
    required int drainPointId,
    required String verifierUserId,
    required String verifierName,
    required _izmxfswt.VerificationOutcome outcome,
    String? notes,
    required DateTime verifiedAt,
    required bool isSimulated,
  }) = _VerificationImpl;

  factory Verification.fromJson(Map<String, dynamic> jsonSerialization) {
    return Verification(
      id: jsonSerialization['id'] as int?,
      alertId: jsonSerialization['alertId'] as int,
      drainPointId: jsonSerialization['drainPointId'] as int,
      verifierUserId: jsonSerialization['verifierUserId'] as String,
      verifierName: jsonSerialization['verifierName'] as String,
      outcome: _izmxfswt.VerificationOutcome.fromJson(
        (jsonSerialization['outcome'] as String),
      ),
      notes: jsonSerialization['notes'] as String?,
      verifiedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['verifiedAt'],
      ),
      isSimulated: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['isSimulated'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int alertId;

  int drainPointId;

  String verifierUserId;

  String verifierName;

  _izmxfswt.VerificationOutcome outcome;

  String? notes;

  DateTime verifiedAt;

  bool isSimulated;

  /// Returns a shallow copy of this [Verification]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Verification copyWith({
    int? id,
    int? alertId,
    int? drainPointId,
    String? verifierUserId,
    String? verifierName,
    _izmxfswt.VerificationOutcome? outcome,
    String? notes,
    DateTime? verifiedAt,
    bool? isSimulated,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Verification',
      if (id != null) 'id': id,
      'alertId': alertId,
      'drainPointId': drainPointId,
      'verifierUserId': verifierUserId,
      'verifierName': verifierName,
      'outcome': outcome.toJson(),
      if (notes != null) 'notes': notes,
      'verifiedAt': verifiedAt.toJson(),
      'isSimulated': isSimulated,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Verification',
      if (id != null) 'id': id,
      'alertId': alertId,
      'drainPointId': drainPointId,
      'verifierUserId': verifierUserId,
      'verifierName': verifierName,
      'outcome': outcome.toJson(),
      if (notes != null) 'notes': notes,
      'verifiedAt': verifiedAt.toJson(),
      'isSimulated': isSimulated,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _VerificationImpl extends Verification {
  _VerificationImpl({
    int? id,
    required int alertId,
    required int drainPointId,
    required String verifierUserId,
    required String verifierName,
    required _izmxfswt.VerificationOutcome outcome,
    String? notes,
    required DateTime verifiedAt,
    required bool isSimulated,
  }) : super._(
         id: id,
         alertId: alertId,
         drainPointId: drainPointId,
         verifierUserId: verifierUserId,
         verifierName: verifierName,
         outcome: outcome,
         notes: notes,
         verifiedAt: verifiedAt,
         isSimulated: isSimulated,
       );

  /// Returns a shallow copy of this [Verification]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Verification copyWith({
    Object? id = _Undefined,
    int? alertId,
    int? drainPointId,
    String? verifierUserId,
    String? verifierName,
    _izmxfswt.VerificationOutcome? outcome,
    Object? notes = _Undefined,
    DateTime? verifiedAt,
    bool? isSimulated,
  }) {
    return Verification(
      id: id is int? ? id : this.id,
      alertId: alertId ?? this.alertId,
      drainPointId: drainPointId ?? this.drainPointId,
      verifierUserId: verifierUserId ?? this.verifierUserId,
      verifierName: verifierName ?? this.verifierName,
      outcome: outcome ?? this.outcome,
      notes: notes is String? ? notes : this.notes,
      verifiedAt: verifiedAt ?? this.verifiedAt,
      isSimulated: isSimulated ?? this.isSimulated,
    );
  }
}
