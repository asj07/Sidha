import 'dart:convert';
import 'package:siddha_diagnostic_app/models/diagnostic_result.dart';
import 'package:siddha_diagnostic_app/models/dosha_scores.dart';
import 'package:siddha_diagnostic_app/models/dosha_type.dart';

/// Helper class for manual JSON serialization/deserialization
/// Used until JSON code generation is run (flutter pub run build_runner build)
class DatabaseHelper {
  /// Convert DiagnosticResult to JSON map (for database storage)
  static Map<String, dynamic> resultToJson(DiagnosticResult result) {
    return {
      'id': result.id,
      'timestamp': result.timestamp.toIso8601String(),
      'scores': {
        'vatham': result.scores.vatham,
        'pitham': result.scores.pitham,
        'kapham': result.scores.kapham,
      },
      'dominantDosha': result.dominantDosha.name,
      'secondaryDosha': result.secondaryDosha?.name,
      'imbalanceLevel': result.imbalanceLevel.name,
      'selectedAnswers': result.selectedAnswers,
      'notes': result.notes,
      'naadiData': result.naadiData != null ? naadiDataToJson(result.naadiData!) : null,
    };
  }

  /// Convert JSON map to DiagnosticResult (from database)
  static DiagnosticResult resultFromJson(Map<String, dynamic> json) {
    return DiagnosticResult(
      id: json['id'] as String,
      timestamp: DateTime.parse(json['timestamp'] as String),
      scores: DoshaScores(
        vatham: (json['scores'] as Map)['vatham'] as double,
        pitham: (json['scores'] as Map)['pitham'] as double,
        kapham: (json['scores'] as Map)['kapham'] as double,
      ),
      dominantDosha: DoshaType.values.firstWhere(
        (e) => e.name == json['dominantDosha'],
        orElse: () => DoshaType.balanced,
      ),
      secondaryDosha: json['secondaryDosha'] != null
          ? DoshaType.values.firstWhere(
              (e) => e.name == json['secondaryDosha'],
              orElse: () => DoshaType.balanced,
            )
          : null,
      imbalanceLevel: ImbalanceLevel.values.firstWhere(
        (e) => e.name == json['imbalanceLevel'],
        orElse: () => ImbalanceLevel.normal,
      ),
      selectedAnswers: Map<int, int>.from(json['selectedAnswers'] as Map),
      notes: json['notes'] as String?,
      naadiData: json['naadiData'] != null
          ? naadiDataFromJson(json['naadiData'] as Map<String, dynamic>)
          : null,
    );
  }

  /// Convert NaadiPulseData to JSON map
  static Map<String, dynamic> naadiDataToJson(NaadiPulseData data) {
    return {
      'speed': data.speed.name,
      'rhythm': data.rhythm.name,
      'tension': data.tension.name,
      'temperature': data.temperature.name,
      'wavePattern': data.wavePattern?.name,
      'dominantFinger': data.dominantFinger?.name,
      'observationTime': data.observationTime.toIso8601String(),
      'isFasting': data.isFasting,
      'aiSuggestedScores': data.aiSuggestedScores != null
          ? {
              'vatham': data.aiSuggestedScores!.vatham,
              'pitham': data.aiSuggestedScores!.pitham,
              'kapham': data.aiSuggestedScores!.kapham,
            }
          : null,
      'practitionerConfirmed': data.practitionerConfirmed,
      'practitionerNotes': data.practitionerNotes,
    };
  }

  /// Convert JSON map to NaadiPulseData
  static NaadiPulseData naadiDataFromJson(Map<String, dynamic> json) {
    return NaadiPulseData(
      speed: PulseSpeed.values.firstWhere(
        (e) => e.name == json['speed'],
        orElse: () => PulseSpeed.medium,
      ),
      rhythm: PulseRhythm.values.firstWhere(
        (e) => e.name == json['rhythm'],
        orElse: () => PulseRhythm.regular,
      ),
      tension: PulseTension.values.firstWhere(
        (e) => e.name == json['tension'],
        orElse: () => PulseTension.moderate,
      ),
      temperature: PulseTemperature.values.firstWhere(
        (e) => e.name == json['temperature'],
        orElse: () => PulseTemperature.warm,
      ),
      wavePattern: json['wavePattern'] != null
          ? PulseWavePattern.values.firstWhere(
              (e) => e.name == json['wavePattern'],
              orElse: () => PulseWavePattern.snakeLike,
            )
          : null,
      dominantFinger: json['dominantFinger'] != null
          ? DominantFinger.values.firstWhere(
              (e) => e.name == json['dominantFinger'],
              orElse: () => DominantFinger.middle,
            )
          : null,
      observationTime: DateTime.parse(json['observationTime'] as String),
      isFasting: json['isFasting'] as bool,
      aiSuggestedScores: json['aiSuggestedScores'] != null
          ? DoshaScores(
              vatham: (json['aiSuggestedScores'] as Map)['vatham'] as double,
              pitham: (json['aiSuggestedScores'] as Map)['pitham'] as double,
              kapham: (json['aiSuggestedScores'] as Map)['kapham'] as double,
            )
          : null,
      practitionerConfirmed: json['practitionerConfirmed'] as bool? ?? false,
      practitionerNotes: json['practitionerNotes'] as String?,
    );
  }
}
