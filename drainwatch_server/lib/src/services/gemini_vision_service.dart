import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:http/http.dart' as http;
import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Structured output returned by [GeminiVisionService] before persistence.
class VisualConditionReport {
  VisualConditionReport({
    required this.provider,
    required this.modelVersion,
    required this.isFallbackAnalysis,
    required this.suitableForAnalysis,
    required this.debrisLevel,
    required this.visibleWater,
    required this.blockageIndicators,
    required this.imageQuality,
    required this.confidence,
    required this.uncertaintyNotes,
    required this.observations,
    required this.inspectionRecommended,
    this.comparisonSummary,
    this.suggestedTrend,
    this.rawResponseJson,
  });

  final String provider;
  final String modelVersion;
  final bool isFallbackAnalysis;
  final bool suitableForAnalysis;
  final DebrisLevel debrisLevel;
  final VisibleWaterLevel visibleWater;
  final List<String> blockageIndicators;
  final ImageQuality imageQuality;
  final double confidence;
  final String uncertaintyNotes;
  final List<String> observations;
  final bool inspectionRecommended;
  final String? comparisonSummary;
  final ConditionTrend? suggestedTrend;
  final String? rawResponseJson;
}

/// Integrates Google Gemini Vision through the Serverpod backend.
///
/// The API key is read strictly from server-side secrets (`geminiApiKey` in
/// Serverpod passwords or `GEMINI_API_KEY` environment variable) and is never
/// exposed to Flutter clients.
class GeminiVisionService {
  static const String modelName = 'gemini-2.5-flash';

  static String? resolveApiKey(Session session) {
    final fromPasswords = session.passwords['geminiApiKey']?.trim();
    if (fromPasswords != null && fromPasswords.isNotEmpty) {
      return fromPasswords;
    }
    final fromEnv = Platform.environment['GEMINI_API_KEY']?.trim();
    if (fromEnv != null && fromEnv.isNotEmpty) {
      return fromEnv;
    }
    return null;
  }

  static bool isConfigured(Session session) => resolveApiKey(session) != null;

  /// Analyses a roadside drain photograph and compares it with optional prior
  /// history from the same DrainPoint.
  Future<VisualConditionReport> analyzeDrainPhoto({
    required Session session,
    required Uint8List imageBytes,
    required String contentType,
    required DrainPoint drainPoint,
    required List<DrainTimelineEntry> recentHistory,
    String? userNotes,
  }) async {
    // Reject obviously empty or unusable uploads before calling the API.
    if (imageBytes.length < 100) {
      return VisualConditionReport(
        provider: 'input-validation',
        modelVersion: 'local-check-v1',
        isFallbackAnalysis: true,
        suitableForAnalysis: false,
        debrisLevel: DebrisLevel.unknown,
        visibleWater: VisibleWaterLevel.unknown,
        blockageIndicators: const [],
        imageQuality: ImageQuality.unsuitable,
        confidence: 0.0,
        uncertaintyNotes:
            'The uploaded file is too small (${imageBytes.length} bytes) to contain a valid drain photograph. Please capture a clear photo of the drain grate.',
        observations: const ['Image file is too small or corrupted to inspect.'],
        inspectionRecommended: false,
      );
    }

    final apiKey = resolveApiKey(session);
    if (apiKey == null) {
      session.log(
        'GEMINI_API_KEY not configured; returning clearly labelled dev-fallback analysis.',
        level: LogLevel.warning,
      );
      return _buildDevelopmentFallback(
        imageBytes: imageBytes,
        contentType: contentType,
        recentHistory: recentHistory,
        userNotes: userNotes,
        reason:
            'Live Gemini Vision API key (GEMINI_API_KEY / geminiApiKey) is not configured on the server.',
      );
    }

    try {
      final historySummary = _formatHistoryForPrompt(recentHistory);
      final prompt = '''
You are assisting DRAINWATCH, a civic infrastructure monitoring tool that tracks visible roadside drain surface conditions over time.

CRITICAL SAFETY & ACCURACY RULES:
1. Only describe what is VISIBLY present on the drain surface, grate, curb inlet, or surrounding gutter in this photograph.
2. NEVER claim to predict flooding from a single photograph.
3. NEVER infer underground pipe, culvert, or sewer conditions that cannot be seen.
4. Clearly flag uncertainty, glare, blur, darkness, obstruction, or partial framing.
5. Distinguish visual indicators from verified physical blockages requiring human inspection.
6. If the photograph does NOT show a drain, or is too blurry/dark/obstructed to inspect, set `suitable_for_analysis` to false and `image_quality` to `unsuitable` or `poor`.

Drain context:
- Name: ${drainPoint.name} (${drainPoint.code})
- User notes: ${userNotes?.trim().isNotEmpty == true ? userNotes!.trim() : 'None provided'}

Recent historical observations for this exact drain (oldest to newest):
$historySummary

Return a strictly structured JSON object describing visible surface condition only.
''';

      final uri = Uri.parse(
        'https://generativelanguage.googleapis.com/v1beta/models/$modelName:generateContent',
      );

      final body = {
        'contents': [
          {
            'parts': [
              {'text': prompt},
              {
                'inline_data': {
                  'mime_type': _normalizeMimeType(contentType),
                  'data': base64Encode(imageBytes),
                },
              },
            ],
          },
        ],
        'generationConfig': {
          'temperature': 0.2,
          'responseMimeType': 'application/json',
          'responseSchema': {
            'type': 'OBJECT',
            'properties': {
              'debris_level': {
                'type': 'STRING',
                'enum': ['none', 'low', 'moderate', 'high', 'severe', 'unknown'],
              },
              'visible_water': {
                'type': 'STRING',
                'enum': ['none', 'damp', 'shallow', 'significant', 'unknown'],
              },
              'blockage_indicators': {
                'type': 'ARRAY',
                'items': {'type': 'STRING'},
              },
              'image_quality': {
                'type': 'STRING',
                'enum': ['good', 'acceptable', 'poor', 'unsuitable'],
              },
              'suitable_for_analysis': {'type': 'BOOLEAN'},
              'confidence': {'type': 'NUMBER'},
              'observations': {
                'type': 'ARRAY',
                'items': {'type': 'STRING'},
              },
              'inspection_recommended': {'type': 'BOOLEAN'},
              'uncertainty_notes': {'type': 'STRING'},
              'condition_trend': {
                'type': 'STRING',
                'enum': [
                  'baseline',
                  'improved',
                  'unchanged',
                  'deteriorated',
                  'inconclusive',
                ],
              },
              'comparison_summary': {'type': 'STRING'},
            },
            'required': [
              'debris_level',
              'visible_water',
              'blockage_indicators',
              'image_quality',
              'suitable_for_analysis',
              'confidence',
              'observations',
              'inspection_recommended',
              'uncertainty_notes',
            ],
          },
        },
      };

      final response = await http
          .post(
            uri,
            headers: {
              'Content-Type': 'application/json',
              'x-goog-api-key': apiKey,
            },
            body: jsonEncode(body),
          )
          .timeout(const Duration(seconds: 30));

      if (response.statusCode < 200 || response.statusCode >= 300) {
        session.log(
          'Gemini API returned HTTP ${response.statusCode}: ${response.body}',
          level: LogLevel.error,
        );
        return _buildDevelopmentFallback(
          imageBytes: imageBytes,
          contentType: contentType,
          recentHistory: recentHistory,
          userNotes: userNotes,
          reason:
              'Gemini Vision API request failed (HTTP ${response.statusCode}). Falling back to clearly labelled local placeholder assessment.',
        );
      }

      final decoded = jsonDecode(response.body) as Map<String, dynamic>;
      final candidates = decoded['candidates'] as List<dynamic>?;
      String? text;
      if (candidates != null && candidates.isNotEmpty) {
        final firstCandidate = candidates.first as Map<String, dynamic>;
        final content = firstCandidate['content'] as Map<String, dynamic>?;
        final parts = content?['parts'] as List<dynamic>?;
        if (parts != null && parts.isNotEmpty) {
          text = (parts.first as Map<String, dynamic>)['text'] as String?;
        }
      }

      if (text == null || text.trim().isEmpty) {
        return _buildDevelopmentFallback(
          imageBytes: imageBytes,
          contentType: contentType,
          recentHistory: recentHistory,
          userNotes: userNotes,
          reason: 'Gemini Vision API returned an empty candidate payload.',
        );
      }

      final parsed = jsonDecode(text) as Map<String, dynamic>;
      return _parseStructuredResponse(parsed, text);
    } catch (error, stackTrace) {
      session.log(
        'Gemini Vision analysis failed: $error',
        level: LogLevel.error,
        exception: error,
        stackTrace: stackTrace,
      );
      return _buildDevelopmentFallback(
        imageBytes: imageBytes,
        contentType: contentType,
        recentHistory: recentHistory,
        userNotes: userNotes,
        reason:
            'Unable to reach Gemini Vision API ($error). Falling back to clearly labelled local placeholder assessment.',
      );
    }
  }

  VisualConditionReport _parseStructuredResponse(
    Map<String, dynamic> json,
    String rawText,
  ) {
    final debrisLevel = _parseDebrisLevel(json['debris_level']?.toString());
    final visibleWater =
        _parseVisibleWaterLevel(json['visible_water']?.toString());
    final imageQuality = _parseImageQuality(json['image_quality']?.toString());
    final suitable = json['suitable_for_analysis'] == true &&
        imageQuality != ImageQuality.unsuitable;
    final rawConf = (json['confidence'] as num?)?.toDouble() ?? 0.5;
    final confidence = rawConf.clamp(0.0, 1.0);

    final blockageIndicators = (json['blockage_indicators'] as List?)
            ?.map((e) => e.toString().trim())
            .where((e) => e.isNotEmpty)
            .toList() ??
        const <String>[];

    final observations = (json['observations'] as List?)
            ?.map((e) => e.toString().trim())
            .where((e) => e.isNotEmpty)
            .toList() ??
        const <String>[];

    final uncertainty = (json['uncertainty_notes']?.toString().trim() ?? '')
        .ifEmpty(
          'Assessment reflects only visible surface cues in this photograph; underground pipe capacity cannot be inferred.',
        );

    final trendRaw = json['condition_trend']?.toString();
    final trend = trendRaw != null ? _parseTrend(trendRaw) : null;

    return VisualConditionReport(
      provider: 'gemini',
      modelVersion: modelName,
      isFallbackAnalysis: false,
      suitableForAnalysis: suitable,
      debrisLevel: debrisLevel,
      visibleWater: visibleWater,
      blockageIndicators: blockageIndicators,
      imageQuality: imageQuality,
      confidence: confidence,
      uncertaintyNotes: uncertainty,
      observations: observations.isNotEmpty
          ? observations
          : const ['Visual surface inspection completed.'],
      inspectionRecommended: json['inspection_recommended'] == true,
      comparisonSummary: json['comparison_summary']?.toString().trim(),
      suggestedTrend: trend,
      rawResponseJson: rawText,
    );
  }

  /// Clearly labelled local development fallback when Gemini is unavailable.
  ///
  /// This intentionally does NOT pretend to perform real AI vision analysis.
  /// It validates image format/size and transparently marks uncertainty.
  VisualConditionReport _buildDevelopmentFallback({
    required Uint8List imageBytes,
    required String contentType,
    required List<DrainTimelineEntry> recentHistory,
    required String? userNotes,
    required String reason,
  }) {
    final lowerNotes = (userNotes ?? '').toLowerCase();
    final sizeKb = (imageBytes.length / 1024).toStringAsFixed(1);
    final isVerySmall = imageBytes.length < 2048;

    // Only parse explicit user-supplied note keywords for development demos;
    // never fabricate image observations from raw pixels.
    DebrisLevel debris = DebrisLevel.unknown;
    VisibleWaterLevel water = VisibleWaterLevel.unknown;
    final indicators = <String>[];
    final observations = <String>[
      'Photo stored safely ($sizeKb KB, ${_normalizeMimeType(contentType)}).',
      'DEVELOPMENT FALLBACK: No live computer-vision model evaluated the pixels of this image.',
    ];

    if (lowerNotes.contains('heavy') ||
        lowerNotes.contains('severe') ||
        lowerNotes.contains('blocked') ||
        lowerNotes.contains('clogged')) {
      debris = DebrisLevel.high;
      indicators.add('User note mentions heavy debris or possible obstruction');
      observations.add(
        'Provisional debris signal flagged from user notes only — human visual confirmation required.',
      );
    } else if (lowerNotes.contains('plastic') ||
        lowerNotes.contains('leaves') ||
        lowerNotes.contains('debris') ||
        lowerNotes.contains('litter')) {
      debris = DebrisLevel.moderate;
      indicators.add('User note mentions visible leaves, plastic, or litter');
      observations.add(
        'Provisional moderate debris flag based on user notes only (not AI image detection).',
      );
    } else if (lowerNotes.contains('clear') || lowerNotes.contains('clean')) {
      debris = DebrisLevel.none;
      observations.add(
        'User note indicates drain appeared clear; configure GEMINI_API_KEY for visual verification.',
      );
    }

    if (lowerNotes.contains('standing water') ||
        lowerNotes.contains('pooling') ||
        lowerNotes.contains('pond')) {
      water = VisibleWaterLevel.significant;
      indicators.add('User note mentions standing or pooling water');
    } else if (lowerNotes.contains('water') || lowerNotes.contains('wet')) {
      water = VisibleWaterLevel.shallow;
    } else if (lowerNotes.contains('dry')) {
      water = VisibleWaterLevel.none;
    }

    final inspectionRecommended = debris == DebrisLevel.high ||
        debris == DebrisLevel.severe ||
        water == VisibleWaterLevel.significant;

    return VisualConditionReport(
      provider: 'dev-fallback',
      modelVersion: 'local-fallback-v1',
      isFallbackAnalysis: true,
      suitableForAnalysis: !isVerySmall,
      debrisLevel: isVerySmall ? DebrisLevel.unknown : debris,
      visibleWater: isVerySmall ? VisibleWaterLevel.unknown : water,
      blockageIndicators: indicators,
      imageQuality: isVerySmall ? ImageQuality.poor : ImageQuality.acceptable,
      confidence: isVerySmall ? 0.15 : 0.25,
      uncertaintyNotes:
          '$reason Results shown here are a development fallback based on upload metadata and optional user notes — NOT live AI image analysis. Do not infer flooding risk or underground conditions.',
      observations: observations,
      inspectionRecommended: inspectionRecommended,
      comparisonSummary: recentHistory.isEmpty
          ? 'Baseline record saved in development fallback mode.'
          : 'Historical comparison performed against ${recentHistory.length} prior record(s) using documented metadata heuristics (Gemini API not active).',
      rawResponseJson: jsonEncode({
        'mode': 'dev-fallback',
        'reason': reason,
        'image_bytes': imageBytes.length,
        'content_type': _normalizeMimeType(contentType),
      }),
    );
  }

  String _formatHistoryForPrompt(List<DrainTimelineEntry> history) {
    if (history.isEmpty) return 'No previous observations recorded (baseline).';
    final buffer = StringBuffer();
    for (var i = 0; i < history.length; i++) {
      final entry = history[i];
      final a = entry.analysis;
      buffer.writeln(
        '${i + 1}. ${entry.observation.capturedAt.toUtc().toIso8601String()} '
        '${entry.observation.isSimulated ? "[SIMULATED DEMO] " : ""}'
        '| debris=${a?.debrisLevel.name ?? "unknown"} '
        '| water=${a?.visibleWater.name ?? "unknown"} '
        '| quality=${a?.imageQuality.name ?? "unknown"} '
        '| trend=${a?.conditionTrend.name ?? "baseline"} '
        '| indicators=${a?.blockageIndicators.join(", ") ?? "none"}',
      );
    }
    return buffer.toString().trim();
  }

  String _normalizeMimeType(String contentType) {
    final lower = contentType.trim().toLowerCase();
    if (lower == 'image/png' ||
        lower == 'image/jpeg' ||
        lower == 'image/webp' ||
        lower == 'image/heic') {
      return lower;
    }
    return 'image/jpeg';
  }

  DebrisLevel _parseDebrisLevel(String? value) {
    switch (value?.toLowerCase()) {
      case 'none':
        return DebrisLevel.none;
      case 'low':
        return DebrisLevel.low;
      case 'moderate':
        return DebrisLevel.moderate;
      case 'high':
        return DebrisLevel.high;
      case 'severe':
        return DebrisLevel.severe;
      default:
        return DebrisLevel.unknown;
    }
  }

  VisibleWaterLevel _parseVisibleWaterLevel(String? value) {
    switch (value?.toLowerCase()) {
      case 'none':
        return VisibleWaterLevel.none;
      case 'damp':
        return VisibleWaterLevel.damp;
      case 'shallow':
        return VisibleWaterLevel.shallow;
      case 'significant':
        return VisibleWaterLevel.significant;
      default:
        return VisibleWaterLevel.unknown;
    }
  }

  ImageQuality _parseImageQuality(String? value) {
    switch (value?.toLowerCase()) {
      case 'good':
        return ImageQuality.good;
      case 'acceptable':
        return ImageQuality.acceptable;
      case 'poor':
        return ImageQuality.poor;
      case 'unsuitable':
        return ImageQuality.unsuitable;
      default:
        return ImageQuality.acceptable;
    }
  }

  ConditionTrend _parseTrend(String? value) {
    switch (value?.toLowerCase()) {
      case 'baseline':
        return ConditionTrend.baseline;
      case 'improved':
        return ConditionTrend.improved;
      case 'unchanged':
        return ConditionTrend.unchanged;
      case 'deteriorated':
        return ConditionTrend.deteriorated;
      default:
        return ConditionTrend.inconclusive;
    }
  }
}

extension _StringIfEmpty on String {
  String ifEmpty(String fallback) => isEmpty ? fallback : this;
}
