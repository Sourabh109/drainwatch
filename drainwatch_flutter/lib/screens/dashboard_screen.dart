import 'package:drainwatch_client/drainwatch_client.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../client.dart';
import '../theme/drainwatch_theme.dart';
import '../widgets/common_widgets.dart';
import 'drain_details_screen.dart';
import 'drain_memory_timeline_screen.dart';

/// Home Dashboard summarizing monitored drains, inspection needs, recent
/// condition changes, and nearby reports.
class DashboardScreen extends StatefulWidget {
  const DashboardScreen({
    super.key,
    required this.onOpenCapture,
    required this.onOpenMap,
    required this.onOpenAlerts,
  });

  final VoidCallback onOpenCapture;
  final VoidCallback onOpenMap;
  final VoidCallback onOpenAlerts;

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  DashboardSummary? _summary;
  SystemStatus? _status;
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
      final results = await Future.wait([
        client.drain.getDashboardSummary(),
        client.drain.getSystemStatus(),
      ]);
      if (!mounted) return;
      setState(() {
        _summary = results[0] as DashboardSummary;
        _status = results[1] as SystemStatus;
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
    return Scaffold(
      appBar: AppBar(
        title: const Row(
          children: [
            Icon(
              Icons.water_drop_outlined,
              color: DrainWatchColors.tealBright,
              size: 22,
            ),
            SizedBox(width: 8),
            Text('DRAINWATCH'),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Refresh dashboard',
            onPressed: _load,
            icon: const Icon(Icons.refresh_rounded),
          ),
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _error != null
              ? ErrorStateView(message: _error!, onRetry: _load)
              : RefreshIndicator(
                  onRefresh: _load,
                  child: SingleChildScrollView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    child: ResponsiveContainer(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _HeroCard(
                            onCapture: widget.onOpenCapture,
                            onMap: widget.onOpenMap,
                          ),
                          const SizedBox(height: 14),
                          if (_status != null && !_status!.geminiConfigured)
                            FallbackBanner(
                              message:
                                  'AI status: ${_status!.aiProviderLabel}. '
                                  'Set GEMINI_API_KEY on the Serverpod backend to enable live Gemini Vision analysis.',
                            ),
                          if (_summary!.simulatedDrainCount > 0) ...[
                            const SizedBox(height: 10),
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 9,
                              ),
                              decoration: BoxDecoration(
                                color: DrainWatchColors.simulatedPurple
                                    .withValues(alpha: 0.08),
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(
                                  color: DrainWatchColors.simulatedPurple
                                      .withValues(alpha: 0.25),
                                ),
                              ),
                              child: Row(
                                children: [
                                  const SimulatedBadge(compact: true),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: Text(
                                      '${_summary!.simulatedDrainCount} demonstration drain(s) shown with simulated history (not real-world reports).',
                                      style: const TextStyle(
                                        fontSize: 12,
                                        color: DrainWatchColors.textSecondary,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                          const SizedBox(height: 16),
                          LayoutBuilder(
                            builder: (context, constraints) {
                              final cols = constraints.maxWidth >= 680 ? 4 : 2;
                              return GridView.count(
                                crossAxisCount: cols,
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                crossAxisSpacing: 12,
                                mainAxisSpacing: 12,
                                childAspectRatio: cols == 4 ? 1.8 : 2.1,
                                children: [
                                  MetricCard(
                                    label: 'Monitored Drains',
                                    value: '${_summary!.totalDrains}',
                                    icon: Icons.location_on_outlined,
                                    accent: DrainWatchColors.navy,
                                  ),
                                  MetricCard(
                                    label: 'Needs Inspection',
                                    value:
                                        '${_summary!.drainsNeedingInspection}',
                                    icon: Icons.warning_amber_rounded,
                                    accent: DrainWatchColors.statusInspect,
                                  ),
                                  MetricCard(
                                    label: 'Open Alerts',
                                    value: '${_summary!.openAlerts}',
                                    icon: Icons.notifications_active_outlined,
                                    accent: DrainWatchColors.statusMonitor,
                                  ),
                                  MetricCard(
                                    label: 'Observations',
                                    value: '${_summary!.totalObservations}',
                                    icon: Icons.photo_camera_outlined,
                                    accent: DrainWatchColors.teal,
                                  ),
                                ],
                              );
                            },
                          ),
                          const SizedBox(height: 22),
                          _SectionHeader(
                            title: 'Recently Observed Drains',
                            actionLabel: 'View Map',
                            onAction: widget.onOpenMap,
                          ),
                          const SizedBox(height: 10),
                          if (_summary!.recentDrains.isEmpty)
                            const EmptyStateView(
                              icon: Icons.water_damage_outlined,
                              title: 'No drains monitored yet',
                              message:
                                  'Register your first roadside drain using the Capture button.',
                            )
                          else
                            ..._summary!.recentDrains.map(
                              (drain) => Padding(
                                padding: const EdgeInsets.only(bottom: 10),
                                child: _DrainSummaryCard(
                                  drain: drain,
                                  onTap: () => Navigator.of(context)
                                      .push(
                                        MaterialPageRoute<void>(
                                          builder: (_) => DrainDetailsScreen(
                                            drainPointId: drain.id!,
                                          ),
                                        ),
                                      )
                                      .then((_) => _load()),
                                  onTimelineTap: () => Navigator.of(context)
                                      .push(
                                        MaterialPageRoute<void>(
                                          builder: (_) =>
                                              DrainMemoryTimelineScreen(
                                            drainPointId: drain.id!,
                                            drainName: drain.name,
                                          ),
                                        ),
                                      )
                                      .then((_) => _load()),
                                ),
                              ),
                            ),
                          const SizedBox(height: 16),
                          _SectionHeader(
                            title: 'Recent Condition Changes',
                            actionLabel: 'Alerts',
                            onAction: widget.onOpenAlerts,
                          ),
                          const SizedBox(height: 10),
                          ..._summary!.recentChanges.take(5).map((entry) {
                            final analysis = entry.analysis;
                            final dateLabel = DateFormat('MMM d, h:mm a')
                                .format(entry.observation.capturedAt.toLocal());
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 10),
                              child: Card(
                                child: ListTile(
                                  contentPadding: const EdgeInsets.symmetric(
                                    horizontal: 14,
                                    vertical: 8,
                                  ),
                                  leading: CircleAvatar(
                                    backgroundColor: analysis != null
                                        ? DrainWatchLabels.trendColor(
                                            analysis.conditionTrend,
                                          ).withValues(alpha: 0.14)
                                        : DrainWatchColors.background,
                                    child: Icon(
                                      analysis != null
                                          ? DrainWatchLabels.trendIcon(
                                              analysis.conditionTrend,
                                            )
                                          : Icons.photo_outlined,
                                      color: analysis != null
                                          ? DrainWatchLabels.trendColor(
                                              analysis.conditionTrend,
                                            )
                                          : DrainWatchColors.textMuted,
                                    ),
                                  ),
                                  title: Row(
                                    children: [
                                      Expanded(
                                        child: Text(
                                          analysis != null
                                              ? 'Debris: ${DrainWatchLabels.debris(analysis.debrisLevel)} • Water: ${DrainWatchLabels.water(analysis.visibleWater)}'
                                              : 'Observation logged',
                                          style: const TextStyle(
                                            fontWeight: FontWeight.w600,
                                            fontSize: 13.5,
                                          ),
                                        ),
                                      ),
                                      if (entry.observation.isSimulated)
                                        const SimulatedBadge(compact: true),
                                    ],
                                  ),
                                  subtitle: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      const SizedBox(height: 4),
                                      Text(
                                        analysis?.comparisonSummary ??
                                            entry.observation.userNotes ??
                                            dateLabel,
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(fontSize: 12.5),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        dateLabel,
                                        style: const TextStyle(
                                          fontSize: 11,
                                          color: DrainWatchColors.textMuted,
                                        ),
                                      ),
                                    ],
                                  ),
                                  onTap: () => Navigator.of(context)
                                      .push(
                                        MaterialPageRoute<void>(
                                          builder: (_) =>
                                              DrainMemoryTimelineScreen(
                                            drainPointId:
                                                entry.observation.drainPointId,
                                          ),
                                        ),
                                      )
                                      .then((_) => _load()),
                                ),
                              ),
                            );
                          }),
                          const SizedBox(height: 16),
                          _SectionHeader(
                            title: 'Nearby Reports',
                            actionLabel: 'Open Map',
                            onAction: widget.onOpenMap,
                          ),
                          const SizedBox(height: 10),
                          SizedBox(
                            height: 124,
                            child: ListView.separated(
                              scrollDirection: Axis.horizontal,
                              itemCount: _summary!.nearbyDrains.length,
                              separatorBuilder: (_, _) =>
                                  const SizedBox(width: 12),
                              itemBuilder: (context, index) {
                                final d = _summary!.nearbyDrains[index];
                                return SizedBox(
                                  width: 240,
                                  child: Card(
                                    child: InkWell(
                                      borderRadius: BorderRadius.circular(16),
                                      onTap: () => Navigator.of(context)
                                          .push(
                                            MaterialPageRoute<void>(
                                              builder: (_) =>
                                                  DrainDetailsScreen(
                                                drainPointId: d.id!,
                                              ),
                                            ),
                                          )
                                          .then((_) => _load()),
                                      child: Padding(
                                        padding: const EdgeInsets.all(14),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Row(
                                              children: [
                                                StatusBadge(
                                                  status: d.currentStatus,
                                                ),
                                                const Spacer(),
                                                if (d.isSimulated)
                                                  const SimulatedBadge(
                                                    compact: true,
                                                  ),
                                              ],
                                            ),
                                            const SizedBox(height: 10),
                                            Text(
                                              d.name,
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              style: const TextStyle(
                                                fontWeight: FontWeight.w700,
                                                fontSize: 13.5,
                                              ),
                                            ),
                                            const SizedBox(height: 4),
                                            Text(
                                              '${d.observationCount} observation(s) • ${d.code}',
                                              style: const TextStyle(
                                                fontSize: 12,
                                                color:
                                                    DrainWatchColors.textMuted,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                          const SizedBox(height: 24),
                        ],
                      ),
                    ),
                  ),
                ),
    );
  }
}

class _HeroCard extends StatelessWidget {
  const _HeroCard({required this.onCapture, required this.onMap});

  final VoidCallback onCapture;
  final VoidCallback onMap;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [DrainWatchColors.navy, DrainWatchColors.navyLight],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: DrainWatchColors.tealBright.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(999),
            ),
            child: const Text(
              'DRAIN MEMORY ACTIVE',
              style: TextStyle(
                color: DrainWatchColors.tealBright,
                fontSize: 11,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.8,
              ),
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'Detect the Blockage\nBefore the Flood.',
            style: TextStyle(
              color: Colors.white,
              fontSize: 23,
              height: 1.2,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Track visible drain condition over time with AI-assisted comparisons and community verification.',
            style: TextStyle(color: Color(0xFFCBD5E1), fontSize: 13.5),
          ),
          const SizedBox(height: 18),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              FilledButton.icon(
                onPressed: onCapture,
                icon: const Icon(Icons.camera_alt_outlined, size: 18),
                label: const Text('Capture Drain'),
              ),
              OutlinedButton.icon(
                onPressed: onMap,
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.white,
                  side: const BorderSide(color: Color(0xFF475569)),
                ),
                icon: const Icon(Icons.map_outlined, size: 18),
                label: const Text('Drain Map'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({
    required this.title,
    required this.actionLabel,
    required this.onAction,
  });

  final String title;
  final String actionLabel;
  final VoidCallback onAction;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(title, style: Theme.of(context).textTheme.titleLarge),
        ),
        TextButton(onPressed: onAction, child: Text(actionLabel)),
      ],
    );
  }
}

class _DrainSummaryCard extends StatelessWidget {
  const _DrainSummaryCard({
    required this.drain,
    required this.onTap,
    required this.onTimelineTap,
  });

  final DrainPoint drain;
  final VoidCallback onTap;
  final VoidCallback onTimelineTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  StatusBadge(status: drain.currentStatus),
                  const SizedBox(width: 8),
                  TrendChip(trend: drain.latestConditionTrend),
                  const Spacer(),
                  if (drain.isSimulated) const SimulatedBadge(compact: true),
                ],
              ),
              const SizedBox(height: 10),
              Text(
                drain.name,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: DrainWatchColors.textPrimary,
                ),
              ),
              if (drain.roadName != null || drain.locality != null) ...[
                const SizedBox(height: 3),
                Text(
                  [drain.roadName, drain.locality]
                      .whereType<String>()
                      .join(' • '),
                  style: const TextStyle(
                    fontSize: 12.5,
                    color: DrainWatchColors.textMuted,
                  ),
                ),
              ],
              const SizedBox(height: 10),
              Row(
                children: [
                  const Icon(
                    Icons.history_rounded,
                    size: 16,
                    color: DrainWatchColors.teal,
                  ),
                  const SizedBox(width: 5),
                  Text(
                    '${drain.observationCount} observations',
                    style: const TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const Spacer(),
                  TextButton.icon(
                    onPressed: onTimelineTap,
                    style: TextButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                    ),
                    icon: const Icon(Icons.timeline_rounded, size: 16),
                    label: const Text('Drain Memory'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
