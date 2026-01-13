import 'package:siddha_diagnostic_app/models/diagnostic_question.dart';
import 'package:siddha_diagnostic_app/models/diagnostic_result.dart';
import 'package:siddha_diagnostic_app/models/dosha_scores.dart';
import 'package:siddha_diagnostic_app/models/dosha_type.dart';
import 'package:uuid/uuid.dart';

/// Diagnostic Service - Core algorithm for Vatham-Pitham-Kapham analysis
/// Implements rule-based weighted scoring system from classical Siddha texts
class DiagnosticService {
  final _uuid = const Uuid();

  /// Get all diagnostic questions
  List<DiagnosticQuestion> getDiagnosticQuestions() {
    // Comprehensive question set covering all categories
    return [
      // Body Constitution
      DiagnosticQuestion(
        id: 1,
        category: QuestionCategory.bodyConstitution,
        questionEn: 'What is your body frame?',
        questionTa: 'உங்கள் உடல் கட்டமைப்பு என்ன?',
        options: [
          QuestionOption(
            optionEn: 'Thin, light build',
            optionTa: 'மெல்லிய, இலகுவான கட்டமைப்பு',
            weights: DoshaWeights(vatham: 8.0, pitham: 2.0, kapham: 0.0),
          ),
          QuestionOption(
            optionEn: 'Medium, well-proportioned',
            optionTa: 'நடுத்தர, சீரான கட்டமைப்பு',
            weights: DoshaWeights(vatham: 3.0, pitham: 4.0, kapham: 3.0),
          ),
          QuestionOption(
            optionEn: 'Large, heavy build',
            optionTa: 'பெரிய, கனமான கட்டமைப்பு',
            weights: DoshaWeights(vatham: 0.0, pitham: 2.0, kapham: 8.0),
          ),
        ],
      ),
      
      // Pulse Characteristics
      DiagnosticQuestion(
        id: 2,
        category: QuestionCategory.pulseCharacteristics,
        questionEn: 'Your pulse rate is typically?',
        questionTa: 'உங்கள் நாடித் துடிப்பு பொதுவாக?',
        options: [
          QuestionOption(
            optionEn: 'Fast, irregular',
            optionTa: 'வேகமான, ஒழுங்கற்ற',
            weights: DoshaWeights(vatham: 9.0, pitham: 1.0, kapham: 0.0),
          ),
          QuestionOption(
            optionEn: 'Medium, sharp',
            optionTa: 'நடுத்தர, கூர்மையான',
            weights: DoshaWeights(vatham: 1.0, pitham: 8.0, kapham: 1.0),
          ),
          QuestionOption(
            optionEn: 'Slow, steady',
            optionTa: 'மெதுவான, நிலையான',
            weights: DoshaWeights(vatham: 0.0, pitham: 1.0, kapham: 9.0),
          ),
        ],
      ),
      
      // Skin Texture
      DiagnosticQuestion(
        id: 3,
        category: QuestionCategory.skinTexture,
        questionEn: 'How would you describe your skin?',
        questionTa: 'உங்கள் தோல் எவ்வாறு உள்ளது?',
        options: [
          QuestionOption(
            optionEn: 'Dry, rough, cool',
            optionTa: 'உலர், கரடுமுரடான, குளிர்ச்சியான',
            weights: DoshaWeights(vatham: 8.0, pitham: 1.0, kapham: 1.0),
          ),
          QuestionOption(
            optionEn: 'Oily, warm, sensitive',
            optionTa: 'எண்ணெய்தன்மையுள்ள, சூடான, உணர்திறன் மிக்க',
            weights: DoshaWeights(vatham: 1.0, pitham: 9.0, kapham: 0.0),
          ),
          QuestionOption(
            optionEn: 'Smooth, thick, cool',
            optionTa: 'மென்மையான, தடித்த, குளிர்ச்சியான',
            weights: DoshaWeights(vatham: 1.0, pitham: 0.0, kapham: 9.0),
          ),
        ],
      ),
      
      // Eye Features
      DiagnosticQuestion(
        id: 4,
        category: QuestionCategory.eyeFeatures,
        questionEn: 'Your eyes are typically?',
        questionTa: 'உங்கள் கண்கள் பொதுவாக?',
        options: [
          QuestionOption(
            optionEn: 'Small, active, dry',
            optionTa: 'சிறிய, இயக்கமுள்ள, உலர்ந்த',
            weights: DoshaWeights(vatham: 8.0, pitham: 1.0, kapham: 1.0),
          ),
          QuestionOption(
            optionEn: 'Medium, sharp, sensitive to light',
            optionTa: 'நடுத்தர, கூர்மையான, ஒளிக்கு உணர்திறன்',
            weights: DoshaWeights(vatham: 1.0, pitham: 8.0, kapham: 1.0),
          ),
          QuestionOption(
            optionEn: 'Large, calm, well-lubricated',
            optionTa: 'பெரிய, அமைதியான, நன்கு கழுவப்பட்ட',
            weights: DoshaWeights(vatham: 1.0, pitham: 1.0, kapham: 8.0),
          ),
        ],
      ),
      
      // Appetite
      DiagnosticQuestion(
        id: 5,
        category: QuestionCategory.appetite,
        questionEn: 'Your appetite is?',
        questionTa: 'உங்கள் பசி?',
        options: [
          QuestionOption(
            optionEn: 'Irregular, sometimes strong',
            optionTa: 'ஒழுங்கற்ற, சில நேரங்களில் வலுவான',
            weights: DoshaWeights(vatham: 8.0, pitham: 1.0, kapham: 1.0),
          ),
          QuestionOption(
            optionEn: 'Strong, cannot skip meals',
            optionTa: 'வலுவான, உணவைத் தவிர்க்க முடியாது',
            weights: DoshaWeights(vatham: 1.0, pitham: 9.0, kapham: 0.0),
          ),
          QuestionOption(
            optionEn: 'Steady, moderate',
            optionTa: 'நிலையான, மிதமான',
            weights: DoshaWeights(vatham: 1.0, pitham: 1.0, kapham: 8.0),
          ),
        ],
      ),
      
      // Digestion
      DiagnosticQuestion(
        id: 6,
        category: QuestionCategory.digestion,
        questionEn: 'Your digestion is?',
        questionTa: 'உங்கள் செரிமானம்?',
        options: [
          QuestionOption(
            optionEn: 'Variable, prone to gas',
            optionTa: 'மாறுபடும், வாயு ஏற்படக்கூடிய',
            weights: DoshaWeights(vatham: 8.0, pitham: 1.0, kapham: 1.0),
          ),
          QuestionOption(
            optionEn: 'Fast, strong, sometimes acidic',
            optionTa: 'வேகமான, வலுவான, சில நேரங்களில் அமிலத்தன்மை',
            weights: DoshaWeights(vatham: 1.0, pitham: 9.0, kapham: 0.0),
          ),
          QuestionOption(
            optionEn: 'Slow, steady',
            optionTa: 'மெதுவான, நிலையான',
            weights: DoshaWeights(vatham: 1.0, pitham: 1.0, kapham: 8.0),
          ),
        ],
      ),
      
      // Sleep Pattern
      DiagnosticQuestion(
        id: 7,
        category: QuestionCategory.sleepPattern,
        questionEn: 'Your sleep pattern is?',
        questionTa: 'உங்கள் தூக்கம் முறை?',
        options: [
          QuestionOption(
            optionEn: 'Light, easily disturbed',
            optionTa: 'இலகுவான, எளிதில் தடுக்கப்படும்',
            weights: DoshaWeights(vatham: 9.0, pitham: 0.0, kapham: 1.0),
          ),
          QuestionOption(
            optionEn: 'Moderate, sometimes interrupted',
            optionTa: 'மிதமான, சில நேரங்களில் தடுக்கப்படும்',
            weights: DoshaWeights(vatham: 1.0, pitham: 8.0, kapham: 1.0),
          ),
          QuestionOption(
            optionEn: 'Deep, long, heavy',
            optionTa: 'ஆழமான, நீண்ட, கனமான',
            weights: DoshaWeights(vatham: 0.0, pitham: 1.0, kapham: 9.0),
          ),
        ],
      ),
      
      // Emotional Traits
      DiagnosticQuestion(
        id: 8,
        category: QuestionCategory.emotionalTraits,
        questionEn: 'Your emotional nature is?',
        questionTa: 'உங்கள் உணர்வு இயல்பு?',
        options: [
          QuestionOption(
            optionEn: 'Anxious, creative, changeable',
            optionTa: 'கவலைக்குரிய, படைப்பாற்றலுள்ள, மாறக்கூடிய',
            weights: DoshaWeights(vatham: 8.0, pitham: 1.0, kapham: 1.0),
          ),
          QuestionOption(
            optionEn: 'Intense, focused, sometimes angry',
            optionTa: 'தீவிரமான, கவனம் செலுத்தும், சில நேரங்களில் கோபமான',
            weights: DoshaWeights(vatham: 1.0, pitham: 8.0, kapham: 1.0),
          ),
          QuestionOption(
            optionEn: 'Calm, stable, sometimes sluggish',
            optionTa: 'அமைதியான, நிலையான, சில நேரங்களில் சோர்வான',
            weights: DoshaWeights(vatham: 1.0, pitham: 1.0, kapham: 8.0),
          ),
        ],
      ),
      
      // Climate Sensitivity
      DiagnosticQuestion(
        id: 9,
        category: QuestionCategory.climateSensitivity,
        questionEn: 'You are most sensitive to?',
        questionTa: 'நீங்கள் மிகவும் உணர்திறன் கொண்டவர்?',
        options: [
          QuestionOption(
            optionEn: 'Cold, dry weather',
            optionTa: 'குளிர், உலர்ந்த வானிலை',
            weights: DoshaWeights(vatham: 8.0, pitham: 1.0, kapham: 1.0),
          ),
          QuestionOption(
            optionEn: 'Hot weather',
            optionTa: 'சூடான வானிலை',
            weights: DoshaWeights(vatham: 1.0, pitham: 9.0, kapham: 0.0),
          ),
          QuestionOption(
            optionEn: 'Cold, damp weather',
            optionTa: 'குளிர், ஈரமான வானிலை',
            weights: DoshaWeights(vatham: 1.0, pitham: 0.0, kapham: 9.0),
          ),
        ],
      ),
      
      // Lifestyle Habits
      DiagnosticQuestion(
        id: 10,
        category: QuestionCategory.lifestyleHabits,
        questionEn: 'Your activity level is typically?',
        questionTa: 'உங்கள் செயல்பாட்டு நிலை பொதுவாக?',
        options: [
          QuestionOption(
            optionEn: 'Very active, restless',
            optionTa: 'மிகவும் சுறுசுறுப்பான, அமைதியற்ற',
            weights: DoshaWeights(vatham: 9.0, pitham: 1.0, kapham: 0.0),
          ),
          QuestionOption(
            optionEn: 'Moderately active, focused',
            optionTa: 'மிதமான சுறுசுறுப்பான, கவனம் செலுத்தும்',
            weights: DoshaWeights(vatham: 1.0, pitham: 8.0, kapham: 1.0),
          ),
          QuestionOption(
            optionEn: 'Calm, prefer routine',
            optionTa: 'அமைதியான, வழக்கத்திற்கு வரவேற்பு',
            weights: DoshaWeights(vatham: 0.0, pitham: 1.0, kapham: 9.0),
          ),
        ],
      ),
    ];
  }

  /// Calculate Dosha scores from selected answers
  DoshaScores calculateDoshaScores(
    List<DiagnosticQuestion> questions,
    Map<int, int> selectedAnswers,
  ) {
    double vathamTotal = 0.0;
    double pithamTotal = 0.0;
    double kaphamTotal = 0.0;

    for (final question in questions) {
      final selectedOptionIndex = selectedAnswers[question.id];
      if (selectedOptionIndex != null && selectedOptionIndex < question.options.length) {
        final selectedOption = question.options[selectedOptionIndex];
        vathamTotal += selectedOption.weights.vatham;
        pithamTotal += selectedOption.weights.pitham;
        kaphamTotal += selectedOption.weights.kapham;
      }
    }

    return DoshaScores(
      vatham: vathamTotal,
      pitham: pithamTotal,
      kapham: kaphamTotal,
    );
  }

  /// Generate diagnostic result
  DiagnosticResult generateResult({
    required Map<int, int> selectedAnswers,
    String? notes,
    NaadiPulseData? naadiData,
  }) {
    final questions = getDiagnosticQuestions();
    final scores = calculateDoshaScores(questions, selectedAnswers);
    final normalized = scores.normalized;

    return DiagnosticResult(
      id: _uuid.v4(),
      timestamp: DateTime.now(),
      scores: normalized,
      dominantDosha: normalized.dominantDosha,
      secondaryDosha: normalized.secondaryDosha,
      imbalanceLevel: normalized.imbalanceLevel,
      selectedAnswers: selectedAnswers,
      notes: notes,
      naadiData: naadiData,
    );
  }
}
