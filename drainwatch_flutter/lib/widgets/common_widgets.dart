import 'dart:typed_data';

import 'package:drainwatch_client/drainwatch_client.dart';
import 'package:flutter/material.dart';

import '../client.dart';
import '../theme/drainwatch_theme.dart';

/// Compact pill showing drain status (Clear / Monitor / Needs Inspection).
class StatusBadge extends StatelessWidget {
  const StatusBadge({super.key, required this.status});

  final DrainStatus status;

  @override
  Widget build(BuildContext context) {
    final color = DrainWatchLabels.drainStatusColor(status);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: color.withValues(alpha: 0.35)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 7,
            height: 7,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          const SizedBox(width: 6),
          Text(
            DrainWatchLabels.drainStatus(status),
            style: TextStyle(
              color: color,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

/// Chip representing historical Drain Memory trend.
class TrendChip extends StatelessWidget {
  const TrendChip({super.key, required this.trend});

  final ConditionTrend trend;

  @override
  Widget build(BuildContext context) {
    final color = DrainWatchLabels.trendColor(trend);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(DrainWatchLabels.trendIcon(trend), size: 14, color: color),
          const SizedBox(width: 4),
          Text(
            DrainWatchLabels.trend(trend),
            style: TextStyle(
              color: color,
              fontSize: 11.5,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

/// Clearly labels simulated demo data so it is never confused with real reports.
class SimulatedBadge extends StatelessWidget {
  const SimulatedBadge({super.key, this.compact = false});

  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: compact ? 6 : 8,
        vertical: compact ? 2 : 3,
      ),
      decoration: BoxDecoration(
        color: DrainWatchColors.simulatedPurple.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(
          color: DrainWatchColors.simulatedPurple.withValues(alpha: 0.35),
        ),
      ),
      child: Text(
        compact ? 'SIMULATED' : 'SIMULATED DEMO',
        style: const TextStyle(
          color: DrainWatchColors.simulatedPurple,
          fontSize: 10,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.4,
        ),
      ),
    );
  }
}

/// Clearly labels development fallback analysis when live Gemini isn't active.
class FallbackBanner extends StatelessWidget {
  const FallbackBanner({super.key, required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFBEB),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFF59E0B).withValues(alpha: 0.5)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(
            Icons.info_outline_rounded,
            color: Color(0xFFB45309),
            size: 18,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              message,
              style: const TextStyle(
                color: Color(0xFF92400E),
                fontSize: 12.5,
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Displays either a real uploaded drain photograph from Serverpod Cloud
/// Storage or a clearly labelled visual illustration for `simulated://` entries.
class ObservationPhotoView extends StatelessWidget {
  const ObservationPhotoView({
    super.key,
    required this.storagePath,
    this.height = 170,
    this.borderRadius = 12,
  });

  final String storagePath;
  final double height;
  final double borderRadius;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: SizedBox(
        height: height,
        width: double.infinity,
        child: storagePath.startsWith('simulated://')
            ? _SimulatedDrainArtwork(kind: storagePath)
            : _RemoteDrainPhoto(storagePath: storagePath),
      ),
    );
  }
}

class _RemoteDrainPhoto extends StatefulWidget {
  const _RemoteDrainPhoto({required this.storagePath});

  final String storagePath;

  @override
  State<_RemoteDrainPhoto> createState() => _RemoteDrainPhotoState();
}

class _RemoteDrainPhotoState extends State<_RemoteDrainPhoto> {
  late Future<Uint8List?> _bytesFuture;

  @override
  void initState() {
    super.initState();
    _bytesFuture = _load();
  }

  Future<Uint8List?> _load() async {
    try {
      final data =
          await client.observation.getObservationPhotoBytes(widget.storagePath);
      if (data == null) return null;
      return data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes);
    } catch (_) {
      return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Uint8List?>(
      future: _bytesFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Container(
            color: DrainWatchColors.background,
            child: const Center(
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
          );
        }
        final bytes = snapshot.data;
        if (bytes == null || bytes.isEmpty) {
          return Container(
            color: const Color(0xFFE2E8F0),
            child: const Center(
              child: Icon(
                Icons.broken_image_outlined,
                color: DrainWatchColors.textMuted,
              ),
            ),
          );
        }
        return Image.memory(
          bytes,
          fit: BoxFit.cover,
          errorBuilder: (_, _, _) => Container(
            color: const Color(0xFFE2E8F0),
            child: const Center(
              child: Icon(
                Icons.image_not_supported_outlined,
                color: DrainWatchColors.textMuted,
              ),
            ),
          ),
        );
      },
    );
  }
}

class _SimulatedDrainArtwork extends StatelessWidget {
  const _SimulatedDrainArtwork({required this.kind});

  final String kind;

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        CustomPaint(painter: _DrainGratePainter(kind: kind)),
        Positioned(
          left: 10,
          bottom: 10,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
            decoration: BoxDecoration(
              color: Colors.black.withValues(alpha: 0.62),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              kind.contains('blocked')
                  ? 'SIMULATED: Debris & standing water'
                  : kind.contains('debris')
                      ? 'SIMULATED: Visible leaves & litter'
                      : 'SIMULATED: Clear drain grate',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 10.5,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _DrainGratePainter extends CustomPainter {
  _DrainGratePainter({required this.kind});

  final String kind;

  @override
  void paint(Canvas canvas, Size size) {
    // Concrete road base
    canvas.drawRect(
      Offset.zero & size,
      Paint()..color = const Color(0xFFCBD5E1),
    );

    // Curb strip
    canvas.drawRect(
      Rect.fromLTWH(0, 0, size.width, size.height * 0.22),
      Paint()..color = const Color(0xFF94A3B8),
    );

    // Standing water puddle for blocked-water demo
    if (kind.contains('blocked')) {
      canvas.drawOval(
        Rect.fromCenter(
          center: Offset(size.width * 0.52, size.height * 0.64),
          width: size.width * 0.85,
          height: size.height * 0.60,
        ),
        Paint()..color = const Color(0xFF0284C7).withValues(alpha: 0.42),
      );
    }

    // Drain grate frame
    final grateRect = Rect.fromCenter(
      center: Offset(size.width * 0.5, size.height * 0.56),
      width: size.width * 0.56,
      height: size.height * 0.46,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(grateRect, const Radius.circular(6)),
      Paint()..color = const Color(0xFF1E293B),
    );

    // Grate slots
    final slotPaint = Paint()..color = const Color(0xFF0F172A);
    const cols = 7;
    final slotW = (grateRect.width - 24) / cols;
    for (var i = 0; i < cols; i++) {
      final x = grateRect.left + 12 + i * slotW;
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(x, grateRect.top + 8, slotW * 0.55, grateRect.height - 16),
          const Radius.circular(2),
        ),
        slotPaint,
      );
    }

    // Leaves & plastic debris overlay
    if (kind.contains('debris') || kind.contains('blocked')) {
      final leafPaint = Paint()..color = const Color(0xFF92400E);
      final plasticPaint = Paint()..color = const Color(0xFF38BDF8);
      final count = kind.contains('blocked') ? 18 : 8;
      for (var i = 0; i < count; i++) {
        final px = grateRect.left + ((i * 37) % grateRect.width.toInt());
        final py = grateRect.top + ((i * 23) % grateRect.height.toInt());
        canvas.drawOval(
          Rect.fromCenter(
            center: Offset(px, py),
            width: i % 3 == 0 ? 18 : 12,
            height: i % 3 == 0 ? 10 : 8,
          ),
          i % 4 == 0 ? plasticPaint : leafPaint,
        );
      }
    }
  }

  @override
  bool shouldRepaint(covariant _DrainGratePainter oldDelegate) =>
      oldDelegate.kind != kind;
}

/// Transparent visible-signal heuristic bar with explanatory dialog.
class SeverityScoreBar extends StatelessWidget {
  const SeverityScoreBar({
    super.key,
    required this.score,
    this.breakdown,
  });

  final int? score;
  final String? breakdown;

  @override
  Widget build(BuildContext context) {
    final value = score;
    final color = value == null
        ? DrainWatchColors.statusUnknown
        : value >= 65
            ? DrainWatchColors.statusInspect
            : value >= 30
                ? DrainWatchColors.statusMonitor
                : DrainWatchColors.statusClear;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Text(
              'Visible-Signal Index',
              style: TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w600,
                color: DrainWatchColors.textSecondary,
              ),
            ),
            const SizedBox(width: 4),
            InkWell(
              onTap: () {
                showDialog<void>(
                  context: context,
                  builder: (ctx) => AlertDialog(
                    title: const Text('How Visible-Signal Index Works'),
                    content: Text(
                      '${breakdown ?? "Heuristic combines visible debris (0–75), visible water (0–25), and blockage indicators (0–15, capped at 100)."}\n\n'
                      'Important: This is NOT a flood prediction score and does not inspect underground pipes.',
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(ctx),
                        child: const Text('Got it'),
                      ),
                    ],
                  ),
                );
              },
              child: const Icon(
                Icons.help_outline_rounded,
                size: 15,
                color: DrainWatchColors.textMuted,
              ),
            ),
            const Spacer(),
            Text(
              value == null ? 'Inconclusive' : '$value / 100',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: color,
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        ClipRRect(
          borderRadius: BorderRadius.circular(999),
          child: LinearProgressIndicator(
            value: value == null ? 0 : (value / 100).clamp(0.0, 1.0),
            minHeight: 8,
            backgroundColor: DrainWatchColors.border,
            valueColor: AlwaysStoppedAnimation<Color>(color),
          ),
        ),
      ],
    );
  }
}

/// Clean KPI card used on the Home Dashboard.
class MetricCard extends StatelessWidget {
  const MetricCard({
    super.key,
    required this.label,
    required this.value,
    required this.icon,
    required this.accent,
  });

  final String label;
  final String value;
  final IconData icon;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: accent.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: accent, size: 22),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    value,
                    style: const TextStyle(
                      fontSize: 21,
                      fontWeight: FontWeight.w800,
                      color: DrainWatchColors.textPrimary,
                    ),
                  ),
                  Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 12,
                      color: DrainWatchColors.textMuted,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Polished empty state placeholder.
class EmptyStateView extends StatelessWidget {
  const EmptyStateView({
    super.key,
    required this.icon,
    required this.title,
    required this.message,
    this.actionLabel,
    this.onAction,
  });

  final IconData icon;
  final String title;
  final String message;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                color: DrainWatchColors.tealSoft,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Icon(icon, size: 32, color: DrainWatchColors.teal),
            ),
            const SizedBox(height: 16),
            Text(
              title,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 6),
            Text(
              message,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            if (actionLabel != null && onAction != null) ...[
              const SizedBox(height: 18),
              FilledButton(
                onPressed: onAction,
                child: Text(actionLabel!),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// Polished error state with retry action.
class ErrorStateView extends StatelessWidget {
  const ErrorStateView({
    super.key,
    required this.message,
    required this.onRetry,
  });

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.cloud_off_rounded,
              size: 48,
              color: DrainWatchColors.statusInspect,
            ),
            const SizedBox(height: 14),
            Text(
              'Unable to load data',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 6),
            Text(
              message,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 18),
            FilledButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh_rounded),
              label: const Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }
}

/// Constrains page content width cleanly on tablets, desktop, and web.
class ResponsiveContainer extends StatelessWidget {
  const ResponsiveContainer({
    super.key,
    required this.child,
    this.maxWidth = 960,
    this.padding = const EdgeInsets.all(16),
  });

  final Widget child;
  final double maxWidth;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: Padding(padding: padding, child: child),
      ),
    );
  }
}
