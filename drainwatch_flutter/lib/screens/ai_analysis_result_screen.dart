import 'dart:typed_data';

import 'package:drainwatch_client/drainwatch_client.dart';
import 'package:flutter/material.dart';

import '../theme/drainwatch_theme.dart';
import '../widgets/common_widgets.dart';
import 'drain_details_screen.dart';
import 'drain_memory_timeline_screen.dart';

/// Displays structured AI visual condition findings, historical comparison,
/// uncertainty notes, and transparent heuristic scoring.
class AIAnalysisResultScreen extends StatelessWidget {
  const AIAnalysisResultScreen({
    super.key,
    required this.result,
    this.localPhotoBytes,
  });

  final ObservationSubmissionResult result;
  final Uint8List? localPhotoBytes;

  @override
  Widget build(BuildContext context) {
    final analysis = result.analysis;
    final drain = result.updatedDrainPoint;
    final alert = result.generatedAlert;

    return Scaffold(
      appBar: AppBar(title: const Text('Analysis Result')),
      body: SingleChildScrollView(
        child: ResponsiveContainer(
          maxWidth: 740,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (analysis.isFallbackAnalysis) ...[
                FallbackBanner(
                  message:
                      'DEVELOPMENT FALLBACK (${analysis.provider}): Live Gemini Vision API was not active for this upload. Signals below come from metadata and optional notes — NOT real computer-vision detection.',
                ),
                const SizedBox(height: 12),
              ],
              if (localPhotoBytes != null)
                ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.memory(
                    localPhotoBytes!,
                    height: 210,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                )
              else
                ObservationPhotoView(
                  storagePath: result.observation.photoStoragePath,
                  height: 210,
                ),
              const SizedBox(height: 14),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          StatusBadge(status: drain.currentStatus),
                          TrendChip(trend: analysis.conditionTrend),
                          if (analysis.isSimulated) const SimulatedBadge(),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Text(
                        drain.name,
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Provider: ${analysis.provider} (${analysis.modelVersion}) • Confidence: ${(analysis.confidence * 100).round()}%',
                        style: const TextStyle(
                          fontSize: 12.5,
                          color: DrainWatchColors.textMuted,
                        ),
                      ),
                      const SizedBox(height: 14),
                      SeverityScoreBar(
                        score: analysis.severityScore,
                        breakdown: analysis.scoringBreakdown,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
              if (alert != null) ...[
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: DrainWatchColors.statusInspect.withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color:
                          DrainWatchColors.statusInspect.withValues(alpha: 0.35),
                    ),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(
                        Icons.notification_important_outlined,
                        color: DrainWatchColors.statusInspect,
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Inspection Alert Created',
                              style: TextStyle(
                                fontWeight: FontWeight.w700,
                                color: DrainWatchColors.statusInspect,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              alert.summary,
                              style: const TextStyle(fontSize: 12.5),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
              ],
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Structured Visual Signals',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 10,
                        runSpacing: 10,
                        children: [
                          _SignalTile(
                            label: 'Debris Level',
                            value: DrainWatchLabels.debris(analysis.debrisLevel),
                          ),
                          _SignalTile(
                            label: 'Visible Water',
                            value: DrainWatchLabels.water(analysis.visibleWater),
                          ),
                          _SignalTile(
                            label: 'Image Quality',
                            value: DrainWatchLabels.quality(analysis.imageQuality),
                          ),
                          _SignalTile(
                            label: 'Suitable',
                            value: analysis.suitableForAnalysis ? 'Yes' : 'No',
                          ),
                          _SignalTile(
                            label: 'Inspection',
                            value: analysis.inspectionRecommended
                                ? 'Recommended'
                                : 'Routine',
                          ),
                        ],
                      ),
                      if (analysis.blockageIndicators.isNotEmpty) ...[
                        const SizedBox(height: 14),
                        const Text(
                          'Possible Blockage Indicators',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: analysis.blockageIndicators
                              .map(
                                (item) => Chip(
                                  label: Text(
                                    item,
                                    style: const TextStyle(fontSize: 12),
                                  ),
                                  visualDensity: VisualDensity.compact,
                                ),
                              )
                              .toList(),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
              if (analysis.comparisonSummary != null)
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Row(
                          children: [
                            Icon(
                              Icons.timeline_rounded,
                              color: DrainWatchColors.teal,
                              size: 20,
                            ),
                            SizedBox(width: 8),
                            Text(
                              'Drain Memory Comparison',
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(analysis.comparisonSummary!),
                      ],
                    ),
                  ),
                ),
              const SizedBox(height: 12),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Observations & Uncertainty',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 8),
                      ...analysis.observations.map(
                        (obs) => Padding(
                          padding: const EdgeInsets.only(bottom: 6),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text('•  '),
                              Expanded(child: Text(obs)),
                            ],
                          ),
                        ),
                      ),
                      const Divider(height: 20),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Icon(
                            Icons.shield_outlined,
                            size: 18,
                            color: DrainWatchColors.textMuted,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              analysis.uncertaintyNotes ??
                                  'AI assessment reflects visible surface signals only. It does not predict flooding or infer underground drain conditions.',
                              style: const TextStyle(
                                fontSize: 12.5,
                                color: DrainWatchColors.textMuted,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 18),
              FilledButton.icon(
                onPressed: () {
                  Navigator.of(context).pushReplacement(
                    MaterialPageRoute<void>(
                      builder: (_) => DrainMemoryTimelineScreen(
                        drainPointId: drain.id!,
                        drainName: drain.name,
                      ),
                    ),
                  );
                },
                icon: const Icon(Icons.timeline_rounded),
                label: const Text('View Drain Memory Timeline'),
              ),
              const SizedBox(height: 10),
              OutlinedButton.icon(
                onPressed: () {
                  Navigator.of(context).pushReplacement(
                    MaterialPageRoute<void>(
                      builder: (_) => DrainDetailsScreen(drainPointId: drain.id!),
                    ),
                  );
                },
                icon: const Icon(Icons.info_outline_rounded),
                label: const Text('Open Drain Details'),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}

class _SignalTile extends StatelessWidget {
  const _SignalTile({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(minWidth: 120),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: DrainWatchColors.background,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: DrainWatchColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 11,
              color: DrainWatchColors.textMuted,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            value,
            style: const TextStyle(
              fontSize: 13.5,
              fontWeight: FontWeight.w700,
              color: DrainWatchColors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}
