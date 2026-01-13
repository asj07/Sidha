enum DoshaType {
  vatham,
  pitham,
  kapham,
  balanced,
}

extension DoshaTypeExtension on DoshaType {
  String get name {
    switch (this) {
      case DoshaType.vatham:
        return 'Vatham';
      case DoshaType.pitham:
        return 'Pitham';
      case DoshaType.kapham:
        return 'Kapham';
      case DoshaType.balanced:
        return 'Balanced';
    }
  }

  String get tamilName {
    switch (this) {
      case DoshaType.vatham:
        return 'வாதம்';
      case DoshaType.pitham:
        return 'பித்தம்';
      case DoshaType.kapham:
        return 'கபம்';
      case DoshaType.balanced:
        return 'சமநிலை';
    }
  }

  String get description {
    switch (this) {
      case DoshaType.vatham:
        return 'Air element - governs movement, nervous system';
      case DoshaType.pitham:
        return 'Fire element - governs metabolism, digestion';
      case DoshaType.kapham:
        return 'Earth+Water elements - governs structure, stability';
      case DoshaType.balanced:
        return 'All three doshas in harmony';
    }
  }
}
