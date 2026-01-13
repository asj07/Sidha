import 'package:json_annotation/json_annotation.dart';
import 'package:siddha_diagnostic_app/models/dosha_type.dart';

part 'dosha_scores.g.dart';

@JsonSerializable()
class DoshaScores {
  final double vatham;
  final double pitham;
  final double kapham;

  DoshaScores({
    required this.vatham,
    required this.pitham,
    required this.kapham,
  });

  // Get normalized scores (0-100)
  DoshaScores get normalized {
    final total = vatham + pitham + kapham;
    if (total == 0) {
      return DoshaScores(vatham: 0, pitham: 0, kapham: 0);
    }
    return DoshaScores(
      vatham: (vatham / total) * 100,
      pitham: (pitham / total) * 100,
      kapham: (kapham / total) * 100,
    );
  }

  // Get dominant dosha
  DoshaType get dominantDosha {
    final normalized = this.normalized;
    if (normalized.vatham > normalized.pitham && normalized.vatham > normalized.kapham) {
      return DoshaType.vatham;
    } else if (normalized.pitham > normalized.kapham) {
      return DoshaType.pitham;
    } else if (normalized.kapham > normalized.vatham && normalized.kapham > normalized.pitham) {
      return DoshaType.kapham;
    }
    return DoshaType.balanced;
  }

  // Get imbalance level
  ImbalanceLevel get imbalanceLevel {
    final normalized = this.normalized;
    final max = normalized.vatham > normalized.pitham
        ? (normalized.vatham > normalized.kapham ? normalized.vatham : normalized.kapham)
        : (normalized.pitham > normalized.kapham ? normalized.pitham : normalized.kapham);
    
    if (max >= 70) return ImbalanceLevel.severe;
    if (max >= 55) return ImbalanceLevel.moderate;
    if (max >= 45) return ImbalanceLevel.mild;
    return ImbalanceLevel.normal;
  }

  // Get secondary dosha
  DoshaType? get secondaryDosha {
    final normalized = this.normalized;
    final dominant = dominantDosha;
    
    if (dominant == DoshaType.balanced) return null;
    
    final scores = [
      if (dominant != DoshaType.vatham) (DoshaType.vatham, normalized.vatham),
      if (dominant != DoshaType.pitham) (DoshaType.pitham, normalized.pitham),
      if (dominant != DoshaType.kapham) (DoshaType.kapham, normalized.kapham),
    ];
    
    scores.sort((a, b) => b.$2.compareTo(a.$2));
    return scores.isNotEmpty ? scores.first.$1 : null;
  }

  factory DoshaScores.fromJson(Map<String, dynamic> json) => _$DoshaScoresFromJson(json);
  Map<String, dynamic> toJson() => _$DoshaScoresToJson(this);
}

enum ImbalanceLevel {
  normal,
  mild,
  moderate,
  severe,
}

extension ImbalanceLevelExtension on ImbalanceLevel {
  String get name {
    switch (this) {
      case ImbalanceLevel.normal:
        return 'Normal';
      case ImbalanceLevel.mild:
        return 'Mild Imbalance';
      case ImbalanceLevel.moderate:
        return 'Moderate Imbalance';
      case ImbalanceLevel.severe:
        return 'Severe Imbalance';
    }
  }

  String get tamilName {
    switch (this) {
      case ImbalanceLevel.normal:
        return 'இயல்பான';
      case ImbalanceLevel.mild:
        return 'சிறிய சமநிலைக்கோட்டம்';
      case ImbalanceLevel.moderate:
        return 'மிதமான சமநிலைக்கோட்டம்';
      case ImbalanceLevel.severe:
        return 'கடுமையான சமநிலைக்கோட்டம்';
    }
  }
}
