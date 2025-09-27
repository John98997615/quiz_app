class ThemeModel {
  final int id;
  final int phaseId;
  final String name;
  final int order;
  final int answeredQuestions;
  final int totalQuestions;

  ThemeModel({
    required this.id,
    required this.phaseId,
    required this.name,
    required this.order,
    required this.answeredQuestions,
    required this.totalQuestions,
  });

  bool get isCompleted => totalQuestions > 0 && answeredQuestions >= totalQuestions;
  double get progress => totalQuestions > 0 ? answeredQuestions / totalQuestions : 0;
}