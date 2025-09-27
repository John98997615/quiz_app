import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:quiz_app/models/phase_model.dart';
import 'package:quiz_app/providers/quiz_provider.dart';
import 'package:quiz_app/screens/themes_screen.dart';
import 'package:quiz_app/widgets/animated_phase_card.dart';
import 'package:quiz_app/widgets/theme_switch.dart';

class PhasesScreen extends StatefulWidget {
  const PhasesScreen({super.key});

  @override
  State<PhasesScreen> createState() => _PhasesScreenState();
}

class _PhasesScreenState extends State<PhasesScreen> {
  @override
  void initState() {
    super.initState();
    _loadPhases();
  }

  Future<void> _loadPhases() async {
    final quizProvider = Provider.of<QuizProvider>(context, listen: false);
    await quizProvider.loadPhases();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Phases du Quiz'),
        backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
        elevation: 0,
        actions: [
          const AnimatedThemeSwitch(),
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _loadPhases,
          ),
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
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            AnimatedPhaseCard(
              phase: Phase(
                id: 1,
                name: 'Phase 1: Débutant - Algorithmique',
                pointsPerQuestion: 5,
                order: 1,
                progress: 0.3,
                isCompleted: false,
                totalQuestions: 3,
                answeredQuestions: 1,
              ),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ThemesScreen(
                      phase: Phase(
                        id: 1,
                        name: 'Phase 1: Débutant - Algorithmique',
                        pointsPerQuestion: 5,
                        order: 1,
                        progress: 0.3,
                        isCompleted: false,
                        totalQuestions: 3,
                        answeredQuestions: 1,
                      ),
                    ),
                  ),
                );
              },
            ),
            AnimatedPhaseCard(
              phase: Phase(
                id: 2,
                name: 'Phase 2: Intermédiaire - Programmation procédurale',
                pointsPerQuestion: 10,
                order: 2,
                progress: 0.0,
                isCompleted: false,
                totalQuestions: 1,
                answeredQuestions: 0,
              ),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ThemesScreen(
                      phase: Phase(
                        id: 2,
                        name: 'Phase 2: Intermédiaire - Programmation procédurale',
                        pointsPerQuestion: 10,
                        order: 2,
                        progress: 0.0,
                        isCompleted: false,
                        totalQuestions: 1,
                        answeredQuestions: 0,
                      ),
                    ),
                  ),
                );
              },
            ),
            AnimatedPhaseCard(
              phase: Phase(
                id: 3,
                name: 'Phase 3: Avancé - POO',
                pointsPerQuestion: 15,
                order: 3,
                progress: 1.0,
                isCompleted: true,
                totalQuestions: 4,
                answeredQuestions: 4,
              ),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ThemesScreen(
                      phase: Phase(
                        id: 3,
                        name: 'Phase 3: Avancé - POO',
                        pointsPerQuestion: 15,
                        order: 3,
                        progress: 1.0,
                        isCompleted: true,
                        totalQuestions: 4,
                        answeredQuestions: 4,
                      ),
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}