import 'package:drainwatch_client/drainwatch_client.dart';
import 'package:flutter/material.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';

import '../client.dart';
import '../theme/drainwatch_theme.dart';
import '../widgets/common_widgets.dart';
import 'auth_screen.dart';

/// User Profile screen displaying profile editing, role badge, real backend
/// contribution stats, server AI diagnostics, and Sign In / Sign Out.
class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _nameController = TextEditingController();
  final _neighborhoodController = TextEditingController();

  UserStats? _stats;
  SystemStatus? _status;
  bool _loading = true;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    client.auth.authInfoListenable.addListener(_onAuthChange);
    _load();
  }

  @override
  void dispose() {
    client.auth.authInfoListenable.removeListener(_onAuthChange);
    _nameController.dispose();
    _neighborhoodController.dispose();
    super.dispose();
  }

  void _onAuthChange() {
    if (mounted) _load();
  }

  Future<void> _load() async {
    setState(() => _loading = true);
    try {
      final status = await client.drain.getSystemStatus();
      UserStats? stats;
      if (client.auth.isAuthenticated) {
        stats = await client.userProfile.getMyStats();
        _nameController.text = stats.profile.displayName;
        _neighborhoodController.text = stats.profile.neighborhood ?? '';
      }
      if (!mounted) return;
      setState(() {
        _status = status;
        _stats = stats;
        _loading = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() => _loading = false);
    }
  }

  Future<void> _saveProfile() async {
    setState(() => _saving = true);
    try {
      await client.userProfile.updateMyProfile(
        displayName: _nameController.text.trim(),
        neighborhood: _neighborhoodController.text.trim(),
      );
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Profile updated.')),
      );
      await _load();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Update failed: $e'),
          backgroundColor: DrainWatchColors.statusInspect,
        ),
      );
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Future<void> _signOut() async {
    await client.auth.signOutDevice();
    if (!mounted) return;
    setState(() => _stats = null);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Signed out.')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final signedIn = client.auth.isAuthenticated;

    return Scaffold(
      appBar: AppBar(title: const Text('Profile & Status')),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              child: ResponsiveContainer(
                maxWidth: 700,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    if (!signedIn)
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(22),
                          child: Column(
                            children: [
                              const CircleAvatar(
                                radius: 32,
                                backgroundColor: DrainWatchColors.tealSoft,
                                child: Icon(
                                  Icons.person_outline_rounded,
                                  size: 34,
                                  color: DrainWatchColors.teal,
                                ),
                              ),
                              const SizedBox(height: 12),
                              Text(
                                'Browsing as Guest',
                                style: Theme.of(context).textTheme.titleLarge,
                              ),
                              const SizedBox(height: 6),
                              const Text(
                                'Sign in to register drains, upload photographs for Drain Memory analysis, and submit community verifications.',
                                textAlign: TextAlign.center,
                              ),
                              const SizedBox(height: 16),
                              FilledButton.icon(
                                onPressed: () => Navigator.of(context)
                                    .push(
                                      MaterialPageRoute<bool>(
                                        builder: (_) => const AuthScreen(
                                          popOnSuccess: true,
                                        ),
                                      ),
                                    )
                                    .then((_) => _load()),
                                icon: const Icon(Icons.login_rounded),
                                label: const Text('Sign In / Register'),
                              ),
                            ],
                          ),
                        ),
                      )
                    else if (_stats != null) ...[
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(18),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  const CircleAvatar(
                                    radius: 26,
                                    backgroundColor: DrainWatchColors.navy,
                                    child: Icon(
                                      Icons.person_rounded,
                                      color: Colors.white,
                                    ),
                                  ),
                                  const SizedBox(width: 14),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          _stats!.profile.displayName,
                                          style: const TextStyle(
                                            fontSize: 17,
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                        Text(
                                          DrainWatchLabels.userRole(
                                            _stats!.profile.role,
                                          ),
                                          style: const TextStyle(
                                            color: DrainWatchColors.teal,
                                            fontWeight: FontWeight.w600,
                                            fontSize: 12.5,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 16),
                              Row(
                                children: [
                                  Expanded(
                                    child: _StatBox(
                                      label: 'Observations',
                                      value: '${_stats!.observationCount}',
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: _StatBox(
                                      label: 'Drains Added',
                                      value: '${_stats!.drainsCreatedCount}',
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: _StatBox(
                                      label: 'Verifications',
                                      value: '${_stats!.verificationCount}',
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
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              const Text(
                                'Edit Profile',
                                style: TextStyle(
                                  fontWeight: FontWeight.w700,
                                  fontSize: 15,
                                ),
                              ),
                              const SizedBox(height: 12),
                              TextField(
                                controller: _nameController,
                                decoration: const InputDecoration(
                                  labelText: 'Display name',
                                ),
                              ),
                              const SizedBox(height: 10),
                              TextField(
                                controller: _neighborhoodController,
                                decoration: const InputDecoration(
                                  labelText: 'Neighborhood / Ward',
                                ),
                              ),
                              const SizedBox(height: 14),
                              FilledButton(
                                onPressed: _saving ? null : _saveProfile,
                                child: Text(_saving ? 'Saving...' : 'Save Changes'),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      OutlinedButton.icon(
                        onPressed: _signOut,
                        icon: const Icon(Icons.logout_rounded),
                        label: const Text('Sign Out'),
                      ),
                    ],
                    const SizedBox(height: 18),
                    if (_status != null)
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Backend Diagnostics',
                                style: TextStyle(
                                  fontWeight: FontWeight.w700,
                                  fontSize: 15,
                                ),
                              ),
                              const SizedBox(height: 10),
                              _DiagRow(
                                label: 'AI Analysis Provider',
                                value: _status!.aiProviderLabel,
                              ),
                              _DiagRow(
                                label: 'Gemini API Configured',
                                value: _status!.geminiConfigured ? 'Yes' : 'No (dev fallback)',
                              ),
                              _DiagRow(
                                label: 'Photo Storage',
                                value: _status!.storageMode,
                              ),
                              _DiagRow(
                                label: 'Server Version',
                                value: _status!.serverVersion,
                              ),
                            ],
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

class _StatBox extends StatelessWidget {
  const _StatBox({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
      decoration: BoxDecoration(
        color: DrainWatchColors.background,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w800,
              color: DrainWatchColors.navy,
            ),
          ),
          Text(
            label,
            style: const TextStyle(
              fontSize: 11.5,
              color: DrainWatchColors.textMuted,
            ),
          ),
        ],
      ),
    );
  }
}

class _DiagRow extends StatelessWidget {
  const _DiagRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 150,
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 12.5,
                color: DrainWatchColors.textMuted,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
