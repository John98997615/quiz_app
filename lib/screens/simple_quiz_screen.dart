import 'package:flutter/material.dart';
import 'package:quiz_app/models/quiz_session_model.dart';

class SimpleQuizScreen extends StatefulWidget {
  final int themeId;
  final String themeName;

  const SimpleQuizScreen({
    super.key,
    required this.themeId,
    required this.themeName,
  });

  @override
  State<SimpleQuizScreen> createState() => _SimpleQuizScreenState();
}

class _SimpleQuizScreenState extends State<SimpleQuizScreen> {
  late List<Question> _questions;
  int _currentQuestionIndex = 0;
  int _totalPoints = 0;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _loadQuestions();
  }

  void _loadQuestions() {
    // Données simplifiées sans Provider
    _questions = [
      Question(
        id: 1,
        questionText: "Quel est le système de numération utilisé par les ordinateurs ?",
        points: 5,
        choices: [
          Choice(id: 1, choiceText: "Système décimal", isCorrect: false),
          Choice(id: 2, choiceText: "Système binaire", isCorrect: true),
          Choice(id: 3, choiceText: "Système hexadécimal", isCorrect: false),
        ],
      ),
      Question(
        id: 2,
        questionText: "Combien vaut 1010 en binaire en décimal ?",
        points: 5,
        choices: [
          Choice(id: 4, choiceText: "8", isCorrect: false),
          Choice(id: 5, choiceText: "10", isCorrect: true),
          Choice(id: 6, choiceText: "12", isCorrect: false),
        ],
      ),
    ];
  }

  void _handleAnswer(int choiceId) async {
    if (_isLoading) return;

    setState(() {
      _isLoading = true;
    });

    final currentQuestion = _questions[_currentQuestionIndex];
    final selectedChoice = currentQuestion.choices.firstWhere(
      (choice) => choice.id == choiceId,
    );

    // Animation d'attente
    await Future.delayed(const Duration(milliseconds: 1000));

    // Calcul des points
    if (selectedChoice.isCorrect) {
      _totalPoints += currentQuestion.points;
    }

    // Passage à la question suivante ou fin du quiz
    if (_currentQuestionIndex < _questions.length - 1) {
      setState(() {
        _currentQuestionIndex++;
        _isLoading = false;
      });
    } else {
      // Quiz terminé
      _showResults();
    }
  }

  void _showResults() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: const Text('Quiz Terminé !'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Points: $_totalPoints'),
            Text('Questions: ${_questions.length}'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context); // Ferme la dialog
              Navigator.pop(context); // Retour en arrière
            },
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  Widget _buildQuestionCard() {
    final question = _questions[_currentQuestionIndex];

    return Card(
      margin: const EdgeInsets.all(16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text(
              question.questionText,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            ...question.choices.map((choice) {
              return ListTile(
                title: Text(choice.choiceText),
                onTap: _isLoading ? null : () => _handleAnswer(choice.id),
              );
            }).toList(),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.themeName),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: Center(
              child: Text('${_currentQuestionIndex + 1}/${_questions.length}'),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          LinearProgressIndicator(
            value: (_currentQuestionIndex + 1) / _questions.length,
          ),
          Expanded(
            child: _buildQuestionCard(),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              'Points: $_totalPoints',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }
}