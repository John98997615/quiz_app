import 'package:flutter/material.dart';

class AppLocalizations {
  final Locale locale;

  AppLocalizations(this.locale);

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  // SIMPLIFIÉ - Supprime les getters individuels, utilise un Map simple
  String translate(String key) {
    return _localizedValues[locale.languageCode]?[key] ?? key;
  }

  static final Map<String, Map<String, String>> _localizedValues = {
    'fr': {
      'appTitle': 'Auto-Évaluation',
      'login': 'Connexion',
      'email': 'Adresse email',
      'enterEmail': 'Entrez votre email',
      'loginButton': 'Se connecter',
      'register': 'S\'inscrire',
      'name': 'Nom complet',
      'enterName': 'Entrez votre nom',
      'registerButton': 'Terminer l\'inscription',
      'statistics': 'Mes Statistiques',
      'phases': 'Phases du Quiz',
      'themes': 'Thèmes',
      'quiz': 'Quiz',
      'achievements': 'Mes Récompenses',
      'points': 'Points',
      'questions': 'Questions',
      'correct': 'Correctes',
      'progress': 'Progression',
      'startQuiz': 'Commencer le quiz',
      'nextQuestion': 'Question suivante',
      'submit': 'Soumettre',
      'results': 'Résultats',
      'score': 'Score',
      'time': 'Temps',
      'unlocked': 'Débloqués',
      'locked': 'À débloquer',
      'logout': 'Déconnexion',
    },
    'en': {
      'appTitle': 'Self-Assessment',
      'login': 'Login',
      'email': 'Email address',
      'enterEmail': 'Enter your email',
      'loginButton': 'Sign in',
      'register': 'Register',
      'name': 'Full name',
      'enterName': 'Enter your name',
      'registerButton': 'Complete registration',
      'statistics': 'My Statistics',
      'phases': 'Quiz Phases',
      'themes': 'Themes',
      'quiz': 'Quiz',
      'achievements': 'My Achievements',
      'points': 'Points',
      'questions': 'Questions',
      'correct': 'Correct',
      'progress': 'Progress',
      'startQuiz': 'Start quiz',
      'nextQuestion': 'Next question',
      'submit': 'Submit',
      'results': 'Results',
      'score': 'Score',
      'time': 'Time',
      'unlocked': 'Unlocked',
      'locked': 'Locked',
      'logout': 'Logout',
    },
  };
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => ['fr', 'en'].contains(locale.languageCode);

  @override
  Future<AppLocalizations> load(Locale locale) async {
    return AppLocalizations(locale);
  }

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}
