import 'package:drainwatch_client/drainwatch_client.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Core DRAINWATCH visual palette and Material 3 theme.
/// Direction: Deep Navy + Clean White + Civic Teal accents.
class DrainWatchColors {
  static const Color navy = Color(0xFF0B1F3A);
  static const Color navyLight = Color(0xFF16325C);
  static const Color teal = Color(0xFF0D9488);
  static const Color tealBright = Color(0xFF14B8A6);
  static const Color tealSoft = Color(0xFFCCFBF1);
  static const Color background = Color(0xFFF4F7FA);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color border = Color(0xFFE2E8F0);
  static const Color textPrimary = Color(0xFF0F172A);
  static const Color textSecondary = Color(0xFF475569);
  static const Color textMuted = Color(0xFF64748B);

  static const Color statusClear = Color(0xFF059669);
  static const Color statusMonitor = Color(0xFFD97706);
  static const Color statusInspect = Color(0xFFDC2626);
  static const Color statusUnknown = Color(0xFF64748B);
  static const Color simulatedPurple = Color(0xFF6D28D9);
}

class DrainWatchTheme {
  static ThemeData light() {
    final baseTextTheme = GoogleFonts.interTextTheme();
    final headingStyle = GoogleFonts.plusJakartaSans(
      color: DrainWatchColors.textPrimary,
      fontWeight: FontWeight.w700,
    );

    final colorScheme = ColorScheme.fromSeed(
      seedColor: DrainWatchColors.teal,
      primary: DrainWatchColors.navy,
      secondary: DrainWatchColors.teal,
      surface: DrainWatchColors.surface,
      error: DrainWatchColors.statusInspect,
      brightness: Brightness.light,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: DrainWatchColors.background,
      textTheme: baseTextTheme.copyWith(
        headlineLarge: headingStyle.copyWith(fontSize: 28, letterSpacing: -0.5),
        headlineMedium: headingStyle.copyWith(fontSize: 22, letterSpacing: -0.3),
        titleLarge: headingStyle.copyWith(fontSize: 18),
        titleMedium: baseTextTheme.titleMedium?.copyWith(
          fontWeight: FontWeight.w600,
          color: DrainWatchColors.textPrimary,
        ),
        bodyMedium: baseTextTheme.bodyMedium?.copyWith(
          color: DrainWatchColors.textSecondary,
          height: 1.45,
        ),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: DrainWatchColors.navy,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: GoogleFonts.plusJakartaSans(
          color: Colors.white,
          fontSize: 18,
          fontWeight: FontWeight.w700,
        ),
      ),
      cardTheme: CardThemeData(
        color: DrainWatchColors.surface,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: DrainWatchColors.border),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: DrainWatchColors.navy,
          foregroundColor: Colors.white,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: GoogleFonts.plusJakartaSans(
            fontWeight: FontWeight.w600,
            fontSize: 15,
          ),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: DrainWatchColors.teal,
          foregroundColor: Colors.white,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: GoogleFonts.plusJakartaSans(
            fontWeight: FontWeight.w600,
            fontSize: 15,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: DrainWatchColors.navy,
          side: const BorderSide(color: DrainWatchColors.border, width: 1.4),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 13),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: DrainWatchColors.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: DrainWatchColors.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide:
              const BorderSide(color: DrainWatchColors.teal, width: 1.8),
        ),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: Colors.white,
        indicatorColor: DrainWatchColors.tealSoft,
        elevation: 2,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return GoogleFonts.inter(
            fontSize: 12,
            fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
            color: selected
                ? DrainWatchColors.navy
                : DrainWatchColors.textMuted,
          );
        }),
      ),
    );
  }
}

/// Human-friendly labels and colors for Serverpod enums.
class DrainWatchLabels {
  static String drainStatus(DrainStatus status) {
    switch (status) {
      case DrainStatus.clear:
        return 'Clear';
      case DrainStatus.monitor:
        return 'Monitor';
      case DrainStatus.needsInspection:
        return 'Needs Inspection';
      case DrainStatus.unknown:
        return 'No Baseline';
    }
  }

  static Color drainStatusColor(DrainStatus status) {
    switch (status) {
      case DrainStatus.clear:
        return DrainWatchColors.statusClear;
      case DrainStatus.monitor:
        return DrainWatchColors.statusMonitor;
      case DrainStatus.needsInspection:
        return DrainWatchColors.statusInspect;
      case DrainStatus.unknown:
        return DrainWatchColors.statusUnknown;
    }
  }

  static String trend(ConditionTrend trend) {
    switch (trend) {
      case ConditionTrend.baseline:
        return 'Baseline';
      case ConditionTrend.improved:
        return 'Improved';
      case ConditionTrend.unchanged:
        return 'Unchanged';
      case ConditionTrend.deteriorated:
        return 'Deteriorated';
      case ConditionTrend.inconclusive:
        return 'Inconclusive';
    }
  }

  static Color trendColor(ConditionTrend trend) {
    switch (trend) {
      case ConditionTrend.improved:
        return DrainWatchColors.statusClear;
      case ConditionTrend.deteriorated:
        return DrainWatchColors.statusInspect;
      case ConditionTrend.unchanged:
        return DrainWatchColors.teal;
      case ConditionTrend.baseline:
        return DrainWatchColors.navyLight;
      case ConditionTrend.inconclusive:
        return DrainWatchColors.statusMonitor;
    }
  }

  static IconData trendIcon(ConditionTrend trend) {
    switch (trend) {
      case ConditionTrend.improved:
        return Icons.trending_down_rounded;
      case ConditionTrend.deteriorated:
        return Icons.trending_up_rounded;
      case ConditionTrend.unchanged:
        return Icons.trending_flat_rounded;
      case ConditionTrend.baseline:
        return Icons.flag_outlined;
      case ConditionTrend.inconclusive:
        return Icons.help_outline_rounded;
    }
  }

  static String debris(DebrisLevel level) {
    switch (level) {
      case DebrisLevel.none:
        return 'None';
      case DebrisLevel.low:
        return 'Low';
      case DebrisLevel.moderate:
        return 'Moderate';
      case DebrisLevel.high:
        return 'High';
      case DebrisLevel.severe:
        return 'Severe';
      case DebrisLevel.unknown:
        return 'Unknown';
    }
  }

  static String water(VisibleWaterLevel level) {
    switch (level) {
      case VisibleWaterLevel.none:
        return 'Dry / None';
      case VisibleWaterLevel.damp:
        return 'Damp';
      case VisibleWaterLevel.shallow:
        return 'Shallow Water';
      case VisibleWaterLevel.significant:
        return 'Standing Water';
      case VisibleWaterLevel.unknown:
        return 'Unknown';
    }
  }

  static String quality(ImageQuality quality) {
    switch (quality) {
      case ImageQuality.good:
        return 'Good';
      case ImageQuality.acceptable:
        return 'Acceptable';
      case ImageQuality.poor:
        return 'Poor';
      case ImageQuality.unsuitable:
        return 'Unsuitable';
    }
  }

  static String alertSeverity(AlertSeverity s) {
    switch (s) {
      case AlertSeverity.low:
        return 'Low';
      case AlertSeverity.medium:
        return 'Medium';
      case AlertSeverity.high:
        return 'High';
    }
  }

  static Color alertSeverityColor(AlertSeverity s) {
    switch (s) {
      case AlertSeverity.high:
        return DrainWatchColors.statusInspect;
      case AlertSeverity.medium:
        return DrainWatchColors.statusMonitor;
      case AlertSeverity.low:
        return DrainWatchColors.teal;
    }
  }

  static String alertStatus(AlertStatus s) {
    switch (s) {
      case AlertStatus.open:
        return 'Open';
      case AlertStatus.underReview:
        return 'Under Review';
      case AlertStatus.verified:
        return 'Verified';
      case AlertStatus.resolved:
        return 'Resolved';
      case AlertStatus.dismissed:
        return 'Dismissed';
    }
  }

  static String outcome(VerificationOutcome o) {
    switch (o) {
      case VerificationOutcome.confirmedBlocked:
        return 'Confirmed Blocked';
      case VerificationOutcome.confirmedNeedsCleaning:
        return 'Needs Cleaning';
      case VerificationOutcome.confirmedClear:
        return 'Confirmed Clear';
      case VerificationOutcome.falsePositive:
        return 'False Positive';
      case VerificationOutcome.unableToVerify:
        return 'Unable to Verify';
    }
  }

  static String userRole(UserRole role) {
    switch (role) {
      case UserRole.citizen:
        return 'Community Member';
      case UserRole.verifier:
        return 'Authorized Verifier';
      case UserRole.admin:
        return 'Administrator';
    }
  }
}
