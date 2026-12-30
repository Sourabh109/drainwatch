import 'package:flutter/material.dart';

import 'client.dart';
import 'screens/splash_screen.dart';
import 'theme/drainwatch_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeClient();
  runApp(const DrainWatchApp());
}

class DrainWatchApp extends StatelessWidget {
  const DrainWatchApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'DRAINWATCH — Detect the Blockage Before the Flood',
      debugShowCheckedModeBanner: false,
      theme: DrainWatchTheme.light(),
      home: const SplashScreen(),
    );
  }
}
