import 'dart:typed_data';

import 'package:drainwatch_client/drainwatch_client.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';

import '../client.dart';
import '../theme/drainwatch_theme.dart';
import '../widgets/common_widgets.dart';
import 'auth_screen.dart';
import 'gps_confirmation_screen.dart';

/// Allows users to capture/pick a drain photo, select an existing drain (or
/// register a new one), add field notes, and continue to GPS confirmation.
class CaptureDrainScreen extends StatefulWidget {
  const CaptureDrainScreen({super.key, this.preselectedDrain});

  final DrainPoint? preselectedDrain;

  @override
  State<CaptureDrainScreen> createState() => _CaptureDrainScreenState();
}

class _CaptureDrainScreenState extends State<CaptureDrainScreen> {
  final ImagePicker _picker = ImagePicker();
  final _notesController = TextEditingController();
  final _newNameController = TextEditingController();
  final _newRoadController = TextEditingController();
  final _newLocalityController = TextEditingController();

  List<DrainPoint> _drains = [];
  DrainPoint? _selectedDrain;
  bool _createNewDrain = false;
  Uint8List? _photoBytes;
  String _contentType = 'image/jpeg';
  bool _loadingDrains = true;

  @override
  void initState() {
    super.initState();
    _selectedDrain = widget.preselectedDrain;
    _loadDrains();
  }

  @override
  void dispose() {
    _notesController.dispose();
    _newNameController.dispose();
    _newRoadController.dispose();
    _newLocalityController.dispose();
    super.dispose();
  }

  Future<void> _loadDrains() async {
    try {
      final drains = await client.drain.listDrains(includeSimulated: true);
      if (!mounted) return;
      setState(() {
        _drains = drains;
        if (_selectedDrain == null && drains.isNotEmpty) {
          _selectedDrain = drains.first;
        }
        _loadingDrains = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() => _loadingDrains = false);
    }
  }

  Future<void> _pickImage(ImageSource source) async {
    try {
      final picked = await _picker.pickImage(
        source: source,
        maxWidth: 1600,
        maxHeight: 1600,
        imageQuality: 85,
      );
      if (picked == null) return;
      final bytes = await picked.readAsBytes();
      final lowerName = picked.name.toLowerCase();
      String mime = 'image/jpeg';
      if (lowerName.endsWith('.png')) mime = 'image/png';
      if (lowerName.endsWith('.webp')) mime = 'image/webp';
      if (lowerName.endsWith('.heic')) mime = 'image/heic';

      if (!mounted) return;
      setState(() {
        _photoBytes = bytes;
        _contentType = mime;
      });
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Could not access ${source == ImageSource.camera ? "camera" : "gallery"}: $e',
          ),
        ),
      );
    }
  }

  Future<void> _proceed() async {
    if (!client.auth.isAuthenticated) {
      final ok = await Navigator.of(context).push<bool>(
        MaterialPageRoute<bool>(
          builder: (_) => const AuthScreen(popOnSuccess: true),
        ),
      );
      if (ok != true && !client.auth.isAuthenticated) return;
    }

    if (!mounted) return;
    if (_photoBytes == null || _photoBytes!.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please capture or select a drain photograph first.'),
        ),
      );
      return;
    }

    if (_createNewDrain && _newNameController.text.trim().length < 3) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Enter a drain name (at least 3 characters).'),
        ),
      );
      return;
    }

    if (!_createNewDrain && _selectedDrain == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Select a drain point or switch to "Register New".'),
        ),
      );
      return;
    }

    if (!mounted) return;
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => GpsConfirmationScreen(
          existingDrain: _createNewDrain ? null : _selectedDrain,
          newDrainName: _createNewDrain ? _newNameController.text.trim() : null,
          newDrainRoad: _createNewDrain ? _newRoadController.text.trim() : null,
          newDrainLocality:
              _createNewDrain ? _newLocalityController.text.trim() : null,
          photoBytes: _photoBytes!,
          contentType: _contentType,
          userNotes: _notesController.text.trim(),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Capture Drain')),
      body: SingleChildScrollView(
        child: ResponsiveContainer(
          maxWidth: 720,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Step indicator
              const Row(
                children: [
                  _StepPill(number: '1', label: 'Photo & Drain', active: true),
                  Expanded(child: Divider(indent: 8, endIndent: 8)),
                  _StepPill(number: '2', label: 'GPS Confirm', active: false),
                  Expanded(child: Divider(indent: 8, endIndent: 8)),
                  _StepPill(number: '3', label: 'AI Result', active: false),
                ],
              ),
              const SizedBox(height: 18),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Drain Photograph',
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 15,
                        ),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        'Frame the full roadside grate or curb inlet in clear lighting.',
                        style: TextStyle(
                          fontSize: 12.5,
                          color: DrainWatchColors.textMuted,
                        ),
                      ),
                      const SizedBox(height: 12),
                      if (_photoBytes != null)
                        ClipRRect(
                          borderRadius: BorderRadius.circular(14),
                          child: Image.memory(
                            _photoBytes!,
                            height: 220,
                            width: double.infinity,
                            fit: BoxFit.cover,
                          ),
                        )
                      else
                        Container(
                          height: 170,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: DrainWatchColors.background,
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(
                              color: DrainWatchColors.border,
                            ),
                          ),
                          child: const Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.add_a_photo_outlined,
                                size: 42,
                                color: DrainWatchColors.teal,
                              ),
                              SizedBox(height: 8),
                              Text(
                                'No photograph selected yet',
                                style: TextStyle(
                                  fontWeight: FontWeight.w600,
                                  color: DrainWatchColors.textSecondary,
                                ),
                              ),
                            ],
                          ),
                        ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton.icon(
                              onPressed: () => _pickImage(ImageSource.camera),
                              icon: const Icon(Icons.camera_alt_outlined),
                              label: const Text('Camera'),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: FilledButton.icon(
                              onPressed: () => _pickImage(ImageSource.gallery),
                              icon: const Icon(Icons.photo_library_outlined),
                              label: const Text('Gallery / File'),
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
                        'Target Drain Point',
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 15,
                        ),
                      ),
                      const SizedBox(height: 10),
                      SegmentedButton<bool>(
                        segments: const [
                          ButtonSegment(
                            value: false,
                            label: Text('Existing Drain'),
                            icon: Icon(Icons.history_rounded),
                          ),
                          ButtonSegment(
                            value: true,
                            label: Text('Register New'),
                            icon: Icon(Icons.add_location_alt_outlined),
                          ),
                        ],
                        selected: {_createNewDrain},
                        onSelectionChanged: (s) {
                          setState(() => _createNewDrain = s.first);
                        },
                      ),
                      const SizedBox(height: 14),
                      if (!_createNewDrain)
                        _loadingDrains
                            ? const LinearProgressIndicator()
                            : DropdownButtonFormField<int>(
                                initialValue: _selectedDrain?.id,
                                isExpanded: true,
                                decoration: const InputDecoration(
                                  labelText: 'Select monitored drain',
                                ),
                                items: _drains
                                    .map(
                                      (d) => DropdownMenuItem<int>(
                                        value: d.id,
                                        child: Text(
                                          '${d.isSimulated ? "[DEMO] " : ""}${d.name}',
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                    )
                                    .toList(),
                                onChanged: (id) {
                                  setState(() {
                                    _selectedDrain = _drains
                                        .where((d) => d.id == id)
                                        .firstOrNull;
                                  });
                                },
                              )
                      else ...[
                        TextField(
                          controller: _newNameController,
                          decoration: const InputDecoration(
                            labelText: 'Drain name / landmark *',
                            hintText: 'e.g. Oak St & 4th Ave Curb Grate',
                          ),
                        ),
                        const SizedBox(height: 10),
                        TextField(
                          controller: _newRoadController,
                          decoration: const InputDecoration(
                            labelText: 'Road name (optional)',
                          ),
                        ),
                        const SizedBox(height: 10),
                        TextField(
                          controller: _newLocalityController,
                          decoration: const InputDecoration(
                            labelText: 'Neighborhood / Ward (optional)',
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 14),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: TextField(
                    controller: _notesController,
                    maxLines: 3,
                    decoration: const InputDecoration(
                      labelText: 'Visible surface notes (optional)',
                      hintText:
                          'e.g. Leaves covering grate edge, shallow standing water after rain.',
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 18),
              ElevatedButton.icon(
                onPressed: _proceed,
                icon: const Icon(Icons.gps_fixed_rounded),
                label: const Text('Continue to GPS Confirmation'),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}

class _StepPill extends StatelessWidget {
  const _StepPill({
    required this.number,
    required this.label,
    required this.active,
  });

  final String number;
  final String label;
  final bool active;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        CircleAvatar(
          radius: 12,
          backgroundColor:
              active ? DrainWatchColors.teal : DrainWatchColors.border,
          child: Text(
            number,
            style: TextStyle(
              color: active ? Colors.white : DrainWatchColors.textMuted,
              fontSize: 12,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        const SizedBox(width: 6),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            fontWeight: active ? FontWeight.w700 : FontWeight.w500,
            color: active
                ? DrainWatchColors.navy
                : DrainWatchColors.textMuted,
          ),
        ),
      ],
    );
  }
}
