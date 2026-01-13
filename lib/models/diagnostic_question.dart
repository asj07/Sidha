import 'package:json_annotation/json_annotation.dart';
import 'package:siddha_diagnostic_app/models/dosha_type.dart';

part 'diagnostic_question.g.dart';

enum QuestionCategory {
  bodyConstitution,
  pulseCharacteristics,
  skinTexture,
  eyeFeatures,
  appetite,
  digestion,
  sleepPattern,
  emotionalTraits,
  climateSensitivity,
  lifestyleHabits,
}

@JsonSerializable()
class DiagnosticQuestion {
  final int id;
  final QuestionCategory category;
  final String questionEn;
  final String questionTa;
  final List<QuestionOption> options;

  DiagnosticQuestion({
    required this.id,
    required this.category,
    required this.questionEn,
    required this.questionTa,
    required this.options,
  });

  factory DiagnosticQuestion.fromJson(Map<String, dynamic> json) => _$DiagnosticQuestionFromJson(json);
  Map<String, dynamic> toJson() => _$DiagnosticQuestionToJson(this);
}

@JsonSerializable()
class QuestionOption {
  final String optionEn;
  final String optionTa;
  final DoshaWeights weights;

  QuestionOption({
    required this.optionEn,
    required this.optionTa,
    required this.weights,
  });

  factory QuestionOption.fromJson(Map<String, dynamic> json) => _$QuestionOptionFromJson(json);
  Map<String, dynamic> toJson() => _$QuestionOptionToJson(this);
}

@JsonSerializable()
class DoshaWeights {
  final double vatham;
  final double pitham;
  final double kapham;

  DoshaWeights({
    required this.vatham,
    required this.pitham,
    required this.kapham,
  });

  factory DoshaWeights.fromJson(Map<String, dynamic> json) => _$DoshaWeightsFromJson(json);
  Map<String, dynamic> toJson() => _$DoshaWeightsToJson(this);
}
