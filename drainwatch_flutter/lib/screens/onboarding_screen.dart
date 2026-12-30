import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../theme/drainwatch_theme.dart';
import 'auth_screen.dart';
import 'home_shell.dart';

/// Concise 3-slide onboarding highlighting Drain Memory and responsible AI use.
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _pageIndex = 0;

  static const _slides = [
    _OnboardingSlide(
      icon: Icons.timeline_rounded,
      badge: 'DRAIN MEMORY',
      title: 'Every drain builds a visual history',
      description:
          'Unlike one-off complaint apps, DRAINWATCH remembers each roadside drain over time — comparing today\'s photo with past observations to spot deterioration early.',
      accent: DrainWatchColors.teal,
    ),
    _OnboardingSlide(
      icon: Icons.visibility_outlined,
      badge: 'TRANSPARENT AI',
      title: 'Visible signals, honest limits',
      description:
          'AI flags visible leaves, plastic, standing water, and image quality. It never predicts flooding from a single photo and never infers underground pipe conditions.',
      accent: DrainWatchColors.navyLight,
    ),
    _OnboardingSlide(
      icon: Icons.verified_user_outlined,
      badge: 'COMMUNITY VERIFIED',
      title: 'Humans confirm before action',
      description:
          'When Drain Memory detects deterioration, inspection alerts invite community members and authorized verifiers to confirm the condition on the ground.',
      accent: DrainWatchColors.statusClear,
    ),
  ];

  Future<void> _complete({required bool goToAuth}) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('drainwatch_onboarding_done', true);
    } catch (_) {}
    if (!mounted) return;
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(
        builder: (_) => goToAuth ? const AuthScreen() : const HomeShell(),
      ),
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isLast = _pageIndex == _slides.length - 1;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'DRAINWATCH',
                        style: TextStyle(
                          color: DrainWatchColors.navy,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 1.5,
                          fontSize: 14,
                        ),
                      ),
                      TextButton(
                        onPressed: () => _complete(goToAuth: false),
                        child: const Text('Skip'),
                      ),
                    ],
                  ),
                  Expanded(
                    child: PageView.builder(
                      controller: _pageController,
                      itemCount: _slides.length,
                      onPageChanged: (i) => setState(() => _pageIndex = i),
                      itemBuilder: (context, index) {
                        final slide = _slides[index];
                        return Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              width: 112,
                              height: 112,
                              decoration: BoxDecoration(
                                color: slide.accent.withValues(alpha: 0.12),
                                borderRadius: BorderRadius.circular(30),
                              ),
                              child: Icon(
                                slide.icon,
                                size: 54,
                                color: slide.accent,
                              ),
                            ),
                            const SizedBox(height: 28),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 5,
                              ),
                              decoration: BoxDecoration(
                                color: slide.accent.withValues(alpha: 0.10),
                                borderRadius: BorderRadius.circular(999),
                              ),
                              child: Text(
                                slide.badge,
                                style: TextStyle(
                                  color: slide.accent,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 11,
                                  letterSpacing: 0.8,
                                ),
                              ),
                            ),
                            const SizedBox(height: 16),
                            Text(
                              slide.title,
                              textAlign: TextAlign.center,
                              style: Theme.of(context).textTheme.headlineMedium,
                            ),
                            const SizedBox(height: 12),
                            Text(
                              slide.description,
                              textAlign: TextAlign.center,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium
                                  ?.copyWith(fontSize: 15),
                            ),
                          ],
                        );
                      },
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      _slides.length,
                      (i) => AnimatedContainer(
                        duration: const Duration(milliseconds: 220),
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        width: i == _pageIndex ? 24 : 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: i == _pageIndex
                              ? DrainWatchColors.teal
                              : DrainWatchColors.border,
                          borderRadius: BorderRadius.circular(999),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    child: isLast
                        ? Column(
                            children: [
                              SizedBox(
                                width: double.infinity,
                                child: FilledButton(
                                  onPressed: () => _complete(goToAuth: true),
                                  child: const Text('Sign In / Create Account'),
                                ),
                              ),
                              const SizedBox(height: 10),
                              SizedBox(
                                width: double.infinity,
                                child: OutlinedButton(
                                  onPressed: () => _complete(goToAuth: false),
                                  child: const Text(
                                    'Explore Simulated Demo First',
                                  ),
                                ),
                              ),
                            ],
                          )
                        : ElevatedButton(
                            onPressed: () => _pageController.nextPage(
                              duration: const Duration(milliseconds: 300),
                              curve: Curves.easeOut,
                            ),
                            child: const Text('Continue'),
                          ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _OnboardingSlide {
  const _OnboardingSlide({
    required this.icon,
    required this.badge,
    required this.title,
    required this.description,
    required this.accent,
  });

  final IconData icon;
  final String badge;
  final String title;
  final String description;
  final Color accent;
}
