import 'package:flutter/material.dart';

/// Simple localization support for English and Tamil
class AppLocalizations {
  final Locale locale;

  AppLocalizations(this.locale);

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  static final Map<String, Map<String, String>> _localizedValues = {
    'en': {
      'app_title': 'Siddha Diagnostic App',
      'welcome': 'Welcome',
      'start_diagnosis': 'Start Diagnosis',
      'pulse_analysis': 'Pulse Analysis (Naadi)',
      'history': 'History',
      'settings': 'Settings',
      'language': 'Language',
      'tamil': 'Tamil',
      'english': 'English',
      'disclaimer': 'Disclaimer',
      'disclaimer_text': 'This tool supports Siddha assessment and does not replace a licensed physician.',
      'next': 'Next',
      'previous': 'Previous',
      'submit': 'Submit',
      'results': 'Results',
      'dominant_dosha': 'Dominant Dosha',
      'secondary_dosha': 'Secondary Dosha',
      'imbalance_level': 'Imbalance Level',
      'export_pdf': 'Export PDF',
      'export_csv': 'Export CSV',
      'save': 'Save',
      'cancel': 'Cancel',
      'naadi_disclaimer': 'AI-assisted Naadi interpretation is a decision-support tool and does not replace traditional Siddha clinical expertise.',
    },
    'ta': {
      'app_title': 'சித்த மருத்துவ நோயறிதல் பயன்பாடு',
      'welcome': 'வரவேற்பு',
      'start_diagnosis': 'நோயறிதல் தொடங்க',
      'pulse_analysis': 'நாடி பரிசோதனை',
      'history': 'வரலாறு',
      'settings': 'அமைப்புகள்',
      'language': 'மொழி',
      'tamil': 'தமிழ்',
      'english': 'ஆங்கிலம்',
      'disclaimer': 'விலக்கு அறிக்கை',
      'disclaimer_text': 'இந்த கருவி சித்த மருத்துவ மதிப்பீட்டை ஆதரிக்கிறது மற்றும் உரிமம் பெற்ற மருத்துவரை மாற்றாது.',
      'next': 'அடுத்து',
      'previous': 'முந்தைய',
      'submit': 'சமர்ப்பிக்க',
      'results': 'முடிவுகள்',
      'dominant_dosha': 'முதன்மை தோஷா',
      'secondary_dosha': 'இரண்டாம் நிலை தோஷா',
      'imbalance_level': 'சமநிலைக்கோட்ட நிலை',
      'export_pdf': 'PDF ஏற்றுமதி',
      'export_csv': 'CSV ஏற்றுமதி',
      'save': 'சேமிக்க',
      'cancel': 'ரத்துசெய்',
      'naadi_disclaimer': 'AI-ஆதரவு நாடி விளக்கம் என்பது முடிவு-ஆதரவு கருவியாகும் மற்றும் பாரம்பரிய சித்த மருத்துவ மருத்துவ நிபுணத்துவத்தை மாற்றாது.',
    },
  };

  String translate(String key) {
    return _localizedValues[locale.languageCode]?[key] ?? key;
  }

  String get appTitle => translate('app_title');
  String get welcome => translate('welcome');
  String get startDiagnosis => translate('start_diagnosis');
  String get pulseAnalysis => translate('pulse_analysis');
  String get history => translate('history');
  String get settings => translate('settings');
  String get disclaimer => translate('disclaimer');
  String get disclaimerText => translate('disclaimer_text');
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => ['en', 'ta'].contains(locale.languageCode);

  @override
  Future<AppLocalizations> load(Locale locale) async {
    return AppLocalizations(locale);
  }

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}
