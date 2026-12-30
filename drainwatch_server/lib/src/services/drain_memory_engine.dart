import 'dart:math' as math;

import '../generated/protocol.dart';
import 'gemini_vision_service.dart';

/// Transparent outcome produced by the [DrainMemoryEngine].
class DrainMemoryEvaluation {
  DrainMemoryEvaluation({
    required this.severityScore,
    required this.scoringBreakdown,
    required this.conditionTrend,
    required this.comparisonSummary,
    required this.inspectionRecommended,
    required this.nextDrainStatus,
    required this.shouldCreateAlert,
    this.alertSeverity,
    this.alertTitle,
    this.alertSummary,
    this.alertReasonCode,
  });

  /// Visible-signal heuristic from 0 to 100 (or null if unsuitable/unknown).
  /// Explicitly NOT a flood prediction or underground capacity metric.
  final int? severityScore;
  final String scoringBreakdown;
  final ConditionTrend conditionTrend;
  final String comparisonSummary;
  final bool inspectionRecommended;
  final DrainStatus nextDrainStatus;
  final bool shouldCreateAlert;
  final AlertSeverity? alertSeverity;
  final String? alertTitle;
  final String? alertSummary;
  final String? alertReasonCode;
}

/// Core DRAINWATCH **Drain Memory Engine**.
///
/// Compares a new structured visual observation against the drain's prior
/// history using transparent, documented rules:
///
/// - **Debris weight**: none=0, low=15, moderate=35, high=55, severe=75
/// - **Visible water weight**: none=0, damp=8, shallow=16, significant=25
/// - **Blockage indicator weight**: min(15, indicatorCount * 5)
/// - Total capped at 100. Returned as `null` when image is unsuitable or both
///   debris and water are unknown.
///
/// This heuristic measures *visible surface condition signals only*. It never
/// predicts flooding or infers underground pipe health.
class DrainMemoryEngine {
  static int debrisWeight(DebrisLevel level) {
    switch (level) {
      case DebrisLevel.none:
        return 0;
      case DebrisLevel.low:
        return 15;
      case DebrisLevel.moderate:
        return 35;
      case DebrisLevel.high:
        return 55;
      case DebrisLevel.severe:
        return 75;
      case DebrisLevel.unknown:
        return 0;
    }
  }

  static int waterWeight(VisibleWaterLevel level) {
    switch (level) {
      case VisibleWaterLevel.none:
        return 0;
      case VisibleWaterLevel.damp:
        return 8;
      case VisibleWaterLevel.shallow:
        return 16;
      case VisibleWaterLevel.significant:
        return 25;
      case VisibleWaterLevel.unknown:
        return 0;
    }
  }

  static DrainMemoryEvaluation evaluate({
    required VisualConditionReport current,
    required AIAnalysis? previousAnalysis,
    required bool hasOpenAlert,
    required String drainName,
  }) {
    final allUnknown = current.debrisLevel == DebrisLevel.unknown &&
        current.visibleWater == VisibleWaterLevel.unknown &&
        current.blockageIndicators.isEmpty;

    int? score;
    String breakdown;

    if (!current.suitableForAnalysis ||
        current.imageQuality == ImageQuality.unsuitable ||
        allUnknown) {
      score = null;
      breakdown =
          'No visible-signal index computed (image unsuitable or condition signals unknown). '
          'Formula: debris (0–75) + visible water (0–25) + blockage indicators (0–15, capped at 100). '
          'Not a flood prediction.';
    } else {
      final d = debrisWeight(current.debrisLevel);
      final w = waterWeight(current.visibleWater);
      final i = math.min(15, current.blockageIndicators.length * 5);
      score = math.min(100, d + w + i);
      breakdown =
          'Visible-signal index = $score/100 [debris:${current.debrisLevel.name}=$d + '
          'water:${current.visibleWater.name}=$w + '
          'indicators:${current.blockageIndicators.length}=$i (cap 15)]. '
          'Heuristic reflects surface photo cues only — NOT flood probability or underground state.';
    }

    // Compare against the most recent comparable analysis for this drain.
    ConditionTrend trend;
    String comparison;

    if (!current.suitableForAnalysis ||
        current.imageQuality == ImageQuality.unsuitable ||
        score == null) {
      trend = ConditionTrend.inconclusive;
      comparison =
          'Image quality or missing visual signals prevented reliable comparison with prior observations. Please capture a clearer daylight photograph.';
    } else if (previousAnalysis == null ||
        previousAnalysis.severityScore == null) {
      trend = ConditionTrend.baseline;
      comparison =
          'Baseline observation recorded for Drain Memory (visible-signal index: $score/100). Future photos of this drain will be compared against this reference.';
    } else {
      final prevScore = previousAnalysis.severityScore!;
      final delta = score - prevScore;
      final debrisWorsened = current.debrisLevel.index >
              previousAnalysis.debrisLevel.index &&
          current.debrisLevel != DebrisLevel.unknown &&
          previousAnalysis.debrisLevel != DebrisLevel.unknown;
      final waterWorsened = current.visibleWater.index >
              previousAnalysis.visibleWater.index &&
          current.visibleWater != VisibleWaterLevel.unknown &&
          previousAnalysis.visibleWater != VisibleWaterLevel.unknown;

      if (delta >= 15 || (debrisWorsened && waterWorsened)) {
        trend = ConditionTrend.deteriorated;
        comparison =
            'Visible condition appears deteriorated compared to the previous observation '
            '(index $prevScore → $score, +$delta; debris ${previousAnalysis.debrisLevel.name} → ${current.debrisLevel.name}; '
            'visible water ${previousAnalysis.visibleWater.name} → ${current.visibleWater.name}). '
            'Human inspection is recommended to confirm whether clearing is needed.';
      } else if (delta <= -15) {
        trend = ConditionTrend.improved;
        comparison =
            'Visible condition appears improved compared to the previous observation '
            '(index $prevScore → $score, $delta; debris ${previousAnalysis.debrisLevel.name} → ${current.debrisLevel.name}; '
            'visible water ${previousAnalysis.visibleWater.name} → ${current.visibleWater.name}).';
      } else {
        trend = ConditionTrend.unchanged;
        comparison =
            'Visible condition appears largely unchanged compared to the previous observation '
            '(index $prevScore → $score, delta ${delta >= 0 ? '+$delta' : '$delta'}).';
      }
    }

    // Override with AI's qualitative comparison summary when present and helpful.
    if (current.comparisonSummary != null &&
        current.comparisonSummary!.trim().isNotEmpty &&
        !current.isFallbackAnalysis &&
        trend != ConditionTrend.inconclusive) {
      comparison = '${current.comparisonSummary!.trim()} ($comparison)';
    }

    final highVisibleSignals = current.debrisLevel == DebrisLevel.high ||
        current.debrisLevel == DebrisLevel.severe ||
        (current.debrisLevel == DebrisLevel.moderate &&
            current.visibleWater == VisibleWaterLevel.significant);

    final inspectionRecommended = current.inspectionRecommended ||
        trend == ConditionTrend.deteriorated ||
        highVisibleSignals;

    DrainStatus nextStatus;
    if (score == null) {
      nextStatus = DrainStatus.unknown;
    } else if (inspectionRecommended && (score >= 45 || trend == ConditionTrend.deteriorated)) {
      nextStatus = DrainStatus.needsInspection;
    } else if (score >= 20 || current.visibleWater == VisibleWaterLevel.shallow) {
      nextStatus = DrainStatus.monitor;
    } else {
      nextStatus = DrainStatus.clear;
    }

    bool shouldCreateAlert = false;
    AlertSeverity? alertSeverity;
    String? alertTitle;
    String? alertSummary;
    String? alertReasonCode;

    if (!hasOpenAlert && inspectionRecommended && score != null) {
      shouldCreateAlert = true;
      if (current.debrisLevel == DebrisLevel.severe ||
          (current.debrisLevel == DebrisLevel.high &&
              current.visibleWater == VisibleWaterLevel.significant) ||
          score >= 70) {
        alertSeverity = AlertSeverity.high;
        alertReasonCode = 'high_debris_and_water';
        alertTitle = 'Priority inspection suggested: $drainName';
      } else if (trend == ConditionTrend.deteriorated) {
        alertSeverity = AlertSeverity.medium;
        alertReasonCode = 'deterioration_detected';
        alertTitle = 'Condition deteriorated: $drainName';
      } else {
        alertSeverity = AlertSeverity.low;
        alertReasonCode = 'inspection_recommended';
        alertTitle = 'Visual review recommended: $drainName';
      }

      alertSummary =
          'Visible-signal index is $score/100 (debris: ${current.debrisLevel.name}, '
          'water: ${current.visibleWater.name}, trend: ${trend.name}). '
          '${current.isFallbackAnalysis ? "[Dev fallback — human verification required] " : ""}'
          '$comparison';
    }

    return DrainMemoryEvaluation(
      severityScore: score,
      scoringBreakdown: breakdown,
      conditionTrend: trend,
      comparisonSummary: comparison,
      inspectionRecommended: inspectionRecommended,
      nextDrainStatus: nextStatus,
      shouldCreateAlert: shouldCreateAlert,
      alertSeverity: alertSeverity,
      alertTitle: alertTitle,
      alertSummary: alertSummary,
      alertReasonCode: alertReasonCode,
    );
  }
}
