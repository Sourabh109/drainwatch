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
import 'condition_trend.dart' as _ikttqbgn;
import 'drain_status.dart' as _iojyvmnk;

/// A monitored public roadside drain with its persistent digital history.
abstract class DrainPoint
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  DrainPoint._({
    this.id,
    required this.code,
    required this.name,
    this.description,
    this.roadName,
    this.locality,
    required this.latitude,
    required this.longitude,
    required this.currentStatus,
    required this.latestConditionTrend,
    required this.observationCount,
    this.lastObservedAt,
    required this.isSimulated,
    this.createdByUserId,
    required this.createdAt,
    required this.updatedAt,
  });

  factory DrainPoint({
    int? id,
    required String code,
    required String name,
    String? description,
    String? roadName,
    String? locality,
    required double latitude,
    required double longitude,
    required _iojyvmnk.DrainStatus currentStatus,
    required _ikttqbgn.ConditionTrend latestConditionTrend,
    required int observationCount,
    DateTime? lastObservedAt,
    required bool isSimulated,
    String? createdByUserId,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _DrainPointImpl;

  factory DrainPoint.fromJson(Map<String, dynamic> jsonSerialization) {
    return DrainPoint(
      id: jsonSerialization['id'] as int?,
      code: jsonSerialization['code'] as String,
      name: jsonSerialization['name'] as String,
      description: jsonSerialization['description'] as String?,
      roadName: jsonSerialization['roadName'] as String?,
      locality: jsonSerialization['locality'] as String?,
      latitude: (jsonSerialization['latitude'] as num).toDouble(),
      longitude: (jsonSerialization['longitude'] as num).toDouble(),
      currentStatus: _iojyvmnk.DrainStatus.fromJson(
        (jsonSerialization['currentStatus'] as String),
      ),
      latestConditionTrend: _ikttqbgn.ConditionTrend.fromJson(
        (jsonSerialization['latestConditionTrend'] as String),
      ),
      observationCount: jsonSerialization['observationCount'] as int,
      lastObservedAt: jsonSerialization['lastObservedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['lastObservedAt'],
            ),
      isSimulated: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['isSimulated'],
      ),
      createdByUserId: jsonSerialization['createdByUserId'] as String?,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String code;

  String name;

  String? description;

  String? roadName;

  String? locality;

  double latitude;

  double longitude;

  _iojyvmnk.DrainStatus currentStatus;

  _ikttqbgn.ConditionTrend latestConditionTrend;

  int observationCount;

  DateTime? lastObservedAt;

  /// True only for clearly labelled simulated demonstration records.
  bool isSimulated;

  String? createdByUserId;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [DrainPoint]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  DrainPoint copyWith({
    int? id,
    String? code,
    String? name,
    String? description,
    String? roadName,
    String? locality,
    double? latitude,
    double? longitude,
    _iojyvmnk.DrainStatus? currentStatus,
    _ikttqbgn.ConditionTrend? latestConditionTrend,
    int? observationCount,
    DateTime? lastObservedAt = const _isc.$UndefinedDateTime(),
    bool? isSimulated,
    String? createdByUserId,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DrainPoint',
      if (id != null) 'id': id,
      'code': code,
      'name': name,
      if (description != null) 'description': description,
      if (roadName != null) 'roadName': roadName,
      if (locality != null) 'locality': locality,
      'latitude': latitude,
      'longitude': longitude,
      'currentStatus': currentStatus.toJson(),
      'latestConditionTrend': latestConditionTrend.toJson(),
      'observationCount': observationCount,
      if (lastObservedAt != null) 'lastObservedAt': lastObservedAt?.toJson(),
      'isSimulated': isSimulated,
      if (createdByUserId != null) 'createdByUserId': createdByUserId,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DrainPoint',
      if (id != null) 'id': id,
      'code': code,
      'name': name,
      if (description != null) 'description': description,
      if (roadName != null) 'roadName': roadName,
      if (locality != null) 'locality': locality,
      'latitude': latitude,
      'longitude': longitude,
      'currentStatus': currentStatus.toJson(),
      'latestConditionTrend': latestConditionTrend.toJson(),
      'observationCount': observationCount,
      if (lastObservedAt != null) 'lastObservedAt': lastObservedAt?.toJson(),
      'isSimulated': isSimulated,
      if (createdByUserId != null) 'createdByUserId': createdByUserId,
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

class _DrainPointImpl extends DrainPoint {
  _DrainPointImpl({
    int? id,
    required String code,
    required String name,
    String? description,
    String? roadName,
    String? locality,
    required double latitude,
    required double longitude,
    required _iojyvmnk.DrainStatus currentStatus,
    required _ikttqbgn.ConditionTrend latestConditionTrend,
    required int observationCount,
    DateTime? lastObservedAt,
    required bool isSimulated,
    String? createdByUserId,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         code: code,
         name: name,
         description: description,
         roadName: roadName,
         locality: locality,
         latitude: latitude,
         longitude: longitude,
         currentStatus: currentStatus,
         latestConditionTrend: latestConditionTrend,
         observationCount: observationCount,
         lastObservedAt: lastObservedAt,
         isSimulated: isSimulated,
         createdByUserId: createdByUserId,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [DrainPoint]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  DrainPoint copyWith({
    Object? id = _Undefined,
    String? code,
    String? name,
    Object? description = _Undefined,
    Object? roadName = _Undefined,
    Object? locality = _Undefined,
    double? latitude,
    double? longitude,
    _iojyvmnk.DrainStatus? currentStatus,
    _ikttqbgn.ConditionTrend? latestConditionTrend,
    int? observationCount,
    DateTime? lastObservedAt = const _isc.$UndefinedDateTime(),
    bool? isSimulated,
    Object? createdByUserId = _Undefined,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return DrainPoint(
      id: id is int? ? id : this.id,
      code: code ?? this.code,
      name: name ?? this.name,
      description: description is String? ? description : this.description,
      roadName: roadName is String? ? roadName : this.roadName,
      locality: locality is String? ? locality : this.locality,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      currentStatus: currentStatus ?? this.currentStatus,
      latestConditionTrend: latestConditionTrend ?? this.latestConditionTrend,
      observationCount: observationCount ?? this.observationCount,
      lastObservedAt: lastObservedAt is _isc.UndefinedSentinel
          ? this.lastObservedAt
          : lastObservedAt,
      isSimulated: isSimulated ?? this.isSimulated,
      createdByUserId: createdByUserId is String?
          ? createdByUserId
          : this.createdByUserId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
