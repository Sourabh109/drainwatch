import 'package:drainwatch_client/drainwatch_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:url_launcher/url_launcher.dart';

import '../client.dart';
import '../services/location_service.dart';
import '../theme/drainwatch_theme.dart';
import '../widgets/common_widgets.dart';
import 'drain_details_screen.dart';

/// Interactive OpenStreetMap view of all monitored roadside drains with color-
/// coded condition markers, filters, GPS centering, and external directions.
class DrainMapScreen extends StatefulWidget {
  const DrainMapScreen({super.key});

  @override
  State<DrainMapScreen> createState() => _DrainMapScreenState();
}

class _DrainMapScreenState extends State<DrainMapScreen> {
  final MapController _mapController = MapController();

  List<DrainPoint> _drains = [];
  DrainPoint? _selected;
  DrainStatus? _statusFilter;
  bool _includeSimulated = true;
  bool _loading = true;
  String? _error;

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
      final list = await client.drain.listDrains(
        includeSimulated: _includeSimulated,
        statusFilter: _statusFilter,
      );
      if (!mounted) return;
      setState(() {
        _drains = list;
        _selected = list.isNotEmpty ? list.first : null;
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

  Future<void> _centerOnUser() async {
    final result = await LocationService.getCurrentLocation();
    if (!mounted) return;
    if (result.isSuccess) {
      _mapController.move(LatLng(result.latitude!, result.longitude!), 15);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(result.errorMessage ?? 'Unable to access GPS.'),
        ),
      );
    }
  }

  Future<void> _openDirections(DrainPoint drain) async {
    final url = Uri.parse(
      'https://www.openstreetmap.org/directions?to=${drain.latitude},${drain.longitude}',
    );
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not open directions link.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final center = _drains.isNotEmpty
        ? LatLng(_drains.first.latitude, _drains.first.longitude)
        : const LatLng(12.9716, 77.5946);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Drain Map'),
        actions: [
          IconButton(
            tooltip: 'Center on my GPS',
            onPressed: _centerOnUser,
            icon: const Icon(Icons.my_location_rounded),
          ),
          IconButton(
            tooltip: 'Refresh map',
            onPressed: _load,
            icon: const Icon(Icons.refresh_rounded),
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            color: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  FilterChip(
                    label: const Text('All'),
                    selected: _statusFilter == null,
                    onSelected: (_) {
                      setState(() => _statusFilter = null);
                      _load();
                    },
                  ),
                  const SizedBox(width: 8),
                  FilterChip(
                    label: const Text('Needs Inspection'),
                    selected: _statusFilter == DrainStatus.needsInspection,
                    onSelected: (v) {
                      setState(
                        () => _statusFilter =
                            v ? DrainStatus.needsInspection : null,
                      );
                      _load();
                    },
                  ),
                  const SizedBox(width: 8),
                  FilterChip(
                    label: const Text('Clear'),
                    selected: _statusFilter == DrainStatus.clear,
                    onSelected: (v) {
                      setState(
                        () => _statusFilter = v ? DrainStatus.clear : null,
                      );
                      _load();
                    },
                  ),
                  const SizedBox(width: 8),
                  FilterChip(
                    label: const Text('Show Simulated Demo'),
                    selected: _includeSimulated,
                    onSelected: (v) {
                      setState(() => _includeSimulated = v);
                      _load();
                    },
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: _loading
                ? const Center(child: CircularProgressIndicator())
                : _error != null
                    ? ErrorStateView(message: _error!, onRetry: _load)
                    : Stack(
                        children: [
                          FlutterMap(
                            mapController: _mapController,
                            options: MapOptions(
                              initialCenter: center,
                              initialZoom: 14.2,
                            ),
                            children: [
                              TileLayer(
                                urlTemplate:
                                    'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                                userAgentPackageName: 'com.drainwatch.app',
                              ),
                              MarkerLayer(
                                markers: _drains.map((d) {
                                  final color = DrainWatchLabels.drainStatusColor(
                                    d.currentStatus,
                                  );
                                  final isSelected = _selected?.id == d.id;
                                  return Marker(
                                    point: LatLng(d.latitude, d.longitude),
                                    width: isSelected ? 52 : 42,
                                    height: isSelected ? 52 : 42,
                                    child: GestureDetector(
                                      onTap: () =>
                                          setState(() => _selected = d),
                                      child: Container(
                                        decoration: BoxDecoration(
                                          color: color,
                                          shape: BoxShape.circle,
                                          border: Border.all(
                                            color: Colors.white,
                                            width: isSelected ? 4 : 2.5,
                                          ),
                                          boxShadow: [
                                            BoxShadow(
                                              color: Colors.black
                                                  .withValues(alpha: 0.28),
                                              blurRadius: 8,
                                            ),
                                          ],
                                        ),
                                        child: Icon(
                                          d.currentStatus ==
                                                  DrainStatus.needsInspection
                                              ? Icons.warning_amber_rounded
                                              : Icons.water_drop_outlined,
                                          color: Colors.white,
                                          size: isSelected ? 24 : 20,
                                        ),
                                      ),
                                    ),
                                  );
                                }).toList(),
                              ),
                            ],
                          ),
                          if (_selected != null)
                            Positioned(
                              left: 16,
                              right: 16,
                              bottom: 16,
                              child: Center(
                                child: ConstrainedBox(
                                  constraints:
                                      const BoxConstraints(maxWidth: 520),
                                  child: Card(
                                    elevation: 4,
                                    child: Padding(
                                      padding: const EdgeInsets.all(14),
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            children: [
                                              StatusBadge(
                                                status:
                                                    _selected!.currentStatus,
                                              ),
                                              const SizedBox(width: 8),
                                              if (_selected!.isSimulated)
                                                const SimulatedBadge(
                                                  compact: true,
                                                ),
                                              const Spacer(),
                                              Text(
                                                _selected!.code,
                                                style: const TextStyle(
                                                  fontSize: 11.5,
                                                  color: DrainWatchColors
                                                      .textMuted,
                                                ),
                                              ),
                                            ],
                                          ),
                                          const SizedBox(height: 8),
                                          Text(
                                            _selected!.name,
                                            style: const TextStyle(
                                              fontSize: 15,
                                              fontWeight: FontWeight.w700,
                                            ),
                                          ),
                                          const SizedBox(height: 4),
                                          Text(
                                            '${_selected!.latitude.toStringAsFixed(5)}, ${_selected!.longitude.toStringAsFixed(5)} • ${_selected!.observationCount} obs',
                                            style: const TextStyle(
                                              fontSize: 12,
                                              color:
                                                  DrainWatchColors.textMuted,
                                            ),
                                          ),
                                          const SizedBox(height: 12),
                                          Row(
                                            children: [
                                              Expanded(
                                                child: FilledButton(
                                                  onPressed: () {
                                                    Navigator.of(context).push(
                                                      MaterialPageRoute<void>(
                                                        builder: (_) =>
                                                            DrainDetailsScreen(
                                                          drainPointId:
                                                              _selected!.id!,
                                                        ),
                                                      ),
                                                    );
                                                  },
                                                  child: const Text(
                                                    'Drain Details',
                                                  ),
                                                ),
                                              ),
                                              const SizedBox(width: 8),
                                              OutlinedButton.icon(
                                                onPressed: () =>
                                                    _openDirections(_selected!),
                                                icon: const Icon(
                                                  Icons.directions_outlined,
                                                  size: 18,
                                                ),
                                                label: const Text('Navigate'),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ),
          ),
        ],
      ),
    );
  }
}
