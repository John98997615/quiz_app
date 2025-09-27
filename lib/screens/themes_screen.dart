import 'package:flutter/material.dart';
import 'package:quiz_app/models/phase_model.dart';
import 'package:quiz_app/models/theme_model.dart';
import 'package:quiz_app/screens/quiz_screen.dart';
import 'package:quiz_app/widgets/theme_card.dart';
import 'package:quiz_app/widgets/theme_switch.dart';

class ThemesScreen extends StatelessWidget {
  final Phase phase;

  const ThemesScreen({super.key, required this.phase});

  @override
  Widget build(BuildContext context) {
    final simulatedThemes = [
      ThemeModel(
        id: 1,
        phaseId: phase.id,
        name: 'Les systèmes de numération',
        order: 1,
        answeredQuestions: 0,
        totalQuestions: 2,
      ),
      ThemeModel(
        id: 2,
        phaseId: phase.id,
        name: 'Les boucles',
        order: 2,
        answeredQuestions: 0,
        totalQuestions: 1,
      ),
      ThemeModel(
        id: 3,
        phaseId: phase.id,
        name: 'Les conditions',
        order: 3,
        answeredQuestions: 0,
        totalQuestions: 1,
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text('Thèmes - ${phase.name}'),
        backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
        elevation: 0,
        actions: const [
          AnimatedThemeSwitch(),
        ],
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFE3F2FD), Color(0xFFF3E5F5)],
          ),
        ),
        child: ListView.builder(
          padding: const EdgeInsets.all(20),
          itemCount: simulatedThemes.length,
          itemBuilder: (context, index) {
            final theme = simulatedThemes[index];
            return ThemeCard(
              theme: theme,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => QuizScreen(
                      themeId: theme.id, 
                      themeName: theme.name
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}