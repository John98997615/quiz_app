// import 'package:flutter/material.dart';
// import 'package:quiz_app/models/quiz_session_model.dart';
// import 'package:quiz_app/services/quiz_service.dart';

// class QuizSessionProvider with ChangeNotifier {
//   QuizSession? _currentSession;
//   bool _isLoading = false;
//   bool _isUpdating = false;

//   QuizSession? get currentSession => _currentSession;
//   bool get isLoading => _isLoading;

//   void startNewSession(int themeId, String themeName, List<Question> questions) {
//     _currentSession = QuizSession(
//       themeId: themeId,
//       themeName: themeName,
//       questions: questions,
//     );
//     _safeNotifyListeners();
//   }

//   Future<void> submitAnswer(int choiceId) async {
//     if (_currentSession == null || _currentSession!.isComplete || _isUpdating) {
//       return;
//     }

//     _isUpdating = true;

//     try {
//       final currentQuestion = _currentSession!.currentQuestion;
//       final selectedChoice = currentQuestion.choices.firstWhere(
//         (choice) => choice.id == choiceId,
//         orElse: () => throw Exception('Choice not found'),
//       );

//       // 1. Mise à jour immédiate pour l'animation
//       final updatedQuestion = currentQuestion.copyWith(
//         userAnswerId: choiceId,
//         isAnsweredCorrectly: selectedChoice.isCorrect,
//       );

//       _currentSession!.questions[_currentSession!.currentQuestionIndex] = updatedQuestion;
//       _safeNotifyListeners();

//       // 2. Attendre l'animation
//       await Future.delayed(const Duration(milliseconds: 1500));

//       // 3. Passer à la question suivante
//       _currentSession!.submitAnswer(choiceId, selectedChoice.isCorrect);

//       // 4. Si le quiz est terminé, envoyer à l'API
//       if (_currentSession!.isComplete) {
//         await _submitAllAnswersToAPI();
//       }

//       // 5. Notifier après un délai
//       await Future.delayed(const Duration(milliseconds: 100));
//       _safeNotifyListeners();

//     } catch (e) {
//       print('❌ Erreur lors de la soumission: $e');
//     } finally {
//       _isUpdating = false;
//     }
//   }

//   void _safeNotifyListeners() {
//     if (!_isUpdating) {
//       Future.microtask(() => notifyListeners());
//     }
//   }

//   Future<void> _submitAllAnswersToAPI() async {
//     try {
//       if (_currentSession == null) return;

//       final answers = _currentSession!.questions.map((question) {
//         return {
//           'question_id': question.id,
//           'choice_id': question.userAnswerId!,
//         };
//       }).toList();

//       final response = await QuizService.submitAnswers(answers);
//       print('✅ Réponses envoyées à l\'API: $response');
      
//     } catch (e) {
//       print('❌ Erreur envoi API: $e');
//     }
//   }

//   void resetSession() {
//     _currentSession = null;
//     _safeNotifyListeners();
//   }
// }

// extension QuestionCopyWith on Question {
//   Question copyWith({
//     int? userAnswerId,
//     bool? isAnsweredCorrectly,
//   }) {
//     return Question(
//       id: id,
//       questionText: questionText,
//       points: points,
//       choices: choices,
//       userAnswerId: userAnswerId ?? this.userAnswerId,
//       isAnsweredCorrectly: isAnsweredCorrectly ?? this.isAnsweredCorrectly,
//     );
//   }
// }




import 'package:flutter/material.dart';
import 'package:quiz_app/models/quiz_session_model.dart';
import 'package:quiz_app/services/quiz_service.dart';

class QuizSessionProvider with ChangeNotifier {
  QuizSession? _currentSession;
  bool _isLoading = false;

  QuizSession? get currentSession => _currentSession;
  bool get isLoading => _isLoading;

  void startNewSession(int themeId, String themeName, List<Question> questions) {
    _currentSession = QuizSession(
      themeId: themeId,
      themeName: themeName,
      questions: questions,
    );
    notifyListeners();
  }

  Future<void> submitAnswer(int choiceId) async {
    if (_currentSession == null || _currentSession!.isComplete) {
      return;
    }

    try {
      final currentQuestion = _currentSession!.currentQuestion;
      final selectedChoice = currentQuestion.choices.firstWhere(
        (choice) => choice.id == choiceId,
        orElse: () => throw Exception('Choice not found'),
      );

      _currentSession!.submitAnswer(choiceId, selectedChoice.isCorrect);
      
      notifyListeners();

      if (_currentSession!.isComplete) {
        await _submitAllAnswersToAPI();
        await Future.delayed(const Duration(milliseconds: 300));
      }

    } catch (e) {
      print('❌ Erreur lors de la soumission: $e');
    }
  }

  Future<void> _submitAllAnswersToAPI() async {
    try {
      if (_currentSession == null) return;

      final answers = _currentSession!.questions
          .where((question) => question.userAnswerId != null)
          .map((question) {
        return {
          'question_id': question.id,
          'choice_id': question.userAnswerId!,
        };
      }).toList();

      if (answers.isNotEmpty) {
        final response = await QuizService.submitAnswers(answers);
        print('✅ Réponses envoyées à l\'API: $response');
      }
      
    } catch (e) {
      print('❌ Erreur envoi API: $e');
    }
  }

  void resetSession() {
    _currentSession = null;
    notifyListeners();
  }
}