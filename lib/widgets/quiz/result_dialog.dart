// import 'package:flutter/material.dart';

// class ResultDialog extends StatefulWidget {
//   final int correctAnswers;
//   final int totalQuestions;
//   final int totalPoints;
//   final VoidCallback onClose;

//   const ResultDialog({
//     super.key,
//     required this.correctAnswers,
//     required this.totalQuestions,
//     required this.totalPoints,
//     required this.onClose,
//   });

//   @override
//   State<ResultDialog> createState() => _ResultDialogState();
// }

// class _ResultDialogState extends State<ResultDialog>
//     with SingleTickerProviderStateMixin {
//   late AnimationController _animationController;
//   late Animation<double> _scaleAnimation;
//   late Animation<double> _opacityAnimation;

//   @override
//   void initState() {
//     super.initState();
//     _animationController = AnimationController(
//       vsync: this,
//       duration: const Duration(milliseconds: 800),
//     );

//     _scaleAnimation = Tween<double>(begin: 0.5, end: 1.0).animate(
//       CurvedAnimation(parent: _animationController, curve: Curves.elasticOut),
//     );

//     _opacityAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
//       CurvedAnimation(parent: _animationController, curve: Curves.easeIn),
//     );

//     _animationController.forward();
//   }

//   @override
//   void dispose() {
//     _animationController.dispose();
//     super.dispose();
//   }

//   double get scorePercentage => widget.totalQuestions > 0
//       ? (widget.correctAnswers / widget.totalQuestions) * 100
//       : 0;

//   Color get scoreColor {
//     if (scorePercentage >= 80) return Colors.green;
//     if (scorePercentage >= 60) return Colors.orange;
//     return Colors.red;
//   }

//   String get scoreMessage {
//     if (scorePercentage >= 90) return 'Excellent ! 🎉';
//     if (scorePercentage >= 70) return 'Très bien ! 👍';
//     if (scorePercentage >= 50) return 'Pas mal ! 👏';
//     return 'Continuez à pratiquer ! 💪';
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Dialog(
//       backgroundColor: Colors.transparent,
//       child: ScaleTransition(
//         scale: _scaleAnimation,
//         child: FadeTransition(
//           opacity: _opacityAnimation,
//           child: Container(
//             padding: const EdgeInsets.all(30),
//             decoration: BoxDecoration(
//               color: Colors.white,
//               borderRadius: BorderRadius.circular(25),
//               gradient: const LinearGradient(
//                 begin: Alignment.topCenter,
//                 end: Alignment.bottomCenter,
//                 colors: [Colors.white, Color(0xFFE3F2FD)],
//               ),
//             ),
//             child: Column(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 // Icône de résultat
//                 Container(
//                   width: 100,
//                   height: 100,
//                   decoration: BoxDecoration(
//                     color: scoreColor.withOpacity(0.2),
//                     shape: BoxShape.circle,
//                   ),
//                   child: Icon(
//                     scorePercentage >= 70
//                         ? Icons.emoji_events
//                         : Icons.psychology,
//                     size: 50,
//                     color: scoreColor,
//                   ),
//                 ),

//                 const SizedBox(height: 20),

//                 // Titre
//                 Text(
//                   'Quiz Terminé !',
//                   style: TextStyle(
//                     fontSize: 24,
//                     fontWeight: FontWeight.bold,
//                     color: scoreColor,
//                   ),
//                 ),

//                 const SizedBox(height: 10),

//                 // Message personnalisé
//                 Text(
//                   scoreMessage,
//                   style: const TextStyle(fontSize: 18, color: Colors.grey),
//                   textAlign: TextAlign.center,
//                 ),

//                 const SizedBox(height: 25),

//                 // Statistiques
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceAround,
//                   children: [
//                     _buildStatCard(
//                       'Réussite',
//                       '${widget.correctAnswers}/${widget.totalQuestions}',
//                       Icons.check_circle,
//                       Colors.green,
//                     ),
//                     _buildStatCard(
//                       'Score',
//                       '${scorePercentage.round()}%',
//                       Icons.percent,
//                       Colors.blue,
//                     ),
//                     _buildStatCard(
//                       'Points',
//                       '${widget.totalPoints}',
//                       Icons.emoji_events,
//                       Colors.amber,
//                     ),
//                   ],
//                 ),

//                 const SizedBox(height: 30),

//                 // Bouton de fermeture
//                 SizedBox(
//                   width: double.infinity,
//                   child: ElevatedButton(
//                     onPressed: widget.onClose,
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: const Color(0xFF1565C0),
//                       padding: const EdgeInsets.symmetric(vertical: 15),
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(12),
//                       ),
//                     ),
//                     child: const Text(
//                       'Retour aux thèmes',
//                       style: TextStyle(fontSize: 16),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildStatCard(
//     String title,
//     String value,
//     IconData icon,
//     Color color,
//   ) {
//     return Column(
//       children: [
//         Container(
//           padding: const EdgeInsets.all(12),
//           decoration: BoxDecoration(
//             color: color.withOpacity(0.1),
//             shape: BoxShape.circle,
//           ),
//           child: Icon(icon, color: color, size: 24),
//         ),
//         const SizedBox(height: 8),
//         Text(
//           value,
//           style: TextStyle(
//             fontSize: 16,
//             fontWeight: FontWeight.bold,
//             color: color,
//           ),
//         ),
//         Text(title, style: const TextStyle(fontSize: 12, color: Colors.grey)),
//       ],
//     );
//   }
// }


// import 'package:flutter/material.dart';

// class ResultDialog extends StatelessWidget {
//   final int correctAnswers;
//   final int totalQuestions;
//   final int totalPoints;
//   final VoidCallback onClose;

//   const ResultDialog({
//     super.key,
//     required this.correctAnswers,
//     required this.totalQuestions,
//     required this.totalPoints,
//     required this.onClose,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return AlertDialog(
//       title: const Text('Résultats du Quiz'),
//       content: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Text(
//             '$correctAnswers/$totalQuestions réponses correctes',
//             style: const TextStyle(fontSize: 18),
//           ),
//           const SizedBox(height: 10),
//           Text(
//             'Points obtenus: $totalPoints',
//             style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//           ),
//         ],
//       ),
//       actions: [
//         TextButton(
//           onPressed: onClose,
//           child: const Text('Fermer'),
//         ),
//       ],
//     );
//   }
// }



import 'package:flutter/material.dart';

class ResultDialog extends StatelessWidget {
  final int correctAnswers;
  final int totalQuestions;
  final int totalPoints;
  final VoidCallback onClose;

  const ResultDialog({
    super.key,
    required this.correctAnswers,
    required this.totalQuestions,
    required this.totalPoints,
    required this.onClose,
  });

  double get successRate => totalQuestions > 0 ? correctAnswers / totalQuestions : 0;

  Color get backgroundColor {
    if (successRate >= 0.8) return Colors.green.shade50;
    if (successRate >= 0.5) return Colors.orange.shade50;
    return Colors.red.shade50;
  }

  Color get primaryColor {
    if (successRate >= 0.8) return Colors.green;
    if (successRate >= 0.5) return Colors.orange;
    return Colors.red;
  }

  String get resultText {
    if (successRate >= 0.8) return 'Excellent ! 🎉';
    if (successRate >= 0.5) return 'Bon travail ! 👍';
    return 'Continuez à vous entraîner ! 💪';
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Container(
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(20),
        ),
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.emoji_events,
              size: 60,
              color: primaryColor,
            ),
            
            const SizedBox(height: 16),
            
            Text(
              'Quiz Terminé !',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: primaryColor,
              ),
            ),
            
            const SizedBox(height: 8),
            
            Text(
              resultText,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w500,
              ),
              textAlign: TextAlign.center,
            ),
            
            const SizedBox(height: 24),
            
            // Résultats
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: primaryColor.withOpacity(0.3)),
              ),
              child: Column(
                children: [
                  Text(
                    '$correctAnswers/$totalQuestions',
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: primaryColor,
                    ),
                  ),
                  const Text(
                    'Réponses correctes',
                    style: TextStyle(fontSize: 16),
                  ),
                  
                  const SizedBox(height: 12),
                  
                  Text(
                    '$totalPoints points',
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.amber,
                    ),
                  ),
                  const Text(
                    'Score total',
                    style: TextStyle(fontSize: 14),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 24),
            
            // Bouton pour voir les statistiques
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: onClose,
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryColor,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  'Voir mes statistiques',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ),
            
            const SizedBox(height: 8),
            
            // Bouton secondaire (optionnel)
            TextButton(
              onPressed: onClose,
              child: const Text(
                'Fermer',
                style: TextStyle(color: Colors.grey),
              ),
            ),
          ],
        ),
      ),
    );
  }
}