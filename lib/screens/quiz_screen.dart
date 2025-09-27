// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:quiz_app/models/quiz_session_model.dart';
// import 'package:quiz_app/providers/quiz_session_provider.dart';
// import 'package:quiz_app/widgets/quiz/question_card.dart';
// import 'package:quiz_app/widgets/quiz/result_dialog.dart';

// class QuizScreen extends StatefulWidget {
//   final int themeId;
//   final String themeName;

//   const QuizScreen({super.key, required this.themeId, required this.themeName});

//   @override
//   State<QuizScreen> createState() => _QuizScreenState();
// }

// class _QuizScreenState extends State<QuizScreen> {
//   bool _showResultsDialog = false;
//   bool _isNavigating = false;
//   bool _isProcessingAnswer = false;

//   @override
//   void initState() {
//     super.initState();
//     _initializeQuiz();
//   }

//   void _initializeQuiz() {
//     final simulatedQuestions = [
//       Question(
//         id: 1,
//         questionText: "Quel est le système de numération utilisé par les ordinateurs ?",
//         points: 5,
//         choices: [
//           Choice(id: 1, choiceText: "Système décimal", isCorrect: false),
//           Choice(id: 2, choiceText: "Système binaire", isCorrect: true),
//           Choice(id: 3, choiceText: "Système hexadécimal", isCorrect: false),
//           Choice(id: 4, choiceText: "Système octal", isCorrect: false),
//         ],
//       ),
//       Question(
//         id: 2,
//         questionText: "Combien vaut 1010 en binaire en décimal ?",
//         points: 5,
//         choices: [
//           Choice(id: 5, choiceText: "8", isCorrect: false),
//           Choice(id: 6, choiceText: "10", isCorrect: true),
//           Choice(id: 7, choiceText: "12", isCorrect: false),
//           Choice(id: 8, choiceText: "15", isCorrect: false),
//         ],
//       ),
//       Question(
//         id: 3,
//         questionText: "Quelle boucle est utilisée quand on connaît le nombre d'itérations ?",
//         points: 5,
//         choices: [
//           Choice(id: 9, choiceText: "Boucle while", isCorrect: false),
//           Choice(id: 10, choiceText: "Boucle for", isCorrect: true),
//           Choice(id: 11, choiceText: "Boucle do-while", isCorrect: false),
//         ],
//       ),
//     ];

//     final quizProvider = Provider.of<QuizSessionProvider>(
//       context,
//       listen: false,
//     );
//     quizProvider.startNewSession(
//       widget.themeId,
//       widget.themeName,
//       simulatedQuestions,
//     );
//   }

//   void _showResults() {
//     if (_showResultsDialog || _isNavigating) return;

//     _showResultsDialog = true;
//     _isNavigating = true;

//     final quizProvider = Provider.of<QuizSessionProvider>(
//       context,
//       listen: false,
//     );
//     final session = quizProvider.currentSession!;

//     print('🏁 Affichage des résultats: ${session.correctAnswers}/${session.totalQuestions}');

//     Future.delayed(const Duration(milliseconds: 500), () {
//       if (mounted && _showResultsDialog) {
//         showDialog(
//           context: context,
//           barrierDismissible: false,
//           builder: (context) => ResultDialog(
//             correctAnswers: session.correctAnswers,
//             totalQuestions: session.totalQuestions,
//             totalPoints: session.totalPoints,
//             onClose: _returnToThemesScreen,
//           ),
//         );
//       }
//     });
//   }

//   void _returnToThemesScreen() {
//     if (_isNavigating) return;
    
//     _isNavigating = true;
//     final quizProvider = Provider.of<QuizSessionProvider>(
//       context,
//       listen: false,
//     );
    
//     print('🔙 Retour aux thèmes');
    
//     // Fermer le dialogue
//     if (Navigator.of(context).canPop()) {
//       Navigator.of(context).pop();
//     }
    
//     // Reset de la session
//     quizProvider.resetSession();
    
//     // Retour aux thèmes
//     Future.delayed(const Duration(milliseconds: 300), () {
//       if (mounted) {
//         Navigator.of(context).pop();
//       }
//     });
//   }

//   void _onAnswerSelected(int choiceId) {
//     if (_isProcessingAnswer) return;
    
//     _isProcessingAnswer = true;
//     print('🎯 Réponse sélectionnée: $choiceId');
    
//     final quizProvider = Provider.of<QuizSessionProvider>(
//       context,
//       listen: false,
//     );
    
//     quizProvider.submitAnswer(choiceId).then((_) {
//       Future.delayed(const Duration(milliseconds: 2000), () {
//         if (mounted) {
//           _isProcessingAnswer = false;
//         }
//       });
//     }).catchError((error) {
//       if (mounted) {
//         _isProcessingAnswer = false;
//       }
//       print('❌ Erreur lors de la soumission: $error');
//     });
//   }

//   Widget _buildProgressIndicator(QuizSession session) {
//     return Container(
//       width: double.infinity,
//       height: 6,
//       margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
//       child: Stack(
//         children: [
//           Container(
//             width: double.infinity,
//             height: 6,
//             decoration: BoxDecoration(
//               color: Colors.grey.shade300,
//               borderRadius: BorderRadius.circular(3),
//             ),
//           ),
//           AnimatedContainer(
//             duration: const Duration(milliseconds: 500),
//             curve: Curves.easeOut,
//             width: MediaQuery.of(context).size.width * session.progress,
//             height: 6,
//             decoration: BoxDecoration(
//               gradient: const LinearGradient(
//                 colors: [Color(0xFF1565C0), Color(0xFF42A5F5)],
//               ),
//               borderRadius: BorderRadius.circular(3),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   PreferredSizeWidget _buildAppBar(QuizSession session) {
//     return AppBar(
//       title: Text(widget.themeName),
//       backgroundColor: Theme.of(context).colorScheme.primary,
//       foregroundColor: Colors.white,
//       elevation: 0,
//       actions: [
//         Padding(
//           padding: const EdgeInsets.only(right: 16.0, top: 8.0),
//           child: Container(
//             padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
//             decoration: BoxDecoration(
//               color: Colors.white.withOpacity(0.2),
//               borderRadius: BorderRadius.circular(20),
//             ),
//             child: Text(
//               '${session.currentQuestionIndex + 1}/${session.totalQuestions}',
//               style: const TextStyle(
//                 color: Colors.white,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _buildCurrentQuestion(QuizSession session, QuizSessionProvider quizProvider) {
//     if (!session.hasCurrentQuestion) {
//       return const Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             CircularProgressIndicator(),
//             SizedBox(height: 16),
//             Text('Calcul des résultats...'),
//           ],
//         ),
//       );
//     }

//     return QuestionCard(
//       question: session.currentQuestion,
//       onAnswerSelected: _onAnswerSelected,
//       // isEnabled: !_isProcessingAnswer,
//     );
//   }

//   Widget _buildPointsDisplay(QuizSession session) {
//     return Container(
//       padding: const EdgeInsets.all(16),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           const Icon(Icons.emoji_events, color: Colors.amber, size: 24),
//           const SizedBox(width: 8),
//           Text(
//             '${session.totalPoints} points',
//             style: const TextStyle(
//               fontSize: 18,
//               fontWeight: FontWeight.bold,
//               color: Color(0xFF1565C0),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Consumer<QuizSessionProvider>(
//       builder: (context, quizProvider, child) {
//         final session = quizProvider.currentSession;

//         if (session == null) {
//           return const Scaffold(
//             body: Center(
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   CircularProgressIndicator(),
//                   SizedBox(height: 16),
//                   Text('Chargement du quiz...'),
//                 ],
//               ),
//             ),
//           );
//         }

//         if (session.isComplete && !_showResultsDialog && !_isNavigating) {
//           WidgetsBinding.instance.addPostFrameCallback((_) {
//             if (mounted && !_showResultsDialog && !_isNavigating) {
//               _showResults();
//             }
//           });
//         }

//         return Scaffold(
//           appBar: _buildAppBar(session),
//           body: Container(
//             decoration: const BoxDecoration(
//               gradient: LinearGradient(
//                 begin: Alignment.topCenter,
//                 end: Alignment.bottomCenter,
//                 colors: [Color(0xFFE3F2FD), Color(0xFFBBDEFB)],
//               ),
//             ),
//             child: Column(
//               children: [
//                 _buildProgressIndicator(session),
//                 Expanded(child: _buildCurrentQuestion(session, quizProvider)),
//                 _buildPointsDisplay(session),
//               ],
//             ),
//           ),
//         );
//       },
//     );
//   }

//   @override
//   void dispose() {
//     _showResultsDialog = false;
//     _isNavigating = false;
//     _isProcessingAnswer = false;
//     super.dispose();
//   }
// }



// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:quiz_app/models/quiz_session_model.dart';
// import 'package:quiz_app/providers/quiz_session_provider.dart';
// import 'package:quiz_app/widgets/quiz/question_card.dart';
// import 'package:quiz_app/widgets/quiz/result_dialog.dart';

// class QuizScreen extends StatefulWidget {
//   final int themeId;
//   final String themeName;

//   const QuizScreen({super.key, required this.themeId, required this.themeName});

//   @override
//   State<QuizScreen> createState() => _QuizScreenState();
// }

// class _QuizScreenState extends State<QuizScreen> {
//   bool _showResultsDialog = false;
//   bool _resultsRequested = false;

//   @override
//   void initState() {
//     super.initState();
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       _initializeQuiz();
//     });
//   }

//   void _initializeQuiz() {
//     final simulatedQuestions = [
//       Question(
//         id: 1,
//         questionText: "Quel est le système de numération utilisé par les ordinateurs ?",
//         points: 5,
//         choices: [
//           Choice(id: 1, choiceText: "Système décimal", isCorrect: false),
//           Choice(id: 2, choiceText: "Système binaire", isCorrect: true),
//           Choice(id: 3, choiceText: "Système hexadécimal", isCorrect: false),
//           Choice(id: 4, choiceText: "Système octal", isCorrect: false),
//         ],
//       ),
//       Question(
//         id: 2,
//         questionText: "Combien vaut 1010 en binaire en décimal ?",
//         points: 5,
//         choices: [
//           Choice(id: 5, choiceText: "8", isCorrect: false),
//           Choice(id: 6, choiceText: "10", isCorrect: true),
//           Choice(id: 7, choiceText: "12", isCorrect: false),
//           Choice(id: 8, choiceText: "15", isCorrect: false),
//         ],
//       ),
//       Question(
//         id: 3,
//         questionText: "Quelle boucle est utilisée quand on connaît le nombre d'itérations ?",
//         points: 5,
//         choices: [
//           Choice(id: 9, choiceText: "Boucle while", isCorrect: false),
//           Choice(id: 10, choiceText: "Boucle for", isCorrect: true),
//           Choice(id: 11, choiceText: "Boucle do-while", isCorrect: false),
//         ],
//       ),
//     ];

//     final quizProvider = Provider.of<QuizSessionProvider>(
//       context,
//       listen: false,
//     );
//     quizProvider.startNewSession(
//       widget.themeId,
//       widget.themeName,
//       simulatedQuestions,
//     );
//   }

//   void _showResults() {
//     if (_showResultsDialog || _resultsRequested) return;

//     _resultsRequested = true;

//     final quizProvider = Provider.of<QuizSessionProvider>(
//       context,
//       listen: false,
//     );
//     final session = quizProvider.currentSession!;

//     print('🏁 Affichage des résultats: ${session.correctAnswers}/${session.totalQuestions}');

//     Future.delayed(const Duration(milliseconds: 300), () {
//       if (mounted && !_showResultsDialog) {
//         setState(() {
//           _showResultsDialog = true;
//         });
        
//         showDialog(
//           context: context,
//           barrierDismissible: false,
//           builder: (context) => ResultDialog(
//             correctAnswers: session.correctAnswers,
//             totalQuestions: session.totalQuestions,
//             totalPoints: session.totalPoints,
//             onClose: _returnToThemesScreen,
//           ),
//         ).then((_) {
//           if (mounted) {
//             setState(() {
//               _showResultsDialog = false;
//               _resultsRequested = false;
//             });
//           }
//         });
//       }
//     });
//   }

//   void _returnToThemesScreen() {
//     final quizProvider = Provider.of<QuizSessionProvider>(
//       context,
//       listen: false,
//     );
    
//     print('🔙 Retour aux thèmes');
//     quizProvider.resetSession();
//     Navigator.of(context).pop();
//   }

//   void _onAnswerSelected(int choiceId) {
//     final quizProvider = Provider.of<QuizSessionProvider>(
//       context,
//       listen: false,
//     );
//     quizProvider.submitAnswer(choiceId);
//   }

//   Widget _buildProgressIndicator(QuizSession session) {
//     return Container(
//       width: double.infinity,
//       height: 6,
//       margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
//       child: Stack(
//         children: [
//           Container(
//             width: double.infinity,
//             height: 6,
//             decoration: BoxDecoration(
//               color: Colors.grey.shade300,
//               borderRadius: BorderRadius.circular(3),
//             ),
//           ),
//           AnimatedContainer(
//             duration: const Duration(milliseconds: 500),
//             curve: Curves.easeOut,
//             width: MediaQuery.of(context).size.width * session.progress,
//             height: 6,
//             decoration: BoxDecoration(
//               gradient: const LinearGradient(
//                 colors: [Color(0xFF1565C0), Color(0xFF42A5F5)],
//               ),
//               borderRadius: BorderRadius.circular(3),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   PreferredSizeWidget _buildAppBar(QuizSession session) {
//     return AppBar(
//       title: Text(widget.themeName),
//       backgroundColor: Theme.of(context).colorScheme.primary,
//       foregroundColor: Colors.white,
//       elevation: 0,
//       actions: [
//         Padding(
//           padding: const EdgeInsets.only(right: 16.0, top: 8.0),
//           child: Container(
//             padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
//             decoration: BoxDecoration(
//               color: Colors.white.withOpacity(0.2),
//               borderRadius: BorderRadius.circular(20),
//             ),
//             child: Text(
//               '${session.currentQuestionIndex + 1}/${session.totalQuestions}',
//               style: const TextStyle(
//                 color: Colors.white,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _buildCurrentQuestion(QuizSession session) {
//     if (!session.hasCurrentQuestion) {
//       return const Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             CircularProgressIndicator(),
//             SizedBox(height: 16),
//             Text('Calcul des résultats...'),
//           ],
//         ),
//       );
//     }

//     return QuestionCard(
//       question: session.currentQuestion,
//       onAnswerSelected: _onAnswerSelected,
//       isEnabled: !session.currentQuestion.isAnswered,
//     );
//   }

//   Widget _buildPointsDisplay(QuizSession session) {
//     return Container(
//       padding: const EdgeInsets.all(16),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           const Icon(Icons.emoji_events, color: Colors.amber, size: 24),
//           const SizedBox(width: 8),
//           Text(
//             '${session.totalPoints} points',
//             style: const TextStyle(
//               fontSize: 18,
//               fontWeight: FontWeight.bold,
//               color: Color(0xFF1565C0),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Consumer<QuizSessionProvider>(
//       builder: (context, quizProvider, child) {
//         final session = quizProvider.currentSession;

//         if (session == null) {
//           return const Scaffold(
//             body: Center(
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   CircularProgressIndicator(),
//                   SizedBox(height: 16),
//                   Text('Chargement du quiz...'),
//                 ],
//               ),
//             ),
//           );
//         }

//         if (session.isComplete && !_resultsRequested) {
//           WidgetsBinding.instance.addPostFrameCallback((_) {
//             if (mounted && !_resultsRequested) {
//               _showResults();
//             }
//           });
//         }

//         return Scaffold(
//           appBar: _buildAppBar(session),
//           body: Container(
//             decoration: const BoxDecoration(
//               gradient: LinearGradient(
//                 begin: Alignment.topCenter,
//                 end: Alignment.bottomCenter,
//                 colors: [Color(0xFFE3F2FD), Color(0xFFBBDEFB)],
//               ),
//             ),
//             child: Column(
//               children: [
//                 _buildProgressIndicator(session),
//                 Expanded(
//                   child: SingleChildScrollView(
//                     child: _buildCurrentQuestion(session),
//                   ),
//                 ),
//                 _buildPointsDisplay(session),
//               ],
//             ),
//           ),
//         );
//       },
//     );
//   }

//   @override
//   void dispose() {
//     _showResultsDialog = false;
//     _resultsRequested = false;
//     super.dispose();
//   }
// }



import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:quiz_app/models/quiz_session_model.dart';
import 'package:quiz_app/providers/quiz_session_provider.dart';
import 'package:quiz_app/screens/stats_screen.dart'; // AJOUT: Import de StatsScreen
import 'package:quiz_app/widgets/quiz/question_card.dart';
import 'package:quiz_app/widgets/quiz/result_dialog.dart';

class QuizScreen extends StatefulWidget {
  final int themeId;
  final String themeName;

  const QuizScreen({super.key, required this.themeId, required this.themeName});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  bool _showResultsDialog = false;
  bool _resultsRequested = false;
  bool _redirectingToStats = false; // AJOUT: Pour éviter les redirections multiples

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _initializeQuiz();
    });
  }

  void _initializeQuiz() {
    final simulatedQuestions = [
      Question(
        id: 1,
        questionText: "Quel est le système de numération utilisé par les ordinateurs ?",
        points: 5,
        choices: [
          Choice(id: 1, choiceText: "Système décimal", isCorrect: false),
          Choice(id: 2, choiceText: "Système binaire", isCorrect: true),
          Choice(id: 3, choiceText: "Système hexadécimal", isCorrect: false),
          Choice(id: 4, choiceText: "Système octal", isCorrect: false),
        ],
      ),
      Question(
        id: 2,
        questionText: "Combien vaut 1010 en binaire en décimal ?",
        points: 5,
        choices: [
          Choice(id: 5, choiceText: "8", isCorrect: false),
          Choice(id: 6, choiceText: "10", isCorrect: true),
          Choice(id: 7, choiceText: "12", isCorrect: false),
          Choice(id: 8, choiceText: "15", isCorrect: false),
        ],
      ),
      Question(
        id: 3,
        questionText: "Quelle boucle est utilisée quand on connaît le nombre d'itérations ?",
        points: 5,
        choices: [
          Choice(id: 9, choiceText: "Boucle while", isCorrect: false),
          Choice(id: 10, choiceText: "Boucle for", isCorrect: true),
          Choice(id: 11, choiceText: "Boucle do-while", isCorrect: false),
        ],
      ),
    ];

    final quizProvider = Provider.of<QuizSessionProvider>(
      context,
      listen: false,
    );
    quizProvider.startNewSession(
      widget.themeId,
      widget.themeName,
      simulatedQuestions,
    );
  }

  void _showResults() {
    if (_showResultsDialog || _resultsRequested || _redirectingToStats) return;

    _resultsRequested = true;

    final quizProvider = Provider.of<QuizSessionProvider>(
      context,
      listen: false,
    );
    final session = quizProvider.currentSession!;

    print('🏁 Affichage des résultats: ${session.correctAnswers}/${session.totalQuestions}');

    Future.delayed(const Duration(milliseconds: 300), () {
      if (mounted && !_showResultsDialog && !_redirectingToStats) {
        setState(() {
          _showResultsDialog = true;
        });
        
        showDialog(
          context: context,
          barrierDismissible: false,
          builder: (context) => ResultDialog(
            correctAnswers: session.correctAnswers,
            totalQuestions: session.totalQuestions,
            totalPoints: session.totalPoints,
            onClose: _redirectToStatsScreen, // MODIFICATION: Redirection vers les stats
          ),
        ).then((_) {
          if (mounted) {
            setState(() {
              _showResultsDialog = false;
              _resultsRequested = false;
            });
          }
        });
      }
    });
  }

  // NOUVELLE MÉTHODE: Redirection vers la page des statistiques
  void _redirectToStatsScreen() {
    if (_redirectingToStats) return;
    
    _redirectingToStats = true;
    
    final quizProvider = Provider.of<QuizSessionProvider>(
      context,
      listen: false,
    );
    
    print('📊 Redirection vers les statistiques');
    
    // Reset de la session
    quizProvider.resetSession();
    
    // Naviguer vers StatsScreen en remplaçant toute la pile de navigation
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (context) => const StatsScreen()),
      (route) => false, // Supprime toutes les routes précédentes
    );
  }

  // ANCIENNE MÉTHODE (gardée pour référence)
  void _returnToThemesScreen() {
    final quizProvider = Provider.of<QuizSessionProvider>(
      context,
      listen: false,
    );
    
    print('🔙 Retour aux thèmes');
    quizProvider.resetSession();
    Navigator.of(context).pop();
  }

  void _onAnswerSelected(int choiceId) {
    final quizProvider = Provider.of<QuizSessionProvider>(
      context,
      listen: false,
    );
    quizProvider.submitAnswer(choiceId);
  }

  Widget _buildProgressIndicator(QuizSession session) {
    return Container(
      width: double.infinity,
      height: 6,
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Stack(
        children: [
          Container(
            width: double.infinity,
            height: 6,
            decoration: BoxDecoration(
              color: Colors.grey.shade300,
              borderRadius: BorderRadius.circular(3),
            ),
          ),
          AnimatedContainer(
            duration: const Duration(milliseconds: 500),
            curve: Curves.easeOut,
            width: MediaQuery.of(context).size.width * session.progress,
            height: 6,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF1565C0), Color(0xFF42A5F5)],
              ),
              borderRadius: BorderRadius.circular(3),
            ),
          ),
        ],
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(QuizSession session) {
    return AppBar(
      title: Text(widget.themeName),
      backgroundColor: Theme.of(context).colorScheme.primary,
      foregroundColor: Colors.white,
      elevation: 0,
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: 16.0, top: 8.0),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              '${session.currentQuestionIndex + 1}/${session.totalQuestions}',
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildCurrentQuestion(QuizSession session) {
    if (!session.hasCurrentQuestion) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(),
            SizedBox(height: 16),
            Text('Calcul des résultats...'),
          ],
        ),
      );
    }

    return QuestionCard(
      question: session.currentQuestion,
      onAnswerSelected: _onAnswerSelected,
      isEnabled: !session.currentQuestion.isAnswered,
    );
  }

  Widget _buildPointsDisplay(QuizSession session) {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.emoji_events, color: Colors.amber, size: 24),
          const SizedBox(width: 8),
          Text(
            '${session.totalPoints} points',
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1565C0),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<QuizSessionProvider>(
      builder: (context, quizProvider, child) {
        final session = quizProvider.currentSession;

        if (session == null) {
          return const Scaffold(
            body: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(),
                  SizedBox(height: 16),
                  Text('Chargement du quiz...'),
                ],
              ),
            ),
          );
        }

        if (session.isComplete && !_resultsRequested && !_redirectingToStats) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted && !_resultsRequested && !_redirectingToStats) {
              _showResults();
            }
          });
        }

        return Scaffold(
          appBar: _buildAppBar(session),
          body: Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0xFFE3F2FD), Color(0xFFBBDEFB)],
              ),
            ),
            child: Column(
              children: [
                _buildProgressIndicator(session),
                Expanded(
                  child: SingleChildScrollView(
                    child: _buildCurrentQuestion(session),
                  ),
                ),
                _buildPointsDisplay(session),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  void dispose() {
    _showResultsDialog = false;
    _resultsRequested = false;
    _redirectingToStats = false;
    super.dispose();
  }
}