import 'package:flutter/material.dart';
import 'package:quiz_app/models/achievement_model.dart';

class AchievementProvider with ChangeNotifier {
  final List<Achievement> _achievements = [];
  UserStats _userStats = UserStats(
    totalPoints: 0,
    quizzesCompleted: 0,
    perfectScores: 0,
    themesUnlocked: 0,
    consecutiveDays: 0,
    fastestQuizTime: 0,
  );

  List<Achievement> get achievements => _achievements;
  UserStats get userStats => _userStats;
  List<Achievement> get unlockedAchievements => 
      _achievements.where((a) => a.isUnlocked).toList();
  List<Achievement> get lockedAchievements => 
      _achievements.where((a) => !a.isUnlocked).toList();

  AchievementProvider() {
    _initializeAchievements();
  }

  void _initializeAchievements() {
    _achievements.addAll([
      Achievement(
        id: 'first_blood',
        title: 'Premier Sang',
        description: 'Terminez votre premier quiz',
        icon: '🩸',
        type: AchievementType.quizMaster,
        target: 1,
        currentProgress: 0,
        isUnlocked: false,
        rarity: AchievementRarity.common,
      ),
      Achievement(
        id: 'perfect_score',
        title: 'Perfectionniste',
        description: 'Obtenez 100% à un quiz',
        icon: '💯',
        type: AchievementType.perfectionist,
        target: 1,
        currentProgress: 0,
        isUnlocked: false,
        rarity: AchievementRarity.rare,
      ),
      Achievement(
        id: 'quiz_marathon',
        title: 'Marathonien',
        description: 'Terminez 10 quiz',
        icon: '🏃',
        type: AchievementType.marathoner,
        target: 10,
        currentProgress: 0,
        isUnlocked: false,
        rarity: AchievementRarity.epic,
      ),
      Achievement(
        id: 'point_master',
        title: 'Maître des Points',
        description: 'Atteignez 1000 points',
        icon: '🎯',
        type: AchievementType.strategist,
        target: 1000,
        currentProgress: 0,
        isUnlocked: false,
        rarity: AchievementRarity.legendary,
      ),
      Achievement(
        id: 'explorer',
        title: 'Explorateur',
        description: 'Débloquez 5 thèmes',
        icon: '🧭',
        type: AchievementType.explorer,
        target: 5,
        currentProgress: 0,
        isUnlocked: false,
        rarity: AchievementRarity.rare,
      ),
      Achievement(
        id: 'speed_demon',
        title: 'Démon de la Vitesse',
        description: 'Terminez un quiz en moins de 2 minutes',
        icon: '⚡',
        type: AchievementType.speedDemon,
        target: 1,
        currentProgress: 0,
        isUnlocked: false,
        rarity: AchievementRarity.epic,
      ),
    ]);
  }

  void updateStats({
    int? pointsEarned,
    bool? quizCompleted,
    bool? perfectScore,
    bool? themeUnlocked,
    int? quizTime,
  }) {
    if (pointsEarned != null) {
      _userStats = _userStats.copyWith(
        totalPoints: _userStats.totalPoints + pointsEarned,
      );
    }

    if (quizCompleted == true) {
      _userStats = _userStats.copyWith(
        quizzesCompleted: _userStats.quizzesCompleted + 1,
      );
      _checkAchievementProgress('first_blood', 1);
      _checkAchievementProgress('quiz_marathon', _userStats.quizzesCompleted);
    }

    if (perfectScore == true) {
      _userStats = _userStats.copyWith(
        perfectScores: _userStats.perfectScores + 1,
      );
      _checkAchievementProgress('perfect_score', 1);
    }

    if (themeUnlocked == true) {
      _userStats = _userStats.copyWith(
        themesUnlocked: _userStats.themesUnlocked + 1,
      );
      _checkAchievementProgress('explorer', _userStats.themesUnlocked);
    }

    if (quizTime != null && quizTime < _userStats.fastestQuizTime) {
      _userStats = _userStats.copyWith(fastestQuizTime: quizTime);
      if (quizTime < 120) { // 2 minutes
        _checkAchievementProgress('speed_demon', 1);
      }
    }

    _checkAchievementProgress('point_master', _userStats.totalPoints);
    
    notifyListeners();
  }

  void _checkAchievementProgress(String achievementId, int progress) {
    final index = _achievements.indexWhere((a) => a.id == achievementId);
    if (index != -1) {
      final achievement = _achievements[index];
      
      if (!achievement.isUnlocked && progress >= achievement.target) {
        _achievements[index] = achievement.copyWith(
          currentProgress: progress,
          isUnlocked: true,
          unlockedAt: DateTime.now(),
        );
        _showAchievementUnlockedDialog(_achievements[index]);
      } else if (!achievement.isUnlocked) {
        _achievements[index] = achievement.copyWith(
          currentProgress: progress,
        );
      }
    }
  }

  void _showAchievementUnlockedDialog(Achievement achievement) {
    // Cette méthode sera implémentée avec un dialog animé
    print('🎉 Achievement unlocked: ${achievement.title}');
  }
}

// Extensions pour copier les objets
extension UserStatsCopyWith on UserStats {
  UserStats copyWith({
    int? totalPoints,
    int? quizzesCompleted,
    int? perfectScores,
    int? themesUnlocked,
    int? consecutiveDays,
    int? fastestQuizTime,
  }) {
    return UserStats(
      totalPoints: totalPoints ?? this.totalPoints,
      quizzesCompleted: quizzesCompleted ?? this.quizzesCompleted,
      perfectScores: perfectScores ?? this.perfectScores,
      themesUnlocked: themesUnlocked ?? this.themesUnlocked,
      consecutiveDays: consecutiveDays ?? this.consecutiveDays,
      fastestQuizTime: fastestQuizTime ?? this.fastestQuizTime,
    );
  }
}

extension AchievementCopyWith on Achievement {
  Achievement copyWith({
    int? currentProgress,
    bool? isUnlocked,
    DateTime? unlockedAt,
  }) {
    return Achievement(
      id: id,
      title: title,
      description: description,
      icon: icon,
      type: type,
      target: target,
      currentProgress: currentProgress ?? this.currentProgress,
      isUnlocked: isUnlocked ?? this.isUnlocked,
      unlockedAt: unlockedAt ?? this.unlockedAt,
      rarity: rarity,
    );
  }
}