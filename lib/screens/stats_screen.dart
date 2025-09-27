// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:quiz_app/providers/auth_provider.dart';
// import 'package:quiz_app/screens/achievements_screen.dart';
// import 'package:quiz_app/screens/edit_profile_screen.dart';
// import 'package:quiz_app/screens/login_screen.dart';
// import 'package:quiz_app/screens/phases_screen.dart';
// import 'package:quiz_app/services/auth_service.dart';
// import 'package:quiz_app/widgets/language_selector.dart';
// import 'package:quiz_app/widgets/loading_indicator.dart';
// import 'package:quiz_app/widgets/stat_card.dart';
// import 'package:quiz_app/widgets/theme_switch.dart';

// class StatsScreen extends StatefulWidget {
//   const StatsScreen({super.key});

//   @override
//   State<StatsScreen> createState() => _StatsScreenState();
// }

// class _StatsScreenState extends State<StatsScreen> {
//   Map<String, dynamic>? _statistics;
//   bool _isLoading = true;
//   String? _error;

//   @override
//   void initState() {
//     super.initState();
//     _loadStatistics();
//   }

//   Future<void> _loadStatistics() async {
//     final authProvider = Provider.of<AuthProvider>(context, listen: false);

//     // VÉRIFICATION DE SÉCURITÉ
//     if (authProvider.user == null || authProvider.user!.token == null) {
//       setState(() {
//         _error = 'Utilisateur non authentifié';
//         _isLoading = false;
//       });
//       return;
//     }

//     try {
//       final response = await AuthService.getStatistics(
//         authProvider.user!.token!,
//       );

//       if (response['success'] == true) {
//         setState(() {
//           _statistics = response;
//           _isLoading = false;
//         });
//       } else {
//         setState(() {
//           _error = response['message'] ?? 'Erreur de chargement';
//           _isLoading = false;
//         });
//       }
//     } catch (e) {
//       setState(() {
//         _error = e.toString();
//         _isLoading = false;
//       });
//     }
//   }

//   Widget _buildStatistics() {
//     if (_isLoading) {
//       return const Center(child: LoadingIndicator());
//     }

//     if (_error != null) {
//       return Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             const Icon(Icons.error, size: 60, color: Colors.red),
//             const SizedBox(height: 20),
//             Text(
//               _error!,
//               style: const TextStyle(fontSize: 16, color: Colors.red),
//               textAlign: TextAlign.center,
//             ),
//             const SizedBox(height: 20),
//             ElevatedButton(
//               onPressed: _loadStatistics,
//               child: const Text('Réessayer'),
//             ),
//           ],
//         ),
//       );
//     }

//     final stats = _statistics?['statistics'] as List? ?? [];
//     final totalPoints = _statistics?['total_points'] ?? 0;

//     return SingleChildScrollView(
//       padding: const EdgeInsets.all(20),
//       child: Column(
//         children: [
//           // Carte des points totaux
//           StatCard(
//             title: 'Points Totaux',
//             value: totalPoints.toString(),
//             icon: Icons.emoji_events,
//             color: Colors.amber,
//             subtitle: 'Score cumulé',
//           ),

//           const SizedBox(height: 20),

//           // Titre des phases
//           const Text(
//             'Détail par Phase',
//             style: TextStyle(
//               fontSize: 20,
//               fontWeight: FontWeight.bold,
//               color: Color(0xFF1565C0),
//             ),
//           ),

//           const SizedBox(height: 15),

//           // Liste des phases
//           ...stats
//               .map(
//                 (phase) => PhaseStatCard(
//                   phaseName: phase['phase_name'],
//                   points: phase['points'],
//                   totalQuestions: phase['total_questions'],
//                   answeredQuestions: phase['answered_questions'],
//                   pointsPerQuestion: phase['points_per_question'],
//                 ),
//               )
//               .toList(),

//           // Message si aucune statistique
//           if (stats.isEmpty) ...[
//             const SizedBox(height: 50),
//             const Icon(Icons.assessment, size: 80, color: Colors.grey),
//             const SizedBox(height: 20),
//             const Text(
//               'Aucune statistique disponible',
//               style: TextStyle(fontSize: 16, color: Colors.grey),
//             ),
//             const Text(
//               'Répondez à des quiz pour voir vos statistiques !',
//               style: TextStyle(fontSize: 14, color: Colors.grey),
//             ),
//           ],
//         ],
//       ),
//     );
//   }






//   @override
//   Widget build(BuildContext context) {
//     final authProvider = Provider.of<AuthProvider>(context);
//     final userName = authProvider.user?.name ?? 'Utilisateur';

//     return Scaffold(
//       appBar: AppBar(
//         title: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text('Mes Statistiques', style: TextStyle(fontSize: 18)),
//             Text(
//               'Bonjour, $userName 👋',
//               style: TextStyle(
//                 fontSize: 16,
//                 fontWeight: FontWeight.normal,
//                 color: Colors.white.withOpacity(0.8),
//               ),
//             ),
//           ],
//         ),
//         elevation: 0,
//         actions: [
//           IconButton(
//             icon: const Icon(Icons.edit),
//             onPressed: () {
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(
//                   builder: (context) => const EditProfileScreen(),
//                 ),
//               );
//             },
//           ),
//           const LanguageSelector(),
//           const AnimatedThemeSwitch(),
//           IconButton(
//             icon: const Icon(Icons.emoji_events),
//             onPressed: () {
//               // Action pour l'icône des réalisations
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(
//                   builder: (context) => const AchievementsScreen(),
//                 ),
//               );
//             },
//           ),
//           IconButton(
//             icon: const Icon(Icons.refresh),
//             onPressed: _loadStatistics,
//             tooltip: 'Rafraîchir les statistiques',
//           ),
//           IconButton(
//             icon: const Icon(Icons.logout),
//             onPressed: () {
//               authProvider.logout();
//               Navigator.pushReplacement(
//                 context,
//                 MaterialPageRoute(builder: (context) => const LoginScreen()),
//               );
//             },
//           ),
//         ],
//       ),
//       body: _buildStatistics(),
//       floatingActionButton: FloatingActionButton(
//         onPressed: () {
//           // Naviguer vers les phases du quiz
//           // On créera cet écran après
//           Navigator.push(
//             context,
//             MaterialPageRoute(builder: (context) => const PhasesScreen()),
//           );
//         },
//         backgroundColor: const Color(0xFF1565C0),
//         child: const Icon(Icons.quiz),
//       ),
//     );
//   }
// }

// // Carte de statistiques pour une phase
// class PhaseStatCard extends StatelessWidget {
//   final String phaseName;
//   final int points;
//   final int totalQuestions;
//   final int answeredQuestions;
//   final int pointsPerQuestion;

//   const PhaseStatCard({
//     super.key,
//     required this.phaseName,
//     required this.points,
//     required this.totalQuestions,
//     required this.answeredQuestions,
//     required this.pointsPerQuestion,
//   });

//   double get progress =>
//       totalQuestions > 0 ? answeredQuestions / totalQuestions : 0;

//   @override
//   Widget build(BuildContext context) {
//     return Card(
//       margin: const EdgeInsets.only(bottom: 15),
//       elevation: 3,
//       child: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(
//               phaseName,
//               style: const TextStyle(
//                 fontSize: 18,
//                 fontWeight: FontWeight.bold,
//                 color: Color(0xFF1565C0),
//               ),
//             ),

//             const SizedBox(height: 10),

//             // Barre de progression
//             LinearProgressIndicator(
//               value: progress,
//               backgroundColor: Colors.grey.shade300,
//               color: progress == 1.0 ? Colors.green : const Color(0xFF1565C0),
//             ),

//             const SizedBox(height: 10),

//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       '$points points',
//                       style: const TextStyle(
//                         fontSize: 16,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                     Text(
//                       '$pointsPerQuestion points/question',
//                       style: TextStyle(
//                         fontSize: 12,
//                         color: Colors.grey.shade600,
//                       ),
//                     ),
//                   ],
//                 ),

//                 Text(
//                   '$answeredQuestions/$totalQuestions questions',
//                   style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }



import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:quiz_app/providers/auth_provider.dart';
import 'package:quiz_app/screens/achievements_screen.dart';
import 'package:quiz_app/screens/edit_profile_screen.dart';
import 'package:quiz_app/screens/login_screen.dart';
import 'package:quiz_app/screens/phases_screen.dart';
import 'package:quiz_app/services/auth_service.dart';
import 'package:quiz_app/widgets/language_selector.dart';
import 'package:quiz_app/widgets/loading_indicator.dart';
import 'package:quiz_app/widgets/stat_card.dart';
import 'package:quiz_app/widgets/theme_switch.dart';

class StatsScreen extends StatefulWidget {
  const StatsScreen({super.key});

  @override
  State<StatsScreen> createState() => _StatsScreenState();
}

class _StatsScreenState extends State<StatsScreen> {
  Map<String, dynamic>? _statistics;
  bool _isLoading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadStatistics();
    });
  }

  Future<void> _loadStatistics() async {
    final authProvider = Provider.of<AuthProvider>(context, listen: false);

    if (authProvider.user == null || authProvider.user!.token == null) {
      setState(() {
        _error = 'Utilisateur non authentifié';
        _isLoading = false;
      });
      return;
    }

    try {
      final response = await AuthService.getStatistics(
        authProvider.user!.token!,
      );

      if (response['success'] == true) {
        setState(() {
          _statistics = response;
          _isLoading = false;
        });
      } else {
        setState(() {
          _error = response['message'] ?? 'Erreur de chargement';
          _isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        _error = e.toString();
        _isLoading = false;
      });
    }
  }

  Widget _buildStatistics() {
    if (_isLoading) {
      return const Center(child: LoadingIndicator());
    }

    if (_error != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error, size: 60, color: Colors.red),
              const SizedBox(height: 20),
              Text(
                _error!,
                style: const TextStyle(fontSize: 16, color: Colors.red),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _loadStatistics,
                child: const Text('Réessayer'),
              ),
            ],
          ),
        ),
      );
    }

    final stats = _statistics?['statistics'] as List? ?? [];
    final totalPoints = _statistics?['total_points'] ?? 0;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: ConstrainedBox(
        constraints: BoxConstraints(
          minHeight: MediaQuery.of(context).size.height,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            StatCard(
              title: 'Points Totaux',
              value: totalPoints.toString(),
              icon: Icons.emoji_events,
              color: Colors.amber,
              subtitle: 'Score cumulé',
            ),

            const SizedBox(height: 20),

            const Text(
              'Détail par Phase',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1565C0),
              ),
            ),

            const SizedBox(height: 15),

            if (stats.isNotEmpty) ...[
              ListView.separated(
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemCount: stats.length,
                separatorBuilder: (context, index) => const SizedBox(height: 15),
                itemBuilder: (context, index) {
                  final phase = stats[index];
                  return PhaseStatCard(
                    phaseName: phase['phase_name'],
                    points: phase['points'],
                    totalQuestions: phase['total_questions'],
                    answeredQuestions: phase['answered_questions'],
                    pointsPerQuestion: phase['points_per_question'],
                  );
                },
              ),
            ],

            if (stats.isEmpty) ...[
              const SizedBox(height: 50),
              const Icon(Icons.assessment, size: 80, color: Colors.grey),
              const SizedBox(height: 20),
              const Text(
                'Aucune statistique disponible',
                style: TextStyle(fontSize: 16, color: Colors.grey),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 10),
              const Text(
                'Répondez à des quiz pour voir vos statistiques !',
                style: TextStyle(fontSize: 14, color: Colors.grey),
                textAlign: TextAlign.center,
              ),
            ],
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);
    final userName = authProvider.user?.name ?? 'Utilisateur';

    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Mes Statistiques', style: TextStyle(fontSize: 18)),
            Text(
              'Bonjour, $userName 👋',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.normal,
                color: Colors.white.withOpacity(0.8),
              ),
            ),
          ],
        ),
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const EditProfileScreen(),
                ),
              );
            },
          ),
          const LanguageSelector(),
          const AnimatedThemeSwitch(),
          IconButton(
            icon: const Icon(Icons.emoji_events),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const AchievementsScreen(),
                ),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _loadStatistics,
            tooltip: 'Rafraîchir les statistiques',
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              authProvider.logout();
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const LoginScreen()),
              );
            },
          ),
        ],
      ),
      body: _buildStatistics(),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const PhasesScreen()),
          );
        },
        backgroundColor: const Color(0xFF1565C0),
        child: const Icon(Icons.quiz),
      ),
    );
  }
}

class PhaseStatCard extends StatelessWidget {
  final String phaseName;
  final int points;
  final int totalQuestions;
  final int answeredQuestions;
  final int pointsPerQuestion;

  const PhaseStatCard({
    super.key,
    required this.phaseName,
    required this.points,
    required this.totalQuestions,
    required this.answeredQuestions,
    required this.pointsPerQuestion,
  });

  double get progress =>
      totalQuestions > 0 ? answeredQuestions / totalQuestions : 0;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 15),
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              phaseName,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1565C0),
              ),
            ),

            const SizedBox(height: 10),

            LinearProgressIndicator(
              value: progress,
              backgroundColor: Colors.grey.shade300,
              color: progress == 1.0 ? Colors.green : const Color(0xFF1565C0),
            ),

            const SizedBox(height: 10),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '$points points',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      '$pointsPerQuestion points/question',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),

                Text(
                  '$answeredQuestions/$totalQuestions questions',
                  style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}