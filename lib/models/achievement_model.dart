class Achievement {
  final String id;
  final String title;
  final String description;
  final String icon;
  final AchievementType type;
  final int target;
  final int currentProgress;
  final bool isUnlocked;
  final DateTime? unlockedAt;
  final AchievementRarity rarity;

  Achievement({
    required this.id,
    required this.title,
    required this.description,
    required this.icon,
    required this.type,
    required this.target,
    required this.currentProgress,
    required this.isUnlocked,
    this.unlockedAt,
    required this.rarity,
  });

  double get progress => target > 0 ? currentProgress / target : 0;

  factory Achievement.fromJson(Map<String, dynamic> json) {
    return Achievement(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      icon: json['icon'],
      type: AchievementType.values.firstWhere(
        (e) => e.toString() == 'AchievementType.${json['type']}',
        orElse: () => AchievementType.quizMaster,
      ),
      target: json['target'],
      currentProgress: json['currentProgress'],
      isUnlocked: json['isUnlocked'],
      unlockedAt: json['unlockedAt'] != null ? DateTime.parse(json['unlockedAt']) : null,
      rarity: AchievementRarity.values.firstWhere(
        (e) => e.toString() == 'AchievementRarity.${json['rarity']}',
        orElse: () => AchievementRarity.common,
      ),
    );
  }
}

enum AchievementType {
  quizMaster,       // Maître du quiz
  speedDemon,       // Rapidité
  perfectionist,    // 100% de score
  explorer,         // Découverte de thèmes
  strategist,       // Stratégie de points
  marathoner,       // Questions consécutives
  earlyBird,        // Première connexion
  socializer,       // Partages
}

enum AchievementRarity {
  common,      // Commun - Gris
  rare,        // Rare - Bleu
  epic,        // Épique - Violet
  legendary,   // Légendaire - Orange
  mythic,      // Mythique - Rouge
}

class UserStats {
  final int totalPoints;
  final int quizzesCompleted;
  final int perfectScores;
  final int themesUnlocked;
  final int consecutiveDays;
  final int fastestQuizTime;

  UserStats({
    required this.totalPoints,
    required this.quizzesCompleted,
    required this.perfectScores,
    required this.themesUnlocked,
    required this.consecutiveDays,
    required this.fastestQuizTime,
  });
}