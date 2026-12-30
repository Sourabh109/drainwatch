import 'package:drainwatch_client/drainwatch_client.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../client.dart';
import '../theme/drainwatch_theme.dart';
import '../widgets/common_widgets.dart';
import 'capture_drain_screen.dart';

/// Visual chronological **Drain Memory Timeline** showing how a single drain's
/// visible condition has changed across photographs over time.
class DrainMemoryTimelineScreen extends StatefulWidget {
  const DrainMemoryTimelineScreen({
    super.key,
    required this.drainPointId,
    this.drainName,
  });

  final int drainPointId;
  final String? drainName;

  @override
  State<DrainMemoryTimelineScreen> createState() =>
      _DrainMemoryTimelineScreenState();
}

class _DrainMemoryTimelineScreenState extends State<DrainMemoryTimelineScreen> {
  DrainDetailBundle? _bundle;
  String? _error;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final bundle = await client.drain.getDrainDetail(widget.drainPointId);
      if (!mounted) return;
      setState(() {
        _bundle = bundle;
        _loading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = e.toString();
        _loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final title = _bundle?.drainPoint.name ?? widget.drainName ?? 'Drain Memory';
    final timeline = _bundle?.timeline ?? const <DrainTimelineEntry>[];
    final chronological = timeline.reversed.toList(); // oldest -> newest chart

    return Scaffold(
      appBar: AppBar(
        title: Text(title, overflow: TextOverflow.ellipsis),
        actions: [
          IconButton(onPressed: _load, icon: const Icon(Icons.refresh_rounded)),
        ],
      ),
      floatingActionButton: _bundle == null
          ? null
          : FloatingActionButton.extended(
              onPressed: () {
                Navigator.of(context)
                    .push(
                      MaterialPageRoute<void>(
                        builder: (_) => CaptureDrainScreen(
                          preselectedDrain: _bundle!.drainPoint,
                        ),
                      ),
                    )
                    .then((_) => _load());
              },
              backgroundColor: DrainWatchColors.teal,
              foregroundColor: Colors.white,
              icon: const Icon(Icons.add_a_photo_outlined),
              label: const Text('Add Observation'),
            ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _error != null
              ? ErrorStateView(message: _error!, onRetry: _load)
              : timeline.isEmpty
                  ? EmptyStateView(
                      icon: Icons.timeline_rounded,
                      title: 'No observations yet',
                      message:
                          'Add the first photograph to establish a baseline in Drain Memory.',
                      actionLabel: 'Capture Baseline',
                      onAction: () => Navigator.of(context)
                          .push(
                            MaterialPageRoute<void>(
                              builder: (_) => CaptureDrainScreen(
                                preselectedDrain: _bundle!.drainPoint,
                              ),
                            ),
                          )
                          .then((_) => _load()),
                    )
                  : SingleChildScrollView(
                      child: ResponsiveContainer(
                        maxWidth: 780,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if (_bundle!.drainPoint.isSimulated) ...[
                              Container(
                                width: double.infinity,
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: DrainWatchColors.simulatedPurple
                                      .withValues(alpha: 0.08),
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(
                                    color: DrainWatchColors.simulatedPurple
                                        .withValues(alpha: 0.3),
                                  ),
                                ),
                                child: const Row(
                                  children: [
                                    SimulatedBadge(),
                                    SizedBox(width: 10),
                                    Expanded(
                                      child: Text(
                                        'Historical progression below is simulated demonstration data — not real-world reports.',
                                        style: TextStyle(fontSize: 12.5),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 12),
                            ],
                            _TrendProgressionCard(entries: chronological),
                            const SizedBox(height: 18),
                            Text(
                              'Observation Timeline (${timeline.length})',
                              style: Theme.of(context).textTheme.titleLarge,
                            ),
                            const SizedBox(height: 4),
                            const Text(
                              'Showing newest to oldest. Every comparison reflects visible surface signals only.',
                              style: TextStyle(
                                fontSize: 12.5,
                                color: DrainWatchColors.textMuted,
                              ),
                            ),
                            const SizedBox(height: 14),
                            ...List.generate(timeline.length, (index) {
                              final entry = timeline[index];
                              final dayNumber = timeline.length - index;
                              final isLast = index == timeline.length - 1;
                              return _TimelineCardRow(
                                entry: entry,
                                dayLabel: 'Obs #$dayNumber',
                                isLast: isLast,
                              );
                            }),
                            const SizedBox(height: 76),
                          ],
                        ),
                      ),
                    ),
    );
  }
}

class _TrendProgressionCard extends StatelessWidget {
  const _TrendProgressionCard({required this.entries});

  final List<DrainTimelineEntry> entries;

  @override
  Widget build(BuildContext context) {
    final scored = entries.where((e) => e.analysis?.severityScore != null).toList();
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                Icon(Icons.show_chart_rounded, color: DrainWatchColors.teal),
                SizedBox(width: 8),
                Text(
                  'Visible-Signal Progression',
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
                ),
              ],
            ),
            const SizedBox(height: 6),
            const Text(
              'Documented surface-cue heuristic (0–100). Not a flood prediction score.',
              style: TextStyle(fontSize: 12, color: DrainWatchColors.textMuted),
            ),
            const SizedBox(height: 16),
            if (scored.isEmpty)
              const Text(
                'No comparable observations with valid scores yet.',
                style: TextStyle(color: DrainWatchColors.textMuted),
              )
            else
              SizedBox(
                height: 110,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: List.generate(scored.length, (i) {
                    final score = scored[i].analysis!.severityScore!;
                    final color = score >= 65
                        ? DrainWatchColors.statusInspect
                        : score >= 30
                            ? DrainWatchColors.statusMonitor
                            : DrainWatchColors.statusClear;
                    final label = DateFormat('MMM d')
                        .format(scored[i].observation.capturedAt.toLocal());
                    return Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 6),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Text(
                              '$score',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                                color: color,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Container(
                              height: (score / 100 * 64).clamp(6.0, 64.0),
                              decoration: BoxDecoration(
                                color: color,
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              '#${i + 1} $label',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 10.5,
                                color: DrainWatchColors.textMuted,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _TimelineCardRow extends StatelessWidget {
  const _TimelineCardRow({
    required this.entry,
    required this.dayLabel,
    required this.isLast,
  });

  final DrainTimelineEntry entry;
  final String dayLabel;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    final obs = entry.observation;
    final analysis = entry.analysis;
    final trend = analysis?.conditionTrend ?? ConditionTrend.baseline;
    final color = DrainWatchLabels.trendColor(trend);
    final timestamp =
        DateFormat('EEE, MMM d, y • h:mm a').format(obs.capturedAt.toLocal());

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: 30,
            child: Column(
              children: [
                Container(
                  width: 18,
                  height: 18,
                  margin: const EdgeInsets.only(top: 16),
                  decoration: BoxDecoration(
                    color: color,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 3),
                    boxShadow: [
                      BoxShadow(
                        color: color.withValues(alpha: 0.35),
                        blurRadius: 6,
                      ),
                    ],
                  ),
                ),
                if (!isLast)
                  Expanded(
                    child: Container(width: 2.5, color: DrainWatchColors.border),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            dayLabel,
                            style: const TextStyle(
                              fontWeight: FontWeight.w800,
                              color: DrainWatchColors.navy,
                            ),
                          ),
                          const SizedBox(width: 8),
                          TrendChip(trend: trend),
                          const Spacer(),
                          if (obs.isSimulated)
                            const SimulatedBadge(compact: true),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        timestamp,
                        style: const TextStyle(
                          fontSize: 11.5,
                          color: DrainWatchColors.textMuted,
                        ),
                      ),
                      const SizedBox(height: 10),
                      ObservationPhotoView(
                        storagePath: obs.photoStoragePath,
                        height: 155,
                      ),
                      const SizedBox(height: 10),
                      if (analysis != null) ...[
                        if (analysis.isFallbackAnalysis)
                          const Padding(
                            padding: EdgeInsets.only(bottom: 8),
                            child: FallbackBanner(
                              message:
                                  'Development fallback analysis (not live Gemini AI).',
                            ),
                          ),
                        Wrap(
                          spacing: 8,
                          runSpacing: 6,
                          children: [
                            _MetaPill(
                              'Debris: ${DrainWatchLabels.debris(analysis.debrisLevel)}',
                            ),
                            _MetaPill(
                              'Water: ${DrainWatchLabels.water(analysis.visibleWater)}',
                            ),
                            _MetaPill(
                              'Quality: ${DrainWatchLabels.quality(analysis.imageQuality)}',
                            ),
                            _MetaPill(
                              'Conf: ${(analysis.confidence * 100).round()}%',
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        SeverityScoreBar(
                          score: analysis.severityScore,
                          breakdown: analysis.scoringBreakdown,
                        ),
                        if (analysis.comparisonSummary != null) ...[
                          const SizedBox(height: 10),
                          Text(
                            analysis.comparisonSummary!,
                            style: const TextStyle(fontSize: 13),
                          ),
                        ],
                        if (analysis.blockageIndicators.isNotEmpty) ...[
                          const SizedBox(height: 8),
                          ...analysis.blockageIndicators.map(
                            (b) => Text(
                              '• $b',
                              style: const TextStyle(
                                fontSize: 12.5,
                                color: DrainWatchColors.textSecondary,
                              ),
                            ),
                          ),
                        ],
                      ],
                      if (obs.userNotes != null && obs.userNotes!.isNotEmpty) ...[
                        const Divider(height: 18),
                        Text(
                          'Note: ${obs.userNotes}',
                          style: const TextStyle(
                            fontSize: 12.5,
                            fontStyle: FontStyle.italic,
                            color: DrainWatchColors.textMuted,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MetaPill extends StatelessWidget {
  const _MetaPill(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
      decoration: BoxDecoration(
        color: DrainWatchColors.background,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: DrainWatchColors.border),
      ),
      child: Text(
        text,
        style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.w600),
      ),
    );
  }
}
