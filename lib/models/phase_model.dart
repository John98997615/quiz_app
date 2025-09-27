class Phase {
  final int id;
  final String name;
  final int pointsPerQuestion;
  final int order;
  final double progress;
  final bool isCompleted;
  final int totalQuestions;
  final int answeredQuestions;

  Phase({
    required this.id,
    required this.name,
    required this.pointsPerQuestion,
    required this.order,
    required this.progress,
    required this.isCompleted,
    required this.totalQuestions,
    required this.answeredQuestions,
  });

  factory Phase.fromJson(Map<String, dynamic> json) {
    final totalQuestions = json['total_questions'] ?? 0;
    final answeredQuestions = json['answered_questions'] ?? 0;
    final progress = totalQuestions > 0 ? answeredQuestions / totalQuestions : 0;

    return Phase(
      id: json['phase_id'] ?? json['id'],
      name: json['phase_name'] ?? json['name'],
      pointsPerQuestion: json['points_per_question'] ?? 5,
      order: json['order'] ?? 1,
      progress: progress.toDouble(),
      isCompleted: progress >= 1.0,
      totalQuestions: totalQuestions,
      answeredQuestions: answeredQuestions,
    );
  }
}