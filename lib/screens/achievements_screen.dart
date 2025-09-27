import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:quiz_app/models/achievement_model.dart';
import 'package:quiz_app/providers/achievement_provider.dart';
import 'package:quiz_app/widgets/achievement_card.dart';
import 'package:quiz_app/widgets/theme_switch.dart';

class AchievementsScreen extends StatelessWidget {
  const AchievementsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mes Récompenses'),
        backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
        elevation: 0,
        actions: const [
          // Ajouter ici un bouton pour changer le thème si nécessaire
          const AnimatedThemeSwitch(),
          SizedBox(width: 16, height: 16), // Espacement
        ],
      ),
      body: Consumer<AchievementProvider>(
        builder: (context, achievementProvider, child) {
          final unlocked = achievementProvider.unlockedAchievements;
          final locked = achievementProvider.lockedAchievements;
          final stats = achievementProvider.userStats;

          return Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Theme.of(context).colorScheme.background,
                  Theme.of(context).colorScheme.surfaceVariant,
                ],
              ),
            ),
            child: Column(
              children: [
                // En-tête des statistiques
                _buildStatsHeader(context, stats),
                
                // Onglets
                Expanded(
                  child: DefaultTabController(
                    length: 2,
                    child: Column(
                      children: [
                        Container(
                          margin: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Theme.of(context).colorScheme.surface,
                            borderRadius: BorderRadius.circular(25),
                          ),
                          child: TabBar(
                            indicator: BoxDecoration(
                              borderRadius: BorderRadius.circular(25),
                              color: Theme.of(context).colorScheme.primary,
                            ),
                            labelColor: Colors.white,
                            unselectedLabelColor: 
                                Theme.of(context).colorScheme.onSurface,
                            tabs: [
                              Tab(text: 'Débloqués (${unlocked.length})'),
                              Tab(text: 'À débloquer (${locked.length})'),
                            ],
                          ),
                        ),
                        Expanded(
                          child: TabBarView(
                            children: [
                              // Onglet Débloqués
                              _buildAchievementsList(context, unlocked, true),
                              
                              // Onglet À débloquer
                              _buildAchievementsList(context, locked, false),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildStatsHeader(BuildContext context, UserStats stats) {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildStatItem(context, '🎯', '${stats.totalPoints}', 'Points'),
          _buildStatItem(context, '📊', '${stats.quizzesCompleted}', 'Quiz'),
          _buildStatItem(context, '💯', '${stats.perfectScores}', 'Parfaits'),
          _buildStatItem(context, '🧭', '${stats.themesUnlocked}', 'Thèmes'),
        ],
      ),
    );
  }

  Widget _buildStatItem(BuildContext context, String emoji, String value, String label) {
    return Column(
      children: [
        Text(emoji, style: const TextStyle(fontSize: 24)),
        const SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Theme.of(context).colorScheme.primary,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
          ),
        ),
      ],
    );
  }

  Widget _buildAchievementsList(BuildContext context, List<Achievement> achievements, bool isUnlocked) {
    if (achievements.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              isUnlocked ? Icons.emoji_events_outlined : Icons.lock_outline,
              size: 60,
              color: Theme.of(context).colorScheme.onSurface.withOpacity(0.3),
            ),
            const SizedBox(height: 16),
            Text(
              isUnlocked 
                  ? 'Aucune récompense débloquée'
                  : 'Toutes les récompenses sont débloquées !',
              style: TextStyle(
                color: Theme.of(context).colorScheme.onSurface.withOpacity(0.5),
              ),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: achievements.length,
      itemBuilder: (context, index) {
        return AchievementCard(
          achievement: achievements[index],
          isUnlocked: isUnlocked,
        );
      },
    );
  }
}