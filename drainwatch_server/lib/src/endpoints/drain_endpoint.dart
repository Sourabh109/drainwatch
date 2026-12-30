import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/demo_seed_service.dart';
import '../services/gemini_vision_service.dart';
import '../services/geo_utils.dart';

/// Public read & authenticated write endpoints for DrainPoints and the Dashboard.
class DrainEndpoint extends Endpoint {
  /// Returns honest backend status so the UI can clearly label Gemini vs
  /// development fallback mode.
  Future<SystemStatus> getSystemStatus(Session session) async {
    final configured = GeminiVisionService.isConfigured(session);
    final simulatedCount = await DrainPoint.db.count(
      session,
      where: (t) => t.isSimulated.equals(true),
    );
    return SystemStatus(
      geminiConfigured: configured,
      aiProviderLabel: configured
          ? 'Gemini Vision (${GeminiVisionService.modelName})'
          : 'Development Fallback (GEMINI_API_KEY not configured)',
      storageMode: 'Serverpod Cloud Storage (DB fallback active locally)',
      serverVersion: '1.0.0',
      totalSeededSimulatedDrains: simulatedCount,
    );
  }

  /// Idempotently seeds clearly labelled simulated demonstration data when the
  /// database is empty.
  Future<int> seedDemoData(Session session) async {
    return DemoSeedService.ensureDemoDataSeeded(session);
  }

  /// Lists monitored drain points with optional filtering.
  Future<List<DrainPoint>> listDrains(
    Session session, {
    bool includeSimulated = true,
    String? searchQuery,
    DrainStatus? statusFilter,
  }) async {
    await DemoSeedService.ensureDemoDataSeeded(session);

    final all = await DrainPoint.db.find(
      session,
      where: (t) {
        Expression expr = Constant.bool(true);
        if (!includeSimulated) {
          expr = expr & t.isSimulated.equals(false);
        }
        if (statusFilter != null) {
          expr = expr & t.currentStatus.equals(statusFilter);
        }
        return expr;
      },
      orderBy: (t) => t.updatedAt.desc(),
    );

    final query = searchQuery?.trim().toLowerCase();
    if (query == null || query.isEmpty) {
      return all;
    }

    return all.where((d) {
      return d.name.toLowerCase().contains(query) ||
          d.code.toLowerCase().contains(query) ||
          (d.roadName?.toLowerCase().contains(query) ?? false) ||
          (d.locality?.toLowerCase().contains(query) ?? false);
    }).toList();
  }

  /// Discovers drains within [radiusKm] of the provided GPS coordinate using
  /// the Haversine formula, sorted closest first.
  Future<List<DrainPoint>> getNearbyDrains(
    Session session,
    double latitude,
    double longitude, {
    double radiusKm = 5.0,
    bool includeSimulated = true,
  }) async {
    if (!GeoUtils.isValidCoordinate(latitude, longitude)) {
      throw ArgumentError('Invalid GPS coordinates.');
    }
    if (radiusKm <= 0 || radiusKm > 500) {
      throw ArgumentError('Radius must be between 0 and 500 km.');
    }

    await DemoSeedService.ensureDemoDataSeeded(session);

    final candidates = await DrainPoint.db.find(
      session,
      where: includeSimulated ? null : (t) => t.isSimulated.equals(false),
    );

    final withDistance = <({DrainPoint drain, double distanceKm})>[];
    for (final drain in candidates) {
      final km = GeoUtils.haversineKm(
        lat1: latitude,
        lon1: longitude,
        lat2: drain.latitude,
        lon2: drain.longitude,
      );
      if (km <= radiusKm) {
        withDistance.add((drain: drain, distanceKm: km));
      }
    }

    withDistance.sort((a, b) => a.distanceKm.compareTo(b.distanceKm));
    return withDistance.map((e) => e.drain).toList();
  }

  /// Returns full Drain Memory bundle: drain metadata, timeline entries, alerts,
  /// and human verifications.
  Future<DrainDetailBundle> getDrainDetail(
    Session session,
    int drainPointId,
  ) async {
    final drain = await DrainPoint.db.findById(session, drainPointId);
    if (drain == null) {
      throw StateError('Drain point #$drainPointId was not found.');
    }

    final observations = await Observation.db.find(
      session,
      where: (t) => t.drainPointId.equals(drainPointId),
      orderBy: (t) => t.capturedAt.desc(),
    );

    final analyses = await AIAnalysis.db.find(
      session,
      where: (t) => t.drainPointId.equals(drainPointId),
    );
    final analysisByObsId = {
      for (final a in analyses) a.observationId: a,
    };

    final timeline = observations
        .map(
          (obs) => DrainTimelineEntry(
            observation: obs,
            analysis: analysisByObsId[obs.id],
          ),
        )
        .toList();

    final alerts = await Alert.db.find(
      session,
      where: (t) => t.drainPointId.equals(drainPointId),
      orderBy: (t) => t.createdAt.desc(),
    );

    final verifications = await Verification.db.find(
      session,
      where: (t) => t.drainPointId.equals(drainPointId),
      orderBy: (t) => t.verifiedAt.desc(),
    );

    return DrainDetailBundle(
      drainPoint: drain,
      timeline: timeline,
      alerts: alerts,
      verifications: verifications,
    );
  }

  /// Creates a new monitored roadside drain point (authentication required).
  Future<DrainPoint> createDrainPoint(
    Session session, {
    required String name,
    required double latitude,
    required double longitude,
    String? roadName,
    String? locality,
    String? description,
  }) async {
    final auth = session.authenticated;
    if (auth == null) {
      throw StateError('Please sign in to register a new drain point.');
    }

    final cleanName = name.trim();
    if (cleanName.length < 3 || cleanName.length > 120) {
      throw ArgumentError('Drain name must be between 3 and 120 characters.');
    }
    if (!GeoUtils.isValidCoordinate(latitude, longitude)) {
      throw ArgumentError('Invalid GPS coordinates.');
    }

    final now = DateTime.now().toUtc();
    final count = await DrainPoint.db.count(session);
    final code =
        'DW-${(count + 1).toString().padLeft(4, '0')}-${now.millisecondsSinceEpoch % 1000}';

    return DrainPoint.db.insertRow(
      session,
      DrainPoint(
        code: code,
        name: cleanName,
        description: _trimOrNull(description),
        roadName: _trimOrNull(roadName),
        locality: _trimOrNull(locality),
        latitude: latitude,
        longitude: longitude,
        currentStatus: DrainStatus.unknown,
        latestConditionTrend: ConditionTrend.baseline,
        observationCount: 0,
        lastObservedAt: null,
        isSimulated: false,
        createdByUserId: auth.userIdentifier,
        createdAt: now,
        updatedAt: now,
      ),
    );
  }

  /// Updates metadata for an existing drain point (authentication required).
  Future<DrainPoint> updateDrainPoint(
    Session session, {
    required int drainPointId,
    required String name,
    String? roadName,
    String? locality,
    String? description,
  }) async {
    if (session.authenticated == null) {
      throw StateError('Please sign in to update a drain point.');
    }
    final existing = await DrainPoint.db.findById(session, drainPointId);
    if (existing == null) {
      throw StateError('Drain point #$drainPointId not found.');
    }

    final cleanName = name.trim();
    if (cleanName.length < 3 || cleanName.length > 120) {
      throw ArgumentError('Drain name must be between 3 and 120 characters.');
    }

    final updated = existing.copyWith(
      name: cleanName,
      roadName: _trimOrNull(roadName),
      locality: _trimOrNull(locality),
      description: _trimOrNull(description),
      updatedAt: DateTime.now().toUtc(),
    );
    return DrainPoint.db.updateRow(session, updated);
  }

  /// Computes Home Dashboard KPIs, recent drains, recent condition changes,
  /// and nearby drains (sorted by distance when coordinates are supplied).
  Future<DashboardSummary> getDashboardSummary(
    Session session, {
    double? latitude,
    double? longitude,
  }) async {
    await DemoSeedService.ensureDemoDataSeeded(session);

    final allDrains = await DrainPoint.db.find(
      session,
      orderBy: (t) => t.updatedAt.desc(),
    );

    final totalDrains = allDrains.length;
    final drainsNeedingInspection = allDrains
        .where((d) => d.currentStatus == DrainStatus.needsInspection)
        .length;
    final simulatedDrainCount = allDrains.where((d) => d.isSimulated).length;

    final openAlerts = await Alert.db.count(
      session,
      where: (t) =>
          t.status.equals(AlertStatus.open) |
          t.status.equals(AlertStatus.underReview),
    );
    final totalObservations = await Observation.db.count(session);

    final recentObs = await Observation.db.find(
      session,
      limit: 6,
      orderBy: (t) => t.capturedAt.desc(),
    );
    final obsIds = recentObs.map((o) => o.id!).toSet();
    final recentAnalyses = obsIds.isEmpty
        ? <AIAnalysis>[]
        : await AIAnalysis.db.find(
            session,
            where: (t) => t.observationId.inSet(obsIds),
          );
    final analysisMap = {for (final a in recentAnalyses) a.observationId: a};

    final recentChanges = recentObs
        .map(
          (obs) => DrainTimelineEntry(
            observation: obs,
            analysis: analysisMap[obs.id],
          ),
        )
        .toList();

    List<DrainPoint> nearbyDrains;
    if (latitude != null &&
        longitude != null &&
        GeoUtils.isValidCoordinate(latitude, longitude)) {
      final sorted = [...allDrains]..sort((a, b) {
          final da = GeoUtils.haversineKm(
            lat1: latitude,
            lon1: longitude,
            lat2: a.latitude,
            lon2: a.longitude,
          );
          final db = GeoUtils.haversineKm(
            lat1: latitude,
            lon1: longitude,
            lat2: b.latitude,
            lon2: b.longitude,
          );
          return da.compareTo(db);
        });
      nearbyDrains = sorted.take(5).toList();
    } else {
      nearbyDrains = allDrains.take(5).toList();
    }

    return DashboardSummary(
      totalDrains: totalDrains,
      drainsNeedingInspection: drainsNeedingInspection,
      openAlerts: openAlerts,
      totalObservations: totalObservations,
      simulatedDrainCount: simulatedDrainCount,
      recentDrains: allDrains.take(6).toList(),
      recentChanges: recentChanges,
      nearbyDrains: nearbyDrains,
    );
  }

  String? _trimOrNull(String? value) {
    final trimmed = value?.trim();
    return (trimmed == null || trimmed.isEmpty) ? null : trimmed;
  }
}
