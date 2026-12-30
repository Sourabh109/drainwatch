import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Seeds clearly labelled SIMULATED demonstration data when the database has no
/// DrainPoints yet.
///
/// None of these records represent real-world civic reports or actual street
/// locations; every record carries `isSimulated: true` and explicit demo labels
/// so users can immediately explore the Drain Memory timeline.
class DemoSeedService {
  static Future<int> ensureDemoDataSeeded(Session session) async {
    final existingCount = await DrainPoint.db.count(session);
    if (existingCount > 0) {
      return 0;
    }

    final now = DateTime.now().toUtc();
    final day1 = now.subtract(const Duration(days: 2, hours: 3));
    final day2 = now.subtract(const Duration(days: 1, hours: 2));
    final day3 = now.subtract(const Duration(hours: 2));

    // Demo 1: Classic 3-day deterioration story requested for Drain Memory showcase
    final drain1 = await DrainPoint.db.insertRow(
      session,
      DrainPoint(
        code: 'DW-SIM-001',
        name: 'Simulated Demo: Elm Avenue Corner Grate',
        description:
            'SIMULATED DEMONSTRATION DRAIN showing a 3-day Drain Memory progression from clear grate to significant debris and standing water. Not a real-world report.',
        roadName: 'Elm Avenue (Simulated Zone)',
        locality: 'Demo District A',
        latitude: 12.9716,
        longitude: 77.5946,
        currentStatus: DrainStatus.needsInspection,
        latestConditionTrend: ConditionTrend.deteriorated,
        observationCount: 3,
        lastObservedAt: day3,
        isSimulated: true,
        createdByUserId: 'system-demo',
        createdAt: day1,
        updatedAt: day3,
      ),
    );

    final d1o1 = await Observation.db.insertRow(
      session,
      Observation(
        drainPointId: drain1.id!,
        observerUserId: 'system-demo',
        observerName: 'Simulated Demo Sensor',
        photoStoragePath: 'simulated://clear-drain',
        photoContentType: 'image/svg+xml',
        latitude: 12.9716,
        longitude: 77.5946,
        userNotes: 'Day 1 (Simulated): Routine baseline check after street sweeping.',
        capturedAt: day1,
        isSimulated: true,
        createdAt: day1,
      ),
    );

    await AIAnalysis.db.insertRow(
      session,
      AIAnalysis(
        observationId: d1o1.id!,
        drainPointId: drain1.id!,
        provider: 'simulated-demo',
        modelVersion: 'demo-fixture-v1',
        isSimulated: true,
        isFallbackAnalysis: false,
        suitableForAnalysis: true,
        debrisLevel: DebrisLevel.none,
        visibleWater: VisibleWaterLevel.none,
        blockageIndicators: const [],
        imageQuality: ImageQuality.good,
        confidence: 0.91,
        uncertaintyNotes:
            'SIMULATED DEMONSTRATION ENTRY. Only surface appearance is illustrated; underground conditions are never inferred.',
        observations: const [
          'Metal curb grate slots appear clear and unobstructed.',
          'No visible plastic litter, leaves, or standing water on pavement edge.',
        ],
        inspectionRecommended: false,
        conditionTrend: ConditionTrend.baseline,
        comparisonSummary:
            'Day 1 Baseline (Simulated): Clear drain grate established as reference for future observations.',
        severityScore: 0,
        scoringBreakdown:
            'Visible-signal index = 0/100 [debris:none=0 + water:none=0 + indicators:0=0]. Simulated demonstration data.',
        createdAt: day1,
      ),
    );

    final d1o2 = await Observation.db.insertRow(
      session,
      Observation(
        drainPointId: drain1.id!,
        observerUserId: 'system-demo',
        observerName: 'Simulated Demo Sensor',
        photoStoragePath: 'simulated://debris-drain',
        photoContentType: 'image/svg+xml',
        latitude: 12.9716,
        longitude: 77.5946,
        userNotes: 'Day 2 (Simulated): Noticeable dry leaves and wrappers accumulating near curb.',
        capturedAt: day2,
        isSimulated: true,
        createdAt: day2,
      ),
    );

    await AIAnalysis.db.insertRow(
      session,
      AIAnalysis(
        observationId: d1o2.id!,
        drainPointId: drain1.id!,
        previousObservationId: d1o1.id,
        provider: 'simulated-demo',
        modelVersion: 'demo-fixture-v1',
        isSimulated: true,
        isFallbackAnalysis: false,
        suitableForAnalysis: true,
        debrisLevel: DebrisLevel.moderate,
        visibleWater: VisibleWaterLevel.damp,
        blockageIndicators: const [
          'Fallen leaves covering ~35% of grate slots',
          'Scattered plastic wrappers along curb edge',
        ],
        imageQuality: ImageQuality.good,
        confidence: 0.86,
        uncertaintyNotes:
            'SIMULATED DEMONSTRATION ENTRY. Reflects surface debris cues only; does not predict flooding.',
        observations: const [
          'Moderate accumulation of leaves and lightweight plastic waste on top of grate.',
          'Gutter edge appears damp with no significant pooling yet.',
        ],
        inspectionRecommended: false,
        conditionTrend: ConditionTrend.deteriorated,
        comparisonSummary:
            'Day 2 vs Day 1 (Simulated): Debris increased from none to moderate (visible-signal index 0 → 53). Monitor closely.',
        severityScore: 53,
        scoringBreakdown:
            'Visible-signal index = 53/100 [debris:moderate=35 + water:damp=8 + indicators:2=10]. Simulated demonstration data.',
        createdAt: day2,
      ),
    );

    final d1o3 = await Observation.db.insertRow(
      session,
      Observation(
        drainPointId: drain1.id!,
        observerUserId: 'system-demo',
        observerName: 'Simulated Demo Sensor',
        photoStoragePath: 'simulated://blocked-water-drain',
        photoContentType: 'image/svg+xml',
        latitude: 12.9716,
        longitude: 77.5946,
        userNotes: 'Day 3 (Simulated): Significant plastic & leaf mat with visible standing water.',
        capturedAt: day3,
        isSimulated: true,
        createdAt: day3,
      ),
    );

    final d1a3 = await AIAnalysis.db.insertRow(
      session,
      AIAnalysis(
        observationId: d1o3.id!,
        drainPointId: drain1.id!,
        previousObservationId: d1o2.id,
        provider: 'simulated-demo',
        modelVersion: 'demo-fixture-v1',
        isSimulated: true,
        isFallbackAnalysis: false,
        suitableForAnalysis: true,
        debrisLevel: DebrisLevel.high,
        visibleWater: VisibleWaterLevel.significant,
        blockageIndicators: const [
          'Dense leaf and plastic mat obstructing majority of visible grate',
          'Standing water pooling along curb apron',
          'Reduced visible water entry area',
        ],
        imageQuality: ImageQuality.good,
        confidence: 0.88,
        uncertaintyNotes:
            'SIMULATED DEMONSTRATION ENTRY. Does not predict flooding or inspect underground pipes. Human inspection required to verify obstruction.',
        observations: const [
          'Significant visible debris accumulation across the inlet grate.',
          'Standing water pooling immediately adjacent to the grate opening.',
          'Progressive deterioration observed across 3 consecutive simulated days.',
        ],
        inspectionRecommended: true,
        conditionTrend: ConditionTrend.deteriorated,
        comparisonSummary:
            'Day 3 vs Day 2 (Simulated): Further deterioration detected (visible-signal index 53 → 95). Significant debris and standing water warrant human inspection.',
        severityScore: 95,
        scoringBreakdown:
            'Visible-signal index = 95/100 [debris:high=55 + water:significant=25 + indicators:3=15]. Simulated demonstration data.',
        createdAt: day3,
      ),
    );

    await Alert.db.insertRow(
      session,
      Alert(
        drainPointId: drain1.id!,
        observationId: d1o3.id,
        analysisId: d1a3.id,
        title: 'Simulated Demo Alert: Elm Avenue Corner Grate',
        summary:
            'SIMULATED: Progressive 3-day deterioration from clear (Day 1) to significant debris & standing water (Day 3). Visible-signal index 0 → 53 → 95. Human verification recommended.',
        severity: AlertSeverity.high,
        status: AlertStatus.open,
        reasonCode: 'high_debris_and_water',
        isSimulated: true,
        createdAt: day3,
        updatedAt: day3,
      ),
    );

    // Demo 2: Improvement after clearing & human verification
    final drain2 = await DrainPoint.db.insertRow(
      session,
      DrainPoint(
        code: 'DW-SIM-002',
        name: 'Simulated Demo: Market Road Storm Inlet',
        description:
            'SIMULATED DEMONSTRATION DRAIN illustrating an improved condition trend after maintenance clearing. Not a real-world report.',
        roadName: 'Market Road (Simulated Zone)',
        locality: 'Demo District A',
        latitude: 12.9762,
        longitude: 77.6012,
        currentStatus: DrainStatus.clear,
        latestConditionTrend: ConditionTrend.improved,
        observationCount: 2,
        lastObservedAt: day3.subtract(const Duration(hours: 5)),
        isSimulated: true,
        createdByUserId: 'system-demo',
        createdAt: day1,
        updatedAt: day3.subtract(const Duration(hours: 5)),
      ),
    );

    final d2o1 = await Observation.db.insertRow(
      session,
      Observation(
        drainPointId: drain2.id!,
        observerUserId: 'system-demo',
        observerName: 'Simulated Demo Sensor',
        photoStoragePath: 'simulated://debris-drain',
        photoContentType: 'image/svg+xml',
        latitude: 12.9762,
        longitude: 77.6012,
        userNotes: 'Day 1 (Simulated): Post-market litter around grate.',
        capturedAt: day1,
        isSimulated: true,
        createdAt: day1,
      ),
    );

    final d2a1 = await AIAnalysis.db.insertRow(
      session,
      AIAnalysis(
        observationId: d2o1.id!,
        drainPointId: drain2.id!,
        provider: 'simulated-demo',
        modelVersion: 'demo-fixture-v1',
        isSimulated: true,
        isFallbackAnalysis: false,
        suitableForAnalysis: true,
        debrisLevel: DebrisLevel.high,
        visibleWater: VisibleWaterLevel.shallow,
        blockageIndicators: const [
          'Organic waste and cardboard fragments covering grate',
        ],
        imageQuality: ImageQuality.acceptable,
        confidence: 0.80,
        uncertaintyNotes: 'SIMULATED DEMONSTRATION ENTRY.',
        observations: const [
          'High surface litter detected around curb inlet after simulated market day.',
        ],
        inspectionRecommended: true,
        conditionTrend: ConditionTrend.baseline,
        comparisonSummary: 'Simulated baseline showing pre-clearing condition.',
        severityScore: 76,
        scoringBreakdown:
            'Visible-signal index = 76/100 [debris:high=55 + water:shallow=16 + indicators:1=5]. Simulated demonstration data.',
        createdAt: day1,
      ),
    );

    final d2Alert = await Alert.db.insertRow(
      session,
      Alert(
        drainPointId: drain2.id!,
        observationId: d2o1.id,
        analysisId: d2a1.id,
        title: 'Simulated Demo Alert: Market Road Storm Inlet (Resolved)',
        summary:
            'SIMULATED: Initial litter build-up verified and cleared during routine demo inspection.',
        severity: AlertSeverity.medium,
        status: AlertStatus.resolved,
        reasonCode: 'inspection_recommended',
        isSimulated: true,
        createdAt: day1,
        updatedAt: day2,
        resolvedAt: day2,
        resolvedByUserId: 'system-demo',
      ),
    );

    await Verification.db.insertRow(
      session,
      Verification(
        alertId: d2Alert.id!,
        drainPointId: drain2.id!,
        verifierUserId: 'system-demo',
        verifierName: 'Demo Municipal Verifier',
        outcome: VerificationOutcome.confirmedNeedsCleaning,
        notes: 'SIMULATED: Surface debris removed and inlet photographed again.',
        verifiedAt: day2,
        isSimulated: true,
      ),
    );

    final d2o2 = await Observation.db.insertRow(
      session,
      Observation(
        drainPointId: drain2.id!,
        observerUserId: 'system-demo',
        observerName: 'Simulated Demo Sensor',
        photoStoragePath: 'simulated://clear-drain',
        photoContentType: 'image/svg+xml',
        latitude: 12.9762,
        longitude: 77.6012,
        userNotes: 'Follow-up (Simulated): Inlet cleared.',
        capturedAt: day3.subtract(const Duration(hours: 5)),
        isSimulated: true,
        createdAt: day3.subtract(const Duration(hours: 5)),
      ),
    );

    await AIAnalysis.db.insertRow(
      session,
      AIAnalysis(
        observationId: d2o2.id!,
        drainPointId: drain2.id!,
        previousObservationId: d2o1.id,
        provider: 'simulated-demo',
        modelVersion: 'demo-fixture-v1',
        isSimulated: true,
        isFallbackAnalysis: false,
        suitableForAnalysis: true,
        debrisLevel: DebrisLevel.low,
        visibleWater: VisibleWaterLevel.none,
        blockageIndicators: const [],
        imageQuality: ImageQuality.good,
        confidence: 0.89,
        uncertaintyNotes: 'SIMULATED DEMONSTRATION ENTRY.',
        observations: const [
          'Majority of surface debris cleared; only sparse leaf fragments remain.',
          'No standing water visible.',
        ],
        inspectionRecommended: false,
        conditionTrend: ConditionTrend.improved,
        comparisonSummary:
            'Simulated follow-up: Visible condition improved significantly (index 76 → 15).',
        severityScore: 15,
        scoringBreakdown:
            'Visible-signal index = 15/100 [debris:low=15 + water:none=0 + indicators:0=0]. Simulated demonstration data.',
        createdAt: day3.subtract(const Duration(hours: 5)),
      ),
    );

    // Demo 3: Unchanged clear baseline
    final drain3 = await DrainPoint.db.insertRow(
      session,
      DrainPoint(
        code: 'DW-SIM-003',
        name: 'Simulated Demo: Riverside Footpath Drain',
        description:
            'SIMULATED DEMONSTRATION DRAIN illustrating a stable, clear grate over time. Not a real-world report.',
        roadName: 'Riverside Footpath (Simulated Zone)',
        locality: 'Demo District B',
        latitude: 12.9675,
        longitude: 77.5891,
        currentStatus: DrainStatus.clear,
        latestConditionTrend: ConditionTrend.unchanged,
        observationCount: 2,
        lastObservedAt: day3.subtract(const Duration(hours: 8)),
        isSimulated: true,
        createdByUserId: 'system-demo',
        createdAt: day1,
        updatedAt: day3.subtract(const Duration(hours: 8)),
      ),
    );

    final d3o1 = await Observation.db.insertRow(
      session,
      Observation(
        drainPointId: drain3.id!,
        observerUserId: 'system-demo',
        observerName: 'Simulated Demo Sensor',
        photoStoragePath: 'simulated://clear-drain',
        photoContentType: 'image/svg+xml',
        latitude: 12.9675,
        longitude: 77.5891,
        userNotes: 'Day 1 (Simulated): Clear footpath grate.',
        capturedAt: day1,
        isSimulated: true,
        createdAt: day1,
      ),
    );

    await AIAnalysis.db.insertRow(
      session,
      AIAnalysis(
        observationId: d3o1.id!,
        drainPointId: drain3.id!,
        provider: 'simulated-demo',
        modelVersion: 'demo-fixture-v1',
        isSimulated: true,
        isFallbackAnalysis: false,
        suitableForAnalysis: true,
        debrisLevel: DebrisLevel.none,
        visibleWater: VisibleWaterLevel.none,
        blockageIndicators: const [],
        imageQuality: ImageQuality.good,
        confidence: 0.93,
        uncertaintyNotes: 'SIMULATED DEMONSTRATION ENTRY.',
        observations: const ['Clear grate slots with no visible debris.'],
        inspectionRecommended: false,
        conditionTrend: ConditionTrend.baseline,
        comparisonSummary: 'Simulated baseline: Clear surface condition.',
        severityScore: 0,
        scoringBreakdown:
            'Visible-signal index = 0/100 [debris:none=0 + water:none=0 + indicators:0=0]. Simulated demonstration data.',
        createdAt: day1,
      ),
    );

    final d3o2 = await Observation.db.insertRow(
      session,
      Observation(
        drainPointId: drain3.id!,
        observerUserId: 'system-demo',
        observerName: 'Simulated Demo Sensor',
        photoStoragePath: 'simulated://clear-drain',
        photoContentType: 'image/svg+xml',
        latitude: 12.9675,
        longitude: 77.5891,
        userNotes: 'Follow-up (Simulated): Still clear.',
        capturedAt: day3.subtract(const Duration(hours: 8)),
        isSimulated: true,
        createdAt: day3.subtract(const Duration(hours: 8)),
      ),
    );

    await AIAnalysis.db.insertRow(
      session,
      AIAnalysis(
        observationId: d3o2.id!,
        drainPointId: drain3.id!,
        previousObservationId: d3o1.id,
        provider: 'simulated-demo',
        modelVersion: 'demo-fixture-v1',
        isSimulated: true,
        isFallbackAnalysis: false,
        suitableForAnalysis: true,
        debrisLevel: DebrisLevel.none,
        visibleWater: VisibleWaterLevel.none,
        blockageIndicators: const [],
        imageQuality: ImageQuality.good,
        confidence: 0.92,
        uncertaintyNotes: 'SIMULATED DEMONSTRATION ENTRY.',
        observations: const ['Grate remains clear with no visible change.'],
        inspectionRecommended: false,
        conditionTrend: ConditionTrend.unchanged,
        comparisonSummary:
            'Simulated follow-up: Condition unchanged (index 0 → 0).',
        severityScore: 0,
        scoringBreakdown:
            'Visible-signal index = 0/100 [debris:none=0 + water:none=0 + indicators:0=0]. Simulated demonstration data.',
        createdAt: day3.subtract(const Duration(hours: 8)),
      ),
    );

    session.log('Seeded 3 clearly labelled SIMULATED demonstration drains.');
    return 3;
  }
}
