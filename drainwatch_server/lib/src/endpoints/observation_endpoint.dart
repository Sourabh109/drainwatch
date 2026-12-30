import 'dart:typed_data';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/drain_memory_engine.dart';
import '../services/gemini_vision_service.dart';
import '../services/geo_utils.dart';

/// Handles photo uploads, observation persistence, Gemini Vision analysis, and
/// Drain Memory historical comparisons.
class ObservationEndpoint extends Endpoint {
  static const int maxPhotoBytes = 8 * 1024 * 1024; // 8 MB safety limit
  static const Set<String> _allowedMimeTypes = {
    'image/jpeg',
    'image/png',
    'image/webp',
    'image/heic',
  };

  final GeminiVisionService _visionService = GeminiVisionService();

  /// Uploads a drain photograph, stores it in Serverpod Cloud Storage, fetches
  /// prior observations for that drain, runs structured AI analysis (or clearly
  /// labelled development fallback when no API key is configured), executes the
  /// Drain Memory comparison, and creates an inspection Alert if warranted.
  Future<ObservationSubmissionResult> submitObservation(
    Session session, {
    required int drainPointId,
    required ByteData imageBytes,
    required String contentType,
    required double latitude,
    required double longitude,
    String? userNotes,
    DateTime? capturedAt,
  }) async {
    final auth = session.authenticated;
    if (auth == null) {
      throw StateError('Please sign in to submit a drain observation.');
    }

    final drain = await DrainPoint.db.findById(session, drainPointId);
    if (drain == null) {
      throw StateError('Drain point #$drainPointId not found.');
    }

    if (!GeoUtils.isValidCoordinate(latitude, longitude)) {
      throw ArgumentError('Invalid GPS coordinates.');
    }

    final normalizedType = contentType.trim().toLowerCase();
    if (!_allowedMimeTypes.contains(normalizedType)) {
      throw ArgumentError(
        'Unsupported image type "$contentType". Allowed: JPEG, PNG, WebP, HEIC.',
      );
    }

    final length = imageBytes.lengthInBytes;
    if (length == 0 || length > maxPhotoBytes) {
      throw ArgumentError(
        'Photo size must be between 1 byte and ${maxPhotoBytes ~/ (1024 * 1024)} MB.',
      );
    }

    // 1. Resolve observer display name from UserProfile if present.
    final profile = await UserProfile.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(auth.userIdentifier),
    );
    final observerName = profile?.displayName ?? 'Community Observer';

    // 2. Store photo in Serverpod Cloud Storage (public bucket with DB fallback).
    final now = DateTime.now().toUtc();
    final obsTimestamp = (capturedAt ?? now).toUtc();
    final ext = _extensionForMime(normalizedType);
    final storagePath =
        'observations/drain_$drainPointId/${now.millisecondsSinceEpoch}_${auth.userIdentifier.hashCode.abs()}.$ext';

    await session.storage.storeFile(
      storageId: 'public',
      path: storagePath,
      byteData: imageBytes,
    );

    // 3. Retrieve prior history (up to 5 recent entries) for Drain Memory.
    final priorObservations = await Observation.db.find(
      session,
      where: (t) => t.drainPointId.equals(drainPointId),
      orderBy: (t) => t.capturedAt.desc(),
      limit: 5,
    );
    final priorIds = priorObservations.map((o) => o.id!).toSet();
    final priorAnalyses = priorIds.isEmpty
        ? <AIAnalysis>[]
        : await AIAnalysis.db.find(
            session,
            where: (t) => t.observationId.inSet(priorIds),
          );
    final priorAnalysisByObs = {
      for (final a in priorAnalyses) a.observationId: a,
    };

    final recentHistory = priorObservations.reversed
        .map(
          (obs) => DrainTimelineEntry(
            observation: obs,
            analysis: priorAnalysisByObs[obs.id],
          ),
        )
        .toList();

    AIAnalysis? previousComparable;
    for (final obs in priorObservations) {
      final candidate = priorAnalysisByObs[obs.id];
      if (candidate != null &&
          candidate.suitableForAnalysis &&
          candidate.severityScore != null) {
        previousComparable = candidate;
        break;
      }
    }

    // 4. Persist Observation row first.
    final observation = await Observation.db.insertRow(
      session,
      Observation(
        drainPointId: drainPointId,
        observerUserId: auth.userIdentifier,
        observerName: observerName,
        photoStoragePath: storagePath,
        photoContentType: normalizedType,
        photoBytesSize: length,
        latitude: latitude,
        longitude: longitude,
        userNotes: _trimOrNull(userNotes),
        capturedAt: obsTimestamp,
        isSimulated: false,
        createdAt: now,
      ),
    );

    // 5. Run Gemini Vision (or clearly labelled dev fallback if no API key).
    final bytes = imageBytes.buffer.asUint8List(
      imageBytes.offsetInBytes,
      imageBytes.lengthInBytes,
    );
    final report = await _visionService.analyzeDrainPhoto(
      session: session,
      imageBytes: bytes,
      contentType: normalizedType,
      drainPoint: drain,
      recentHistory: recentHistory,
      userNotes: userNotes,
    );

    // 6. Check for existing open alert on this drain.
    final openAlertCount = await Alert.db.count(
      session,
      where: (t) =>
          t.drainPointId.equals(drainPointId) &
          (t.status.equals(AlertStatus.open) |
              t.status.equals(AlertStatus.underReview)),
    );

    // 7. Execute Drain Memory comparison & transparent heuristic scoring.
    final evaluation = DrainMemoryEngine.evaluate(
      current: report,
      previousAnalysis: previousComparable,
      hasOpenAlert: openAlertCount > 0,
      drainName: drain.name,
    );

    // 8. Save AIAnalysis row.
    final analysis = await AIAnalysis.db.insertRow(
      session,
      AIAnalysis(
        observationId: observation.id!,
        drainPointId: drainPointId,
        previousObservationId: previousComparable?.observationId,
        provider: report.provider,
        modelVersion: report.modelVersion,
        isSimulated: false,
        isFallbackAnalysis: report.isFallbackAnalysis,
        suitableForAnalysis: report.suitableForAnalysis,
        debrisLevel: report.debrisLevel,
        visibleWater: report.visibleWater,
        blockageIndicators: report.blockageIndicators,
        imageQuality: report.imageQuality,
        confidence: report.confidence,
        uncertaintyNotes: report.uncertaintyNotes,
        observations: report.observations,
        inspectionRecommended: evaluation.inspectionRecommended,
        conditionTrend: evaluation.conditionTrend,
        comparisonSummary: evaluation.comparisonSummary,
        severityScore: evaluation.severityScore,
        scoringBreakdown: evaluation.scoringBreakdown,
        rawResponseJson: report.rawResponseJson,
        createdAt: now,
      ),
    );

    // 9. Create inspection Alert if recommended and no open alert exists.
    Alert? generatedAlert;
    if (evaluation.shouldCreateAlert &&
        evaluation.alertSeverity != null &&
        evaluation.alertTitle != null &&
        evaluation.alertSummary != null) {
      generatedAlert = await Alert.db.insertRow(
        session,
        Alert(
          drainPointId: drainPointId,
          observationId: observation.id,
          analysisId: analysis.id,
          title: evaluation.alertTitle!,
          summary: evaluation.alertSummary!,
          severity: evaluation.alertSeverity!,
          status: AlertStatus.open,
          reasonCode: evaluation.alertReasonCode ?? 'inspection_recommended',
          isSimulated: false,
          createdAt: now,
          updatedAt: now,
        ),
      );
    }

    // 10. Update DrainPoint summary fields.
    final updatedCount = await Observation.db.count(
      session,
      where: (t) => t.drainPointId.equals(drainPointId),
    );
    final updatedDrain = await DrainPoint.db.updateRow(
      session,
      drain.copyWith(
        currentStatus: evaluation.nextDrainStatus,
        latestConditionTrend: evaluation.conditionTrend,
        observationCount: updatedCount,
        lastObservedAt: obsTimestamp,
        updatedAt: now,
      ),
    );

    return ObservationSubmissionResult(
      observation: observation,
      analysis: analysis,
      previousAnalysis: previousComparable,
      generatedAlert: generatedAlert,
      updatedDrainPoint: updatedDrain,
    );
  }

  /// Returns chronological Drain Memory history for a drain point (newest first).
  Future<List<DrainTimelineEntry>> getObservationHistory(
    Session session,
    int drainPointId,
  ) async {
    final observations = await Observation.db.find(
      session,
      where: (t) => t.drainPointId.equals(drainPointId),
      orderBy: (t) => t.capturedAt.desc(),
    );
    if (observations.isEmpty) return const [];

    final obsIds = observations.map((o) => o.id!).toSet();
    final analyses = await AIAnalysis.db.find(
      session,
      where: (t) => t.observationId.inSet(obsIds),
    );
    final analysisMap = {for (final a in analyses) a.observationId: a};

    return observations
        .map(
          (obs) => DrainTimelineEntry(
            observation: obs,
            analysis: analysisMap[obs.id],
          ),
        )
        .toList();
  }

  /// Returns a public URL for a stored observation photo when available.
  Future<String?> getObservationPhotoUrl(
    Session session,
    String storagePath,
  ) async {
    if (storagePath.startsWith('simulated://')) return null;
    try {
      final uri = await session.storage.publicDownloadUrl(
        storageId: 'public',
        path: storagePath,
      );
      return uri.toString();
    } on CloudStorageException {
      return null;
    }
  }

  /// Returns stored photo bytes (supports local DatabaseCloudStorage fallback).
  Future<ByteData?> getObservationPhotoBytes(
    Session session,
    String storagePath,
  ) async {
    if (storagePath.startsWith('simulated://')) return null;
    if (!storagePath.startsWith('observations/')) {
      throw ArgumentError('Invalid storage path.');
    }
    try {
      return await session.storage.retrieveFile(
        storageId: 'public',
        path: storagePath,
      );
    } on CloudStorageException {
      return null;
    }
  }

  String _extensionForMime(String mime) {
    switch (mime) {
      case 'image/png':
        return 'png';
      case 'image/webp':
        return 'webp';
      case 'image/heic':
        return 'heic';
      default:
        return 'jpg';
    }
  }

  String? _trimOrNull(String? value) {
    final trimmed = value?.trim();
    return (trimmed == null || trimmed.isEmpty) ? null : trimmed;
  }
}
