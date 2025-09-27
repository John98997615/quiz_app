import 'package:flutter/material.dart';

class LanguageProvider with ChangeNotifier {
  Locale _locale = const Locale('fr');

  Locale get locale => _locale;
  bool get isFrench => _locale.languageCode == 'fr';

  void setLocale(Locale locale) {
    if (!['fr', 'en'].contains(locale.languageCode)) return;
    
    _locale = locale;
    notifyListeners();
    print('🌍 Langue changée: ${_locale.languageCode}'); // Debug
  }

  void toggleLanguage() {
    _locale = _locale.languageCode == 'fr' 
        ? const Locale('en') 
        : const Locale('fr');
    notifyListeners();
    print('🌍 Langue basculée: ${_locale.languageCode}'); // Debug
  }
}