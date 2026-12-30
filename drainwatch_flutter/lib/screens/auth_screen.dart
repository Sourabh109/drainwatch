import 'package:flutter/material.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';

import '../client.dart';
import '../theme/drainwatch_theme.dart';
import 'home_shell.dart';

/// Polished authentication screen backed by Serverpod 4.2.0 Email Auth IDP.
class AuthScreen extends StatelessWidget {
  const AuthScreen({super.key, this.popOnSuccess = false});

  /// When opened from an action (e.g. Capture or Verify), pop back on success.
  final bool popOnSuccess;

  void _onSignedIn(BuildContext context) {
    if (popOnSuccess && Navigator.of(context).canPop()) {
      Navigator.of(context).pop(true);
    } else {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute<void>(builder: (_) => const HomeShell()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: DrainWatchColors.background,
      appBar: AppBar(
        title: const Text('DRAINWATCH Account'),
        actions: [
          if (!popOnSuccess)
            TextButton(
              onPressed: () {
                Navigator.of(context).pushReplacement(
                  MaterialPageRoute<void>(builder: (_) => const HomeShell()),
                );
              },
              child: const Text(
                'Browse Demo',
                style: TextStyle(color: DrainWatchColors.tealBright),
              ),
            ),
        ],
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 440),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: DrainWatchColors.navy,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Row(
                    children: [
                      CircleAvatar(
                        radius: 24,
                        backgroundColor: DrainWatchColors.teal,
                        child: Icon(
                          Icons.water_drop_outlined,
                          color: Colors.white,
                        ),
                      ),
                      SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Join DRAINWATCH',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            SizedBox(height: 2),
                            Text(
                              'Sign in to submit observations, register drains, and verify alerts.',
                              style: TextStyle(
                                color: Color(0xFFCBD5E1),
                                fontSize: 12.5,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: SignInWidget(
                      client: client,
                      onAuthenticated: () async {
                        try {
                          await client.userProfile.getOrCreateMyProfile();
                        } catch (_) {}
                        if (!context.mounted) return;
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Signed in to DRAINWATCH.'),
                          ),
                        );
                        _onSignedIn(context);
                      },
                      onError: (error) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('Authentication failed: $error'),
                            backgroundColor: DrainWatchColors.statusInspect,
                          ),
                        );
                      },
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  'Development note: email verification codes are logged directly in the Serverpod server console while running locally.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 12,
                    color: DrainWatchColors.textMuted,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
