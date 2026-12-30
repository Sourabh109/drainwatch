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

/// A timestamped photograph and location record for a specific DrainPoint.
abstract class Observation
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Observation._({
    this.id,
    required this.drainPointId,
    this.observerUserId,
    this.observerName,
    required this.photoStoragePath,
    this.photoContentType,
    this.photoBytesSize,
    required this.latitude,
    required this.longitude,
    this.userNotes,
    required this.capturedAt,
    required this.isSimulated,
    required this.createdAt,
  });

  factory Observation({
    int? id,
    required int drainPointId,
    String? observerUserId,
    String? observerName,
    required String photoStoragePath,
    String? photoContentType,
    int? photoBytesSize,
    required double latitude,
    required double longitude,
    String? userNotes,
    required DateTime capturedAt,
    required bool isSimulated,
    required DateTime createdAt,
  }) = _ObservationImpl;

  factory Observation.fromJson(Map<String, dynamic> jsonSerialization) {
    return Observation(
      id: jsonSerialization['id'] as int?,
      drainPointId: jsonSerialization['drainPointId'] as int,
      observerUserId: jsonSerialization['observerUserId'] as String?,
      observerName: jsonSerialization['observerName'] as String?,
      photoStoragePath: jsonSerialization['photoStoragePath'] as String,
      photoContentType: jsonSerialization['photoContentType'] as String?,
      photoBytesSize: jsonSerialization['photoBytesSize'] as int?,
      latitude: (jsonSerialization['latitude'] as num).toDouble(),
      longitude: (jsonSerialization['longitude'] as num).toDouble(),
      userNotes: jsonSerialization['userNotes'] as String?,
      capturedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['capturedAt'],
      ),
      isSimulated: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['isSimulated'],
      ),
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int drainPointId;

  String? observerUserId;

  String? observerName;

  String photoStoragePath;

  String? photoContentType;

  int? photoBytesSize;

  double latitude;

  double longitude;

  String? userNotes;

  DateTime capturedAt;

  /// True only for clearly labelled simulated demonstration records.
  bool isSimulated;

  DateTime createdAt;

  /// Returns a shallow copy of this [Observation]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Observation copyWith({
    int? id,
    int? drainPointId,
    String? observerUserId,
    String? observerName,
    String? photoStoragePath,
    String? photoContentType,
    int? photoBytesSize,
    double? latitude,
    double? longitude,
    String? userNotes,
    DateTime? capturedAt,
    bool? isSimulated,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Observation',
      if (id != null) 'id': id,
      'drainPointId': drainPointId,
      if (observerUserId != null) 'observerUserId': observerUserId,
      if (observerName != null) 'observerName': observerName,
      'photoStoragePath': photoStoragePath,
      if (photoContentType != null) 'photoContentType': photoContentType,
      if (photoBytesSize != null) 'photoBytesSize': photoBytesSize,
      'latitude': latitude,
      'longitude': longitude,
      if (userNotes != null) 'userNotes': userNotes,
      'capturedAt': capturedAt.toJson(),
      'isSimulated': isSimulated,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Observation',
      if (id != null) 'id': id,
      'drainPointId': drainPointId,
      if (observerUserId != null) 'observerUserId': observerUserId,
      if (observerName != null) 'observerName': observerName,
      'photoStoragePath': photoStoragePath,
      if (photoContentType != null) 'photoContentType': photoContentType,
      if (photoBytesSize != null) 'photoBytesSize': photoBytesSize,
      'latitude': latitude,
      'longitude': longitude,
      if (userNotes != null) 'userNotes': userNotes,
      'capturedAt': capturedAt.toJson(),
      'isSimulated': isSimulated,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ObservationImpl extends Observation {
  _ObservationImpl({
    int? id,
    required int drainPointId,
    String? observerUserId,
    String? observerName,
    required String photoStoragePath,
    String? photoContentType,
    int? photoBytesSize,
    required double latitude,
    required double longitude,
    String? userNotes,
    required DateTime capturedAt,
    required bool isSimulated,
    required DateTime createdAt,
  }) : super._(
         id: id,
         drainPointId: drainPointId,
         observerUserId: observerUserId,
         observerName: observerName,
         photoStoragePath: photoStoragePath,
         photoContentType: photoContentType,
         photoBytesSize: photoBytesSize,
         latitude: latitude,
         longitude: longitude,
         userNotes: userNotes,
         capturedAt: capturedAt,
         isSimulated: isSimulated,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [Observation]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Observation copyWith({
    Object? id = _Undefined,
    int? drainPointId,
    Object? observerUserId = _Undefined,
    Object? observerName = _Undefined,
    String? photoStoragePath,
    Object? photoContentType = _Undefined,
    Object? photoBytesSize = _Undefined,
    double? latitude,
    double? longitude,
    Object? userNotes = _Undefined,
    DateTime? capturedAt,
    bool? isSimulated,
    DateTime? createdAt,
  }) {
    return Observation(
      id: id is int? ? id : this.id,
      drainPointId: drainPointId ?? this.drainPointId,
      observerUserId: observerUserId is String?
          ? observerUserId
          : this.observerUserId,
      observerName: observerName is String? ? observerName : this.observerName,
      photoStoragePath: photoStoragePath ?? this.photoStoragePath,
      photoContentType: photoContentType is String?
          ? photoContentType
          : this.photoContentType,
      photoBytesSize: photoBytesSize is int?
          ? photoBytesSize
          : this.photoBytesSize,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      userNotes: userNotes is String? ? userNotes : this.userNotes,
      capturedAt: capturedAt ?? this.capturedAt,
      isSimulated: isSimulated ?? this.isSimulated,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
