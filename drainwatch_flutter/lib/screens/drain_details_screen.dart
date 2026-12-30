import 'package:drainwatch_client/drainwatch_client.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';

import '../client.dart';
import '../theme/drainwatch_theme.dart';
import '../widgets/common_widgets.dart';
import 'capture_drain_screen.dart';
import 'community_verification_screen.dart';
import 'drain_memory_timeline_screen.dart';

/// Complete Drain Details view combining status, GPS coordinates, quick
/// actions, Drain Memory summary, linked alerts, and verifications.
class DrainDetailsScreen extends StatefulWidget {
  const DrainDetailsScreen({super.key, required this.drainPointId});

  final int drainPointId;

  @override
  State<DrainDetailsScreen> createState() => _DrainDetailsScreenState();
}

class _DrainDetailsScreenState extends State<DrainDetailsScreen> {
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

  Future<void> _openDirections(DrainPoint drain) async {
    final url = Uri.parse(
      'https://www.openstreetmap.org/directions?to=${drain.latitude},${drain.longitude}',
    );
    await launchUrl(url, mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    final drain = _bundle?.drainPoint;

    return Scaffold(
      appBar: AppBar(
        title: Text(drain?.code ?? 'Drain Details'),
        actions: [
          IconButton(onPressed: _load, icon: const Icon(Icons.refresh_rounded)),
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _error != null
              ? ErrorStateView(message: _error!, onRetry: _load)
              : SingleChildScrollView(
                  child: ResponsiveContainer(
                    maxWidth: 800,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Card(
                          child: Padding(
                            padding: const EdgeInsets.all(18),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Wrap(
                                  spacing: 8,
                                  runSpacing: 8,
                                  children: [
                                    StatusBadge(status: drain!.currentStatus),
                                    TrendChip(
                                      trend: drain.latestConditionTrend,
                                    ),
                                    if (drain.isSimulated)
                                      const SimulatedBadge(),
                                  ],
                                ),
                                const SizedBox(height: 12),
                                Text(
                                  drain.name,
                                  style: Theme.of(context)
                                      .textTheme
                                      .headlineMedium,
                                ),
                                if (drain.description != null) ...[
                                  const SizedBox(height: 6),
                                  Text(drain.description!),
                                ],
                                const SizedBox(height: 12),
                                Row(
                                  children: [
                                    const Icon(
                                      Icons.location_on_outlined,
                                      size: 16,
                                      color: DrainWatchColors.teal,
                                    ),
                                    const SizedBox(width: 5),
                                    Expanded(
                                      child: Text(
                                        '${drain.latitude.toStringAsFixed(6)}, ${drain.longitude.toStringAsFixed(6)}'
                                        '${drain.roadName != null ? " • ${drain.roadName}" : ""}',
                                        style: const TextStyle(
                                          fontSize: 12.5,
                                          color: DrainWatchColors.textMuted,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 16),
                                Wrap(
                                  spacing: 10,
                                  runSpacing: 10,
                                  children: [
                                    FilledButton.icon(
                                      onPressed: () {
                                        Navigator.of(context)
                                            .push(
                                              MaterialPageRoute<void>(
                                                builder: (_) =>
                                                    CaptureDrainScreen(
                                                  preselectedDrain: drain,
                                                ),
                                              ),
                                            )
                                            .then((_) => _load());
                                      },
                                      icon: const Icon(
                                        Icons.add_a_photo_outlined,
                                        size: 18,
                                      ),
                                      label: const Text('New Observation'),
                                    ),
                                    ElevatedButton.icon(
                                      onPressed: () {
                                        Navigator.of(context)
                                            .push(
                                              MaterialPageRoute<void>(
                                                builder: (_) =>
                                                    DrainMemoryTimelineScreen(
                                                  drainPointId: drain.id!,
                                                  drainName: drain.name,
                                                ),
                                              ),
                                            )
                                            .then((_) => _load());
                                      },
                                      icon: const Icon(
                                        Icons.timeline_rounded,
                                        size: 18,
                                      ),
                                      label: const Text('Drain Memory'),
                                    ),
                                    OutlinedButton.icon(
                                      onPressed: () => _openDirections(drain),
                                      icon: const Icon(
                                        Icons.directions_outlined,
                                        size: 18,
                                      ),
                                      label: const Text('Directions'),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 18),
                        Text(
                          'Inspection Alerts (${_bundle!.alerts.length})',
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        const SizedBox(height: 8),
                        if (_bundle!.alerts.isEmpty)
                          const Card(
                            child: Padding(
                              padding: EdgeInsets.all(16),
                              child: Text(
                                'No inspection alerts recorded for this drain.',
                              ),
                            ),
                          )
                        else
                          ..._bundle!.alerts.map((alert) {
                            final color =
                                DrainWatchLabels.alertSeverityColor(
                              alert.severity,
                            );
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 10),
                              child: Card(
                                child: ListTile(
                                  leading: CircleAvatar(
                                    backgroundColor:
                                        color.withValues(alpha: 0.14),
                                    child: Icon(
                                      Icons.notifications_active_outlined,
                                      color: color,
                                    ),
                                  ),
                                  title: Text(
                                    alert.title,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w700,
                                      fontSize: 13.5,
                                    ),
                                  ),
                                  subtitle: Text(
                                    '${DrainWatchLabels.alertStatus(alert.status)} • ${alert.summary}',
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  trailing:
                                      const Icon(Icons.chevron_right_rounded),
                                  onTap: () => Navigator.of(context)
                                      .push(
                                        MaterialPageRoute<void>(
                                          builder: (_) =>
                                              CommunityVerificationScreen(
                                            alertId: alert.id!,
                                          ),
                                        ),
                                      )
                                      .then((_) => _load()),
                                ),
                              ),
                            );
                          }),
                        const SizedBox(height: 18),
                        Text(
                          'Recent Drain Memory (${_bundle!.timeline.length})',
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        const SizedBox(height: 8),
                        ..._bundle!.timeline.take(3).map((entry) {
                          final a = entry.analysis;
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            child: Card(
                              child: Padding(
                                padding: const EdgeInsets.all(12),
                                child: Row(
                                  children: [
                                    SizedBox(
                                      width: 90,
                                      child: ObservationPhotoView(
                                        storagePath:
                                            entry.observation.photoStoragePath,
                                        height: 76,
                                        borderRadius: 10,
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            children: [
                                              if (a != null)
                                                TrendChip(
                                                  trend: a.conditionTrend,
                                                ),
                                              const Spacer(),
                                              Text(
                                                DateFormat('MMM d').format(
                                                  entry.observation.capturedAt
                                                      .toLocal(),
                                                ),
                                                style: const TextStyle(
                                                  fontSize: 11.5,
                                                  color: DrainWatchColors
                                                      .textMuted,
                                                ),
                                              ),
                                            ],
                                          ),
                                          const SizedBox(height: 6),
                                          Text(
                                            a?.comparisonSummary ??
                                                entry.observation.userNotes ??
                                                'Observation recorded',
                                            maxLines: 2,
                                            overflow: TextOverflow.ellipsis,
                                            style:
                                                const TextStyle(fontSize: 12.5),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        }),
                        if (_bundle!.verifications.isNotEmpty) ...[
                          const SizedBox(height: 18),
                          Text(
                            'Verification History (${_bundle!.verifications.length})',
                            style: Theme.of(context).textTheme.titleLarge,
                          ),
                          const SizedBox(height: 8),
                          ..._bundle!.verifications.map(
                            (v) => Padding(
                              padding: const EdgeInsets.only(bottom: 8),
                              child: Card(
                                child: ListTile(
                                  leading: const Icon(
                                    Icons.verified_outlined,
                                    color: DrainWatchColors.statusClear,
                                  ),
                                  title: Text(
                                    DrainWatchLabels.outcome(v.outcome),
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  subtitle: Text(
                                    '${v.verifierName} • ${DateFormat('MMM d, y').format(v.verifiedAt.toLocal())}'
                                    '${v.notes != null ? "\n${v.notes}" : ""}',
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                        const SizedBox(height: 24),
                      ],
                    ),
                  ),
                ),
    );
  }
}
