import 'package:flutter/material.dart';

class AppLanguageProvider extends ChangeNotifier {
  Locale _locale = const Locale('en');

  Locale get locale => _locale;

  void setLocale(Locale locale) {
    _locale = locale;
    notifyListeners();
  }

  void toggleLanguage() {
    _locale = _locale.languageCode == 'en' 
        ? const Locale('ta') 
        : const Locale('en');
    notifyListeners();
  }
}
