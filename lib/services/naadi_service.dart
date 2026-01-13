import 'package:siddha_diagnostic_app/models/diagnostic_result.dart';
import 'package:siddha_diagnostic_app/models/diagnostic_question.dart';
import 'package:siddha_diagnostic_app/models/dosha_scores.dart';
import 'package:siddha_diagnostic_app/models/dosha_type.dart';

/// Naadi (Pulse) Interpretation Service
/// Rule-based pulse analysis aligned with classical Siddha texts
/// Future-ready for AI augmentation (currently rule-based only)
class NaadiService {
  /// Rule matrix for pulse interpretation
  /// Based on classical Siddha Naadi Pariksha principles
  static const Map<PulseSpeed, DoshaWeights> _speedWeights = {
    PulseSpeed.slow: DoshaWeights(vatham: 1.0, pitham: 2.0, kapham: 8.0),
    PulseSpeed.medium: DoshaWeights(vatham: 2.0, pitham: 8.0, kapham: 2.0),
    PulseSpeed.fast: DoshaWeights(vatham: 8.0, pitham: 3.0, kapham: 1.0),
  };

  static const Map<PulseRhythm, DoshaWeights> _rhythmWeights = {
    PulseRhythm.regular: DoshaWeights(vatham: 1.0, pitham: 3.0, kapham: 7.0),
    PulseRhythm.irregular: DoshaWeights(vatham: 9.0, pitham: 1.0, kapham: 0.0),
    PulseRhythm.bounding: DoshaWeights(vatham: 2.0, pitham: 8.0, kapham: 1.0),
  };

  static const Map<PulseTension, DoshaWeights> _tensionWeights = {
    PulseTension.soft: DoshaWeights(vatham: 2.0, pitham: 1.0, kapham: 8.0),
    PulseTension.moderate: DoshaWeights(vatham: 3.0, pitham: 5.0, kapham: 4.0),
    PulseTension.hard: DoshaWeights(vatham: 5.0, pitham: 7.0, kapham: 1.0),
  };

  static const Map<PulseTemperature, DoshaWeights> _temperatureWeights = {
    PulseTemperature.cool: DoshaWeights(vatham: 7.0, pitham: 1.0, kapham: 4.0),
    PulseTemperature.warm: DoshaWeights(vatham: 2.0, pitham: 8.0, kapham: 2.0),
    PulseTemperature.hot: DoshaWeights(vatham: 1.0, pitham: 9.0, kapham: 0.0),
  };

  static const Map<PulseWavePattern, DoshaWeights> _wavePatternWeights = {
    PulseWavePattern.snakeLike: DoshaWeights(vatham: 8.0, pitham: 2.0, kapham: 1.0),
    PulseWavePattern.frogLike: DoshaWeights(vatham: 2.0, pitham: 8.0, kapham: 2.0),
    PulseWavePattern.swanLike: DoshaWeights(vatham: 1.0, pitham: 2.0, kapham: 8.0),
  };

  /// Interpret pulse data and calculate Dosha scores
  /// Returns AI-suggested scores (rule-based, explainable)
  DoshaScores interpretPulse(NaadiPulseData pulseData) {
    double vathamTotal = 0.0;
    double pithamTotal = 0.0;
    double kaphamTotal = 0.0;

    // Speed contribution
    final speedWeights = _speedWeights[pulseData.speed]!;
    vathamTotal += speedWeights.vatham;
    pithamTotal += speedWeights.pitham;
    kaphamTotal += speedWeights.kapham;

    // Rhythm contribution
    final rhythmWeights = _rhythmWeights[pulseData.rhythm]!;
    vathamTotal += rhythmWeights.vatham;
    pithamTotal += rhythmWeights.pitham;
    kaphamTotal += rhythmWeights.kapham;

    // Tension contribution
    final tensionWeights = _tensionWeights[pulseData.tension]!;
    vathamTotal += tensionWeights.vatham;
    pithamTotal += tensionWeights.pitham;
    kaphamTotal += tensionWeights.kapham;

    // Temperature contribution
    final tempWeights = _temperatureWeights[pulseData.temperature]!;
    vathamTotal += tempWeights.vatham;
    pithamTotal += tempWeights.pitham;
    kaphamTotal += tempWeights.kapham;

    // Wave pattern contribution (if provided)
    if (pulseData.wavePattern != null) {
      final waveWeights = _wavePatternWeights[pulseData.wavePattern]!;
      vathamTotal += waveWeights.vatham;
      pithamTotal += waveWeights.pitham;
      kaphamTotal += waveWeights.kapham;
    }

    return DoshaScores(
      vatham: vathamTotal,
      pitham: pithamTotal,
      kapham: kaphamTotal,
    );
  }

  /// Get explanation for pulse interpretation
  /// Explainable AI layer - shows reasoning
  String getInterpretationExplanation(NaadiPulseData pulseData, DoshaScores scores) {
    final normalized = scores.normalized;
    final dominant = normalized.dominantDosha;
    
    final characteristics = <String>[];
    
    // Analyze which characteristics align with dominant dosha
    if (pulseData.speed == PulseSpeed.fast && dominant == DoshaType.vatham) {
      characteristics.add('Fast pulse speed aligns with Vatham');
    } else if (pulseData.speed == PulseSpeed.medium && dominant == DoshaType.pitham) {
      characteristics.add('Medium pulse speed aligns with Pitham');
    } else if (pulseData.speed == PulseSpeed.slow && dominant == DoshaType.kapham) {
      characteristics.add('Slow pulse speed aligns with Kapham');
    }
    
    if (pulseData.rhythm == PulseRhythm.irregular && dominant == DoshaType.vatham) {
      characteristics.add('Irregular rhythm aligns with Vatham');
    } else if (pulseData.rhythm == PulseRhythm.bounding && dominant == DoshaType.pitham) {
      characteristics.add('Bounding rhythm aligns with Pitham');
    }
    
    if (pulseData.temperature == PulseTemperature.hot && dominant == DoshaType.pitham) {
      characteristics.add('Hot temperature aligns with Pitham');
    } else if (pulseData.temperature == PulseTemperature.cool && dominant == DoshaType.vatham) {
      characteristics.add('Cool temperature aligns with Vatham');
    }

    final alignmentCount = characteristics.length;
    final totalCharacteristics = 4 + (pulseData.wavePattern != null ? 1 : 0);
    
    return 'This interpretation suggests ${dominant.name} dominance because $alignmentCount/$totalCharacteristics pulse characteristics align with ${dominant.name} principles. '
           '${characteristics.isNotEmpty ? characteristics.join('. ') : ''}';
  }

  /// Validate pulse data completeness
  bool validatePulseData(NaadiPulseData pulseData) {
    // Minimum required fields
    return true; // All required fields are non-nullable in the model
  }

  /// Future: AI augmentation hook (currently disabled)
  /// This method is reserved for future ML model integration
  DoshaScores? aiAugmentedInterpretation(NaadiPulseData pulseData) {
    // Feature flag: AI augmentation disabled by default
    const aiEnabled = false;
    
    if (!aiEnabled) {
      return null;
    }
    
    // Placeholder for future ML model integration
    // Would analyze complex pattern combinations
    // Would detect historical trends
    // Would flag contradictory inputs
    return null;
  }
}
