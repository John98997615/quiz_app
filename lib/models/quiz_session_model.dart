// class QuizSession {
//   final int themeId;
//   final String themeName;
//   final List<Question> questions;
//   int currentQuestionIndex;
//   int correctAnswers;
//   int totalPoints;

//   QuizSession({
//     required this.themeId,
//     required this.themeName,
//     required this.questions,
//     this.currentQuestionIndex = 0,
//     this.correctAnswers = 0,
//     this.totalPoints = 0,
//   });

//   Question get currentQuestion => questions[currentQuestionIndex];
//   int get totalQuestions => questions.length;
//   double get progress => totalQuestions > 0 ? (currentQuestionIndex + 1) / totalQuestions : 0;
//   bool get isComplete => currentQuestionIndex >= totalQuestions;

//   void submitAnswer(int selectedChoiceId, bool isCorrect) {
//     if (isComplete) return;

//     if (isCorrect) {
//       correctAnswers++;
//       totalPoints += currentQuestion.points;
//     }
//     currentQuestionIndex++;
//   }
//   // Ajoute cette méthode pour vérifier l'état
//   bool get hasCurrentQuestion => currentQuestionIndex < totalQuestions;
// }

// class Question {
//   final int id;
//   final String questionText;
//   final int points;
//   final List<Choice> choices;
//   final int? userAnswerId;
//   final bool? isAnsweredCorrectly;

//   Question({
//     required this.id,
//     required this.questionText,
//     required this.points,
//     required this.choices,
//     this.userAnswerId,
//     this.isAnsweredCorrectly,
//   });

//   Choice? get correctChoice => choices.firstWhere((choice) => choice.isCorrect);
// }

// class Choice {
//   final int id;
//   final String choiceText;
//   final bool isCorrect;

//   Choice({
//     required this.id,
//     required this.choiceText,
//     required this.isCorrect,
//   });
// }





class QuizSession {
  final int themeId;
  final String themeName;
  final List<Question> questions;
  int currentQuestionIndex;
  int correctAnswers;
  int totalPoints;

  QuizSession({
    required this.themeId,
    required this.themeName,
    required this.questions,
    this.currentQuestionIndex = 0,
    this.correctAnswers = 0,
    this.totalPoints = 0,
  });

  Question get currentQuestion => questions[currentQuestionIndex];
  int get totalQuestions => questions.length;
  double get progress => totalQuestions > 0 ? (currentQuestionIndex + 1) / totalQuestions : 0;
  bool get isComplete => currentQuestionIndex >= totalQuestions;
  bool get hasCurrentQuestion => currentQuestionIndex < totalQuestions;

  void submitAnswer(int selectedChoiceId, bool isCorrect) {
    if (isComplete) return;

    final updatedQuestion = Question(
      id: currentQuestion.id,
      questionText: currentQuestion.questionText,
      points: currentQuestion.points,
      choices: currentQuestion.choices,
      userAnswerId: selectedChoiceId,
      isAnsweredCorrectly: isCorrect,
    );

    questions[currentQuestionIndex] = updatedQuestion;

    if (isCorrect) {
      correctAnswers++;
      totalPoints += currentQuestion.points;
    }
    
    currentQuestionIndex++;
  }
}

class Question {
  final int id;
  final String questionText;
  final int points;
  final List<Choice> choices;
  final int? userAnswerId;
  final bool? isAnsweredCorrectly;

  Question({
    required this.id,
    required this.questionText,
    required this.points,
    required this.choices,
    this.userAnswerId,
    this.isAnsweredCorrectly,
  });

  bool get isAnswered => userAnswerId != null;
  
  Choice? get correctChoice {
    try {
      return choices.firstWhere((choice) => choice.isCorrect);
    } catch (e) {
      return null;
    }
  }
}

class Choice {
  final int id;
  final String choiceText;
  final bool isCorrect;

  Choice({
    required this.id,
    required this.choiceText,
    required this.isCorrect,
  });
}