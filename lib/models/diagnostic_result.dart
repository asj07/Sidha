import 'package:json_annotation/json_annotation.dart';
import 'package:siddha_diagnostic_app/models/dosha_scores.dart';
import 'package:siddha_diagnostic_app/models/dosha_type.dart';

part 'diagnostic_result.g.dart';

@JsonSerializable()
class DiagnosticResult {
  final String id;
  final DateTime timestamp;
  final DoshaScores scores;
  final DoshaType dominantDosha;
  final DoshaType? secondaryDosha;
  final ImbalanceLevel imbalanceLevel;
  final Map<int, int> selectedAnswers; // questionId -> optionIndex
  final String? notes;
  final NaadiPulseData? naadiData;

  DiagnosticResult({
    required this.id,
    required this.timestamp,
    required this.scores,
    required this.dominantDosha,
    this.secondaryDosha,
    required this.imbalanceLevel,
    required this.selectedAnswers,
    this.notes,
    this.naadiData,
  });

  factory DiagnosticResult.fromJson(Map<String, dynamic> json) => _$DiagnosticResultFromJson(json);
  Map<String, dynamic> toJson() => _$DiagnosticResultToJson(this);
}

@JsonSerializable()
class NaadiPulseData {
  final PulseSpeed speed;
  final PulseRhythm rhythm;
  final PulseTension tension;
  final PulseTemperature temperature;
  final PulseWavePattern? wavePattern;
  final DominantFinger? dominantFinger;
  final DateTime observationTime;
  final bool isFasting;
  final DoshaScores? aiSuggestedScores;
  final bool practitionerConfirmed;
  final String? practitionerNotes;

  NaadiPulseData({
    required this.speed,
    required this.rhythm,
    required this.tension,
    required this.temperature,
    this.wavePattern,
    this.dominantFinger,
    required this.observationTime,
    required this.isFasting,
    this.aiSuggestedScores,
    this.practitionerConfirmed = false,
    this.practitionerNotes,
  });

  factory NaadiPulseData.fromJson(Map<String, dynamic> json) => _$NaadiPulseDataFromJson(json);
  Map<String, dynamic> toJson() => _$NaadiPulseDataToJson(this);
}

enum PulseSpeed { slow, medium, fast }
enum PulseRhythm { regular, irregular, bounding }
enum PulseTension { soft, moderate, hard }
enum PulseTemperature { cool, warm, hot }
enum PulseWavePattern { snakeLike, frogLike, swanLike }
enum DominantFinger { index, middle, ring }
