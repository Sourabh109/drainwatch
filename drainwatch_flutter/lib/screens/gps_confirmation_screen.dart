import 'dart:typed_data';

import 'package:drainwatch_client/drainwatch_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:geolocator/geolocator.dart';
import 'package:latlong2/latlong.dart';

import '../client.dart';
import '../services/location_service.dart';
import '../theme/drainwatch_theme.dart';
import '../widgets/common_widgets.dart';
import 'ai_analysis_result_screen.dart';

/// Confirms GPS location (with graceful permission denial fallback) before
/// uploading the photograph to Serverpod and executing AI + Drain Memory.
class GpsConfirmationScreen extends StatefulWidget {
  const GpsConfirmationScreen({
    super.key,
    this.existingDrain,
    this.newDrainName,
    this.newDrainRoad,
    this.newDrainLocality,
    required this.photoBytes,
    required this.contentType,
    this.userNotes,
  });

  final DrainPoint? existingDrain;
  final String? newDrainName;
  final String? newDrainRoad;
  final String? newDrainLocality;
  final Uint8List photoBytes;
  final String contentType;
  final String? userNotes;

  @override
  State<GpsConfirmationScreen> createState() => _GpsConfirmationScreenState();
}

class _GpsConfirmationScreenState extends State<GpsConfirmationScreen> {
  final _latController = TextEditingController();
  final _lngController = TextEditingController();

  bool _fetchingGps = true;
  bool _submitting = false;
  String? _gpsError;
  bool _deniedForever = false;
  double? _accuracyMeters;
  double? _lat;
  double? _lng;

  @override
  void initState() {
    super.initState();
    _fetchGps();
  }

  @override
  void dispose() {
    _latController.dispose();
    _lngController.dispose();
    super.dispose();
  }

  Future<void> _fetchGps() async {
    setState(() {
      _fetchingGps = true;
      _gpsError = null;
      _deniedForever = false;
    });

    final result = await LocationService.getCurrentLocation();
    if (!mounted) return;

    if (result.isSuccess) {
      setState(() {
        _lat = result.latitude;
        _lng = result.longitude;
        _accuracyMeters = result.accuracyMeters;
        _latController.text = result.latitude!.toStringAsFixed(6);
        _lngController.text = result.longitude!.toStringAsFixed(6);
        _fetchingGps = false;
      });
    } else {
      // Fall back to existing drain coordinates as an explicit user-editable
      // suggestion ONLY when observing an already registered drain.
      final prefillLat = widget.existingDrain?.latitude;
      final prefillLng = widget.existingDrain?.longitude;
      setState(() {
        _gpsError = result.errorMessage;
        _deniedForever = result.permissionDeniedForever;
        _fetchingGps = false;
        if (prefillLat != null && prefillLng != null) {
          _lat = prefillLat;
          _lng = prefillLng;
          _latController.text = prefillLat.toStringAsFixed(6);
          _lngController.text = prefillLng.toStringAsFixed(6);
        }
      });
    }
  }

  void _applyManualCoords() {
    final lat = double.tryParse(_latController.text.trim());
    final lng = double.tryParse(_lngController.text.trim());
    if (lat == null || lng == null || lat < -90 || lat > 90 || lng < -180 || lng > 180) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Enter valid latitude (-90..90) and longitude (-180..180).'),
        ),
      );
      return;
    }
    setState(() {
      _lat = lat;
      _lng = lng;
    });
  }

  Future<void> _submitObservation() async {
    _applyManualCoords();
    final lat = _lat;
    final lng = _lng;
    if (lat == null || lng == null) {
      return;
    }

    setState(() => _submitting = true);
    try {
      DrainPoint target = widget.existingDrain ??
          await client.drain.createDrainPoint(
            name: widget.newDrainName!,
            latitude: lat,
            longitude: lng,
            roadName: widget.newDrainRoad,
            locality: widget.newDrainLocality,
          );

      final byteData = ByteData.view(
        widget.photoBytes.buffer,
        widget.photoBytes.offsetInBytes,
        widget.photoBytes.lengthInBytes,
      );

      final result = await client.observation.submitObservation(
        drainPointId: target.id!,
        imageBytes: byteData,
        contentType: widget.contentType,
        latitude: lat,
        longitude: lng,
        userNotes: widget.userNotes,
        capturedAt: DateTime.now().toUtc(),
      );

      if (!mounted) return;
      Navigator.of(context).pushReplacement(
        MaterialPageRoute<void>(
          builder: (_) => AIAnalysisResultScreen(
            result: result,
            localPhotoBytes: widget.photoBytes,
          ),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      setState(() => _submitting = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Submission failed: $e'),
          backgroundColor: DrainWatchColors.statusInspect,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final targetName =
        widget.existingDrain?.name ?? widget.newDrainName ?? 'New Drain';

    return Scaffold(
      appBar: AppBar(title: const Text('Confirm GPS Location')),
      body: _submitting
          ? const Center(
              child: Padding(
                padding: EdgeInsets.all(32),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CircularProgressIndicator(color: DrainWatchColors.teal),
                    SizedBox(height: 20),
                    Text(
                      'Uploading photo & running Drain Memory...',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(height: 6),
                    Text(
                      'Saving to Serverpod storage, comparing historical observations, and checking alert rules.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: DrainWatchColors.textMuted),
                    ),
                  ],
                ),
              ),
            )
          : SingleChildScrollView(
              child: ResponsiveContainer(
                maxWidth: 720,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              targetName,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 8),
                            if (_fetchingGps)
                              const Padding(
                                padding: EdgeInsets.symmetric(vertical: 16),
                                child: Row(
                                  children: [
                                    SizedBox(
                                      width: 20,
                                      height: 20,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2.2,
                                      ),
                                    ),
                                    SizedBox(width: 12),
                                    Text('Acquiring GPS coordinates...'),
                                  ],
                                ),
                              ),
                            if (_gpsError != null) ...[
                              FallbackBanner(message: _gpsError!),
                              const SizedBox(height: 10),
                              Wrap(
                                spacing: 10,
                                children: [
                                  OutlinedButton.icon(
                                    onPressed: _fetchGps,
                                    icon: const Icon(Icons.refresh_rounded),
                                    label: const Text('Retry GPS'),
                                  ),
                                  if (_deniedForever)
                                    OutlinedButton.icon(
                                      onPressed: Geolocator.openAppSettings,
                                      icon: const Icon(Icons.settings_outlined),
                                      label: const Text('Open Settings'),
                                    ),
                                ],
                              ),
                            ],
                            if (_accuracyMeters != null)
                              Padding(
                                padding: const EdgeInsets.only(top: 6),
                                child: Text(
                                  'GPS accuracy: ±${_accuracyMeters!.toStringAsFixed(1)} m',
                                  style: const TextStyle(
                                    color: DrainWatchColors.statusClear,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 12.5,
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    if (_lat != null && _lng != null)
                      ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: SizedBox(
                          height: 220,
                          child: FlutterMap(
                            options: MapOptions(
                              initialCenter: LatLng(_lat!, _lng!),
                              initialZoom: 16,
                              onTap: (_, point) {
                                setState(() {
                                  _lat = point.latitude;
                                  _lng = point.longitude;
                                  _latController.text =
                                      point.latitude.toStringAsFixed(6);
                                  _lngController.text =
                                      point.longitude.toStringAsFixed(6);
                                });
                              },
                            ),
                            children: [
                              TileLayer(
                                urlTemplate:
                                    'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                                userAgentPackageName: 'com.drainwatch.app',
                              ),
                              MarkerLayer(
                                markers: [
                                  Marker(
                                    point: LatLng(_lat!, _lng!),
                                    width: 44,
                                    height: 44,
                                    child: const Icon(
                                      Icons.location_on_rounded,
                                      color: DrainWatchColors.teal,
                                      size: 40,
                                    ),
                                  ),
                                ],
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
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Coordinates (tap map or edit manually)',
                              style: TextStyle(
                                fontWeight: FontWeight.w700,
                                fontSize: 14,
                              ),
                            ),
                            const SizedBox(height: 12),
                            Row(
                              children: [
                                Expanded(
                                  child: TextField(
                                    controller: _latController,
                                    keyboardType:
                                        const TextInputType.numberWithOptions(
                                      decimal: true,
                                      signed: true,
                                    ),
                                    decoration: const InputDecoration(
                                      labelText: 'Latitude',
                                    ),
                                    onChanged: (_) => _applyManualCoords(),
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: TextField(
                                    controller: _lngController,
                                    keyboardType:
                                        const TextInputType.numberWithOptions(
                                      decimal: true,
                                      signed: true,
                                    ),
                                    decoration: const InputDecoration(
                                      labelText: 'Longitude',
                                    ),
                                    onChanged: (_) => _applyManualCoords(),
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
                      onPressed:
                          (_lat != null && _lng != null) ? _submitObservation : null,
                      icon: const Icon(Icons.cloud_upload_outlined),
                      label: const Text('Submit & Analyze Observation'),
                    ),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
    );
  }
}
