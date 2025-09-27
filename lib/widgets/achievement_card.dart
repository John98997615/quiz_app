import 'package:flutter/material.dart';
import 'package:quiz_app/models/achievement_model.dart';

class AchievementCard extends StatelessWidget {
  final Achievement achievement;
  final bool isUnlocked;

  const AchievementCard({
    super.key,
    required this.achievement,
    required this.isUnlocked,
  });

  Color _getRarityColor(AchievementRarity rarity) {
    switch (rarity) {
      case AchievementRarity.common:
        return Colors.grey;
      case AchievementRarity.rare:
        return Colors.blue;
      case AchievementRarity.epic:
        return Colors.purple;
      case AchievementRarity.legendary:
        return Colors.orange;
      case AchievementRarity.mythic:
        return Colors.red;
    }
  }

  String _getRarityLabel(AchievementRarity rarity) {
    switch (rarity) {
      case AchievementRarity.common:
        return 'Commun';
      case AchievementRarity.rare:
        return 'Rare';
      case AchievementRarity.epic:
        return 'Épique';
      case AchievementRarity.legendary:
        return 'Légendaire';
      case AchievementRarity.mythic:
        return 'Mythique';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Container(
        decoration: BoxDecoration(
          gradient: isUnlocked
              ? LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    _getRarityColor(achievement.rarity).withOpacity(0.1),
                    _getRarityColor(achievement.rarity).withOpacity(0.3),
                  ],
                )
              : null,
          color: isUnlocked ? null : Colors.grey.shade100,
          borderRadius: BorderRadius.circular(15),
        ),
        child: ListTile(
          leading: Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: isUnlocked
                  ? _getRarityColor(achievement.rarity).withOpacity(0.2)
                  : Colors.grey.withOpacity(0.3),
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                achievement.icon,
                style: const TextStyle(fontSize: 20),
              ),
            ),
          ),
          title: Row(
            children: [
              Expanded(
                child: Text(
                  achievement.title,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: isUnlocked
                        ? _getRarityColor(achievement.rarity)
                        : Colors.grey,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: _getRarityColor(achievement.rarity).withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  _getRarityLabel(achievement.rarity),
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                    color: _getRarityColor(achievement.rarity),
                  ),
                ),
              ),
            ],
          ),
          subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 4),
              Text(
                achievement.description,
                style: TextStyle(
                  color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
                ),
              ),
              const SizedBox(height: 8),
              if (!isUnlocked)
                LinearProgressIndicator(
                  value: achievement.progress,
                  backgroundColor: Colors.grey.shade300,
                  color: _getRarityColor(achievement.rarity),
                ),
              if (!isUnlocked)
                const SizedBox(height: 4),
              Text(
                isUnlocked
                    ? 'Débloqué le ${achievement.unlockedAt?.toString().split(' ')[0] ?? ''}'
                    : 'Progression: ${achievement.currentProgress}/${achievement.target}',
                style: TextStyle(
                  fontSize: 12,
                  color: Theme.of(context).colorScheme.onSurface.withOpacity(0.5),
                ),
              ),
            ],
          ),
          trailing: isUnlocked
              ? const Icon(Icons.check_circle, color: Colors.green)
              : const Icon(Icons.lock, color: Colors.grey),
        ),
      ),
    );
  }
}