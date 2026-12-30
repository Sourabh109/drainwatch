import 'package:drainwatch/theme/drainwatch_theme.dart';
import 'package:drainwatch/widgets/common_widgets.dart';
import 'package:drainwatch_client/drainwatch_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('StatusBadge, TrendChip, and SimulatedBadge render clearly',
      (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: DrainWatchTheme.light(),
        home: const Scaffold(
          body: Column(
            children: [
              StatusBadge(status: DrainStatus.needsInspection),
              TrendChip(trend: ConditionTrend.deteriorated),
              SimulatedBadge(),
              FallbackBanner(
                message: 'Development fallback active.',
              ),
              SeverityScoreBar(
                score: 90,
                breakdown: 'Visible-signal index = 90/100',
              ),
            ],
          ),
        ),
      ),
    );

    expect(find.text('Needs Inspection'), findsOneWidget);
    expect(find.text('Deteriorated'), findsOneWidget);
    expect(find.text('SIMULATED DEMO'), findsOneWidget);
    expect(find.text('Development fallback active.'), findsOneWidget);
    expect(find.text('90 / 100'), findsOneWidget);
  });

  testWidgets('SeverityScoreBar displays Inconclusive for null score',
      (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: DrainWatchTheme.light(),
        home: const Scaffold(
          body: SeverityScoreBar(score: null),
        ),
      ),
    );

    expect(find.text('Inconclusive'), findsOneWidget);
  });
}
