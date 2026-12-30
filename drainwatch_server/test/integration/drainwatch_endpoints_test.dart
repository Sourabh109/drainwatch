import 'dart:typed_data';

import 'package:drainwatch_server/src/generated/protocol.dart';
import 'package:drainwatch_server/src/services/drain_memory_engine.dart';
import 'package:drainwatch_server/src/services/gemini_vision_service.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  group('DrainMemoryEngine unit logic', () {
    test('records baseline score and does not predict flooding', () {
      final eval = DrainMemoryEngine.evaluate(
        current: VisualConditionReport(
          provider: 'gemini',
          modelVersion: 'gemini-2.5-flash',
          isFallbackAnalysis: false,
          suitableForAnalysis: true,
          debrisLevel: DebrisLevel.none,
          visibleWater: VisibleWaterLevel.none,
          blockageIndicators: const [],
          imageQuality: ImageQuality.good,
          confidence: 0.92,
          uncertaintyNotes: 'Surface view only.',
          observations: const ['Clear grate'],
          inspectionRecommended: false,
        ),
        previousAnalysis: null,
        hasOpenAlert: false,
        drainName: 'Test Drain',
      );

      expect(eval.severityScore, 0);
      expect(eval.conditionTrend, ConditionTrend.baseline);
      expect(eval.shouldCreateAlert, isFalse);
      expect(eval.scoringBreakdown, contains('NOT flood probability'));
    });

    test('detects deterioration and creates alert when condition worsens', () {
      final prev = AIAnalysis(
        observationId: 1,
        drainPointId: 1,
        provider: 'test',
        modelVersion: 'v1',
        isSimulated: false,
        isFallbackAnalysis: false,
        suitableForAnalysis: true,
        debrisLevel: DebrisLevel.none,
        visibleWater: VisibleWaterLevel.none,
        blockageIndicators: const [],
        imageQuality: ImageQuality.good,
        confidence: 0.9,
        observations: const ['Clear'],
        inspectionRecommended: false,
        conditionTrend: ConditionTrend.baseline,
        severityScore: 0,
        createdAt: DateTime.now().toUtc(),
      );

      final eval = DrainMemoryEngine.evaluate(
        current: VisualConditionReport(
          provider: 'gemini',
          modelVersion: 'gemini-2.5-flash',
          isFallbackAnalysis: false,
          suitableForAnalysis: true,
          debrisLevel: DebrisLevel.high,
          visibleWater: VisibleWaterLevel.significant,
          blockageIndicators: const ['Leaf mat', 'Plastic wrappers'],
          imageQuality: ImageQuality.good,
          confidence: 0.88,
          uncertaintyNotes: 'Surface view only.',
          observations: const ['Significant debris and standing water'],
          inspectionRecommended: true,
        ),
        previousAnalysis: prev,
        hasOpenAlert: false,
        drainName: 'Corner Drain',
      );

      expect(eval.conditionTrend, ConditionTrend.deteriorated);
      expect(eval.severityScore, 90); // 55 + 25 + 10
      expect(eval.shouldCreateAlert, isTrue);
      expect(eval.alertSeverity, AlertSeverity.high);
      expect(eval.nextDrainStatus, DrainStatus.needsInspection);
    });

    test('marks unsuitable images as inconclusive with null score', () {
      final eval = DrainMemoryEngine.evaluate(
        current: VisualConditionReport(
          provider: 'gemini',
          modelVersion: 'gemini-2.5-flash',
          isFallbackAnalysis: false,
          suitableForAnalysis: false,
          debrisLevel: DebrisLevel.unknown,
          visibleWater: VisibleWaterLevel.unknown,
          blockageIndicators: const [],
          imageQuality: ImageQuality.unsuitable,
          confidence: 0.1,
          uncertaintyNotes: 'Too blurry.',
          observations: const ['Blurry photo'],
          inspectionRecommended: false,
        ),
        previousAnalysis: null,
        hasOpenAlert: false,
        drainName: 'Corner Drain',
      );

      expect(eval.severityScore, isNull);
      expect(eval.conditionTrend, ConditionTrend.inconclusive);
      expect(eval.shouldCreateAlert, isFalse);
    });
  });

  withServerpod('Given DRAINWATCH backend endpoints', (sessionBuilder, endpoints) {
    test('seeds simulated demonstration drains idempotently', () async {
      final first = await endpoints.drain.seedDemoData(sessionBuilder);
      expect(first, 3);

      final second = await endpoints.drain.seedDemoData(sessionBuilder);
      expect(second, 0);

      final drains = await endpoints.drain.listDrains(
        sessionBuilder,
        includeSimulated: true,
      );
      expect(drains.length, 3);
      expect(drains.every((d) => d.isSimulated), isTrue);

      final summary = await endpoints.drain.getDashboardSummary(sessionBuilder);
      expect(summary.totalDrains, 3);
      expect(summary.drainsNeedingInspection, 1);
      expect(summary.openAlerts, 1);
      expect(summary.simulatedDrainCount, 3);
    });

    test('rejects creating drain point when unauthenticated', () async {
      expect(
        () => endpoints.drain.createDrainPoint(
          sessionBuilder,
          name: 'Unauth Drain',
          latitude: 12.97,
          longitude: 77.59,
        ),
        throwsA(isA<StateError>()),
      );
    });

    test('full Drain Memory flow: create drain, upload 2 photos, detect deterioration, alert, verify', () async {
      final authBuilder = sessionBuilder.copyWith(
        authentication: AuthenticationOverride.authenticationInfo(
          'test-user-001',
          {},
        ),
      );

      // 1. Create profile
      final profile = await endpoints.userProfile.getOrCreateMyProfile(
        authBuilder,
        displayName: 'Field Tester',
        neighborhood: 'Central Ward',
      );
      expect(profile.displayName, 'Field Tester');
      expect(profile.role, UserRole.citizen);

      // 2. Create real (non-simulated) drain point
      final drain = await endpoints.drain.createDrainPoint(
        authBuilder,
        name: 'Oak Street Curb Inlet',
        latitude: 12.9800,
        longitude: 77.6000,
        roadName: 'Oak Street',
        locality: 'Central Ward',
      );
      expect(drain.isSimulated, isFalse);
      expect(drain.observationCount, 0);

      // Fake valid-size image bytes (> 2 KB so dev-fallback treats it as acceptable)
      final sampleBytes = ByteData.view(
        Uint8List.fromList(List.generate(4096, (i) => i % 256)).buffer,
      );

      // 3. Submit baseline clear observation
      final obs1 = await endpoints.observation.submitObservation(
        authBuilder,
        drainPointId: drain.id!,
        imageBytes: sampleBytes,
        contentType: 'image/jpeg',
        latitude: 12.9800,
        longitude: 77.6000,
        userNotes: 'Clear and dry grate',
      );
      expect(obs1.analysis.isFallbackAnalysis, isTrue);
      expect(obs1.analysis.provider, 'dev-fallback');
      expect(obs1.analysis.conditionTrend, ConditionTrend.baseline);
      expect(obs1.generatedAlert, isNull);
      expect(obs1.updatedDrainPoint.observationCount, 1);

      // 4. Submit deteriorated follow-up observation
      final obs2 = await endpoints.observation.submitObservation(
        authBuilder,
        drainPointId: drain.id!,
        imageBytes: sampleBytes,
        contentType: 'image/jpeg',
        latitude: 12.9800,
        longitude: 77.6000,
        userNotes: 'Heavy plastic debris and standing water blocking grate',
      );
      expect(obs2.analysis.conditionTrend, ConditionTrend.deteriorated);
      expect(obs2.generatedAlert, isNotNull);
      expect(obs2.generatedAlert!.status, AlertStatus.open);
      expect(obs2.updatedDrainPoint.observationCount, 2);
      expect(obs2.updatedDrainPoint.currentStatus, DrainStatus.needsInspection);

      // 5. Retrieve stored photo bytes from Serverpod Cloud Storage
      final retrieved = await endpoints.observation.getObservationPhotoBytes(
        authBuilder,
        obs1.observation.photoStoragePath,
      );
      expect(retrieved, isNotNull);
      expect(retrieved!.lengthInBytes, 4096);

      // 6. Retrieve complete Drain Detail bundle & verify timeline ordering
      final bundle = await endpoints.drain.getDrainDetail(authBuilder, drain.id!);
      expect(bundle.timeline.length, 2);
      expect(bundle.alerts.length, 1);

      // 7. Submit community verification check
      final verification = await endpoints.alert.verifyAlert(
        authBuilder,
        alertId: obs2.generatedAlert!.id!,
        outcome: VerificationOutcome.confirmedNeedsCleaning,
        notes: 'Confirmed visible debris on surface.',
      );
      expect(verification.alertId, obs2.generatedAlert!.id);

      // 8. Creator resolves alert
      final resolved = await endpoints.alert.resolveAlert(
        authBuilder,
        alertId: obs2.generatedAlert!.id!,
        newStatus: AlertStatus.resolved,
        notes: 'Surface cleared.',
      );
      expect(resolved.status, AlertStatus.resolved);

      // 9. Stats reflect real user activity
      final stats = await endpoints.userProfile.getMyStats(authBuilder);
      expect(stats.observationCount, 2);
      expect(stats.drainsCreatedCount, 1);
      expect(stats.verificationCount, 2);
    });

    test('getSystemStatus honestly reports Gemini configuration state', () async {
      final status = await endpoints.drain.getSystemStatus(sessionBuilder);
      expect(status.aiProviderLabel, isNotEmpty);
      expect(status.serverVersion, '1.0.0');
    });
  });
}
