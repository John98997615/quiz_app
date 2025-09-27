import 'package:quiz_app/models/quiz_session_model.dart';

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

  // Ajoutez cette méthode copyWith dans la classe Question
  Question copyWith({
    int? id,
    String? questionText,
    int? points,
    List<Choice>? choices,
    int? userAnswerId,
    bool? isAnsweredCorrectly,
  }) {
    return Question(
      id: id ?? this.id,
      questionText: questionText ?? this.questionText,
      points: points ?? this.points,
      choices: choices ?? this.choices,
      userAnswerId: userAnswerId ?? this.userAnswerId,
      isAnsweredCorrectly: isAnsweredCorrectly ?? this.isAnsweredCorrectly,
    );
  }
}