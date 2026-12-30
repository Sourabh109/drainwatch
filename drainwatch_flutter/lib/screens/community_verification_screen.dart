import 'package:drainwatch_client/drainwatch_client.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';

import '../client.dart';
import '../theme/drainwatch_theme.dart';
import '../widgets/common_widgets.dart';
import 'auth_screen.dart';
import 'drain_memory_timeline_screen.dart';

/// Community Verification & Authorized Resolution screen for an inspection Alert.
class CommunityVerificationScreen extends StatefulWidget {
  const CommunityVerificationScreen({super.key, required this.alertId});

  final int alertId;

  @override
  State<CommunityVerificationScreen> createState() =>
      _CommunityVerificationScreenState();
}

class _CommunityVerificationScreenState
    extends State<CommunityVerificationScreen> {
  final _notesController = TextEditingController();
  AlertDetailItem? _item;
  VerificationOutcome _outcome = VerificationOutcome.confirmedNeedsCleaning;
  bool _loading = true;
  bool _submitting = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final detail = await client.alert.getAlertDetail(widget.alertId);
      if (!mounted) return;
      setState(() {
        _item = detail;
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

  Future<bool> _ensureSignedIn() async {
    if (client.auth.isAuthenticated) return true;
    final ok = await Navigator.of(context).push<bool>(
      MaterialPageRoute<bool>(
        builder: (_) => const AuthScreen(popOnSuccess: true),
      ),
    );
    return ok == true || client.auth.isAuthenticated;
  }

  Future<void> _submitVerification() async {
    if (!await _ensureSignedIn()) return;
    setState(() => _submitting = true);
    try {
      await client.alert.verifyAlert(
        alertId: widget.alertId,
        outcome: _outcome,
        notes: _notesController.text.trim(),
      );
      _notesController.clear();
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Verification submitted.')),
      );
      await _load();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Failed to submit verification: $e'),
          backgroundColor: DrainWatchColors.statusInspect,
        ),
      );
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  Future<void> _resolveAlert(AlertStatus status) async {
    if (!await _ensureSignedIn()) return;
    setState(() => _submitting = true);
    try {
      await client.alert.resolveAlert(
        alertId: widget.alertId,
        newStatus: status,
        notes: _notesController.text.trim(),
      );
      _notesController.clear();
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Alert updated to ${DrainWatchLabels.alertStatus(status)}.',
          ),
        ),
      );
      await _load();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('$e'),
          backgroundColor: DrainWatchColors.statusInspect,
        ),
      );
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final item = _item;

    return Scaffold(
      appBar: AppBar(title: const Text('Community Verification')),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _error != null
              ? ErrorStateView(message: _error!, onRetry: _load)
              : SingleChildScrollView(
                  child: ResponsiveContainer(
                    maxWidth: 760,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Card(
                          child: Padding(
                            padding: const EdgeInsets.all(16),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Wrap(
                                  spacing: 8,
                                  runSpacing: 8,
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 10,
                                        vertical: 4,
                                      ),
                                      decoration: BoxDecoration(
                                        color: DrainWatchLabels
                                            .alertSeverityColor(
                                          item!.alert.severity,
                                        ).withValues(alpha: 0.12),
                                        borderRadius:
                                            BorderRadius.circular(999),
                                      ),
                                      child: Text(
                                        '${DrainWatchLabels.alertSeverity(item.alert.severity)} • ${DrainWatchLabels.alertStatus(item.alert.status)}',
                                        style: TextStyle(
                                          fontWeight: FontWeight.w700,
                                          fontSize: 12,
                                          color: DrainWatchLabels
                                              .alertSeverityColor(
                                            item.alert.severity,
                                          ),
                                        ),
                                      ),
                                    ),
                                    if (item.alert.isSimulated)
                                      const SimulatedBadge(),
                                  ],
                                ),
                                const SizedBox(height: 10),
                                Text(
                                  item.alert.title,
                                  style: Theme.of(context).textTheme.titleLarge,
                                ),
                                const SizedBox(height: 6),
                                Text(item.alert.summary),
                                const SizedBox(height: 12),
                                OutlinedButton.icon(
                                  onPressed: () => Navigator.of(context).push(
                                    MaterialPageRoute<void>(
                                      builder: (_) => DrainMemoryTimelineScreen(
                                        drainPointId: item.drainPoint.id!,
                                        drainName: item.drainPoint.name,
                                      ),
                                    ),
                                  ),
                                  icon: const Icon(Icons.timeline_rounded),
                                  label: const Text('Inspect Drain Memory'),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 14),
                        Card(
                          child: Padding(
                            padding: const EdgeInsets.all(16),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                const Text(
                                  'Submit Human Verification',
                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                const Text(
                                  'Distinguishes verified field conditions from AI visual estimates.',
                                  style: TextStyle(
                                    fontSize: 12.5,
                                    color: DrainWatchColors.textMuted,
                                  ),
                                ),
                                const SizedBox(height: 12),
                                DropdownButtonFormField<VerificationOutcome>(
                                  initialValue: _outcome,
                                  decoration: const InputDecoration(
                                    labelText: 'Observed ground outcome',
                                  ),
                                  items: VerificationOutcome.values
                                      .map(
                                        (o) => DropdownMenuItem(
                                          value: o,
                                          child: Text(
                                            DrainWatchLabels.outcome(o),
                                          ),
                                        ),
                                      )
                                      .toList(),
                                  onChanged: (v) {
                                    if (v != null) {
                                      setState(() => _outcome = v);
                                    }
                                  },
                                ),
                                const SizedBox(height: 12),
                                TextField(
                                  controller: _notesController,
                                  maxLines: 3,
                                  decoration: const InputDecoration(
                                    labelText: 'Field inspection notes',
                                    hintText:
                                        'Describe what you actually observed at the drain.',
                                  ),
                                ),
                                const SizedBox(height: 14),
                                FilledButton.icon(
                                  onPressed:
                                      _submitting ? null : _submitVerification,
                                  icon: const Icon(Icons.verified_outlined),
                                  label: const Text('Submit Verification Check'),
                                ),
                                const SizedBox(height: 10),
                                Wrap(
                                  spacing: 8,
                                  runSpacing: 8,
                                  children: [
                                    OutlinedButton(
                                      onPressed: _submitting
                                          ? null
                                          : () => _resolveAlert(
                                                AlertStatus.resolved,
                                              ),
                                      child: const Text('Mark Resolved*'),
                                    ),
                                    OutlinedButton(
                                      onPressed: _submitting
                                          ? null
                                          : () => _resolveAlert(
                                                AlertStatus.dismissed,
                                              ),
                                      child: const Text('Dismiss Alert*'),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 4),
                                const Text(
                                  '*Resolution/dismissal requires an authorized verifier, admin, or the drain creator.',
                                  style: TextStyle(
                                    fontSize: 11,
                                    color: DrainWatchColors.textMuted,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'Verification Audit Trail (${item.verifications.length})',
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        const SizedBox(height: 8),
                        if (item.verifications.isEmpty)
                          const Card(
                            child: Padding(
                              padding: EdgeInsets.all(16),
                              child: Text(
                                'No human verifications recorded yet.',
                              ),
                            ),
                          )
                        else
                          ...item.verifications.map(
                            (v) => Padding(
                              padding: const EdgeInsets.only(bottom: 8),
                              child: Card(
                                child: ListTile(
                                  leading: CircleAvatar(
                                    backgroundColor: DrainWatchColors
                                        .statusClear
                                        .withValues(alpha: 0.14),
                                    child: const Icon(
                                      Icons.person_outline_rounded,
                                      color: DrainWatchColors.statusClear,
                                    ),
                                  ),
                                  title: Row(
                                    children: [
                                      Expanded(
                                        child: Text(
                                          DrainWatchLabels.outcome(v.outcome),
                                          style: const TextStyle(
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                      ),
                                      if (v.isSimulated)
                                        const SimulatedBadge(compact: true),
                                    ],
                                  ),
                                  subtitle: Text(
                                    '${v.verifierName} • ${DateFormat('MMM d, y • h:mm a').format(v.verifiedAt.toLocal())}'
                                    '${v.notes != null ? "\n${v.notes}" : ""}',
                                  ),
                                ),
                              ),
                            ),
                          ),
                        const SizedBox(height: 24),
                      ],
                    ),
                  ),
                ),
    );
  }
}
