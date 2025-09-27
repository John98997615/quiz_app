// import 'package:flutter/material.dart';
// import 'package:quiz_app/models/quiz_session_model.dart';

// class QuestionCard extends StatefulWidget {
//   final Question question;
//   final Function(int) onAnswerSelected;

//   const QuestionCard({
//     super.key,
//     required this.question,
//     required this.onAnswerSelected,
//   });

//   @override
//   State<QuestionCard> createState() => _QuestionCardState();
// }

// class _QuestionCardState extends State<QuestionCard>
//     with SingleTickerProviderStateMixin {
//   late AnimationController _animationController;
//   late Animation<double> _scaleAnimation;
//   int? _selectedChoiceId;
//   bool _showFeedback = false;

//   @override
//   void initState() {
//     super.initState();
//     _animationController = AnimationController(
//       vsync: this,
//       duration: const Duration(milliseconds: 300),
//     );
//     _scaleAnimation = Tween<double>(begin: 0.95, end: 1.0).animate(
//       CurvedAnimation(parent: _animationController, curve: Curves.easeOut),
//     );
//     _animationController.forward();
//   }

//   @override
//   void dispose() {
//     _animationController.dispose();
//     super.dispose();
//   }

//   void _handleAnswerSelection(int choiceId) {
//     if (_selectedChoiceId != null) return; // Empêche multiple sélections

//     setState(() {
//       _selectedChoiceId = choiceId;
//       _showFeedback = true;
//     });

//     // Attend l'animation puis notifie le parent
//     Future.delayed(const Duration(milliseconds: 1500), () {
//       widget.onAnswerSelected(choiceId);
//     });
//   }

//   Color _getChoiceColor(Choice choice) {
//     if (_selectedChoiceId == null) return Colors.white;

//     if (choice.id == _selectedChoiceId) {
//       return choice.isCorrect ? Colors.green.shade100 : Colors.red.shade100;
//     }

//     if (choice.isCorrect && _showFeedback) {
//       return Colors.green.shade50;
//     }

//     return Colors.white;
//   }

//   Color _getChoiceTextColor(Choice choice) {
//     if (_selectedChoiceId == null) return Colors.black;

//     if (choice.id == _selectedChoiceId) {
//       return choice.isCorrect ? Colors.green.shade800 : Colors.red.shade800;
//     }

//     if (choice.isCorrect && _showFeedback) {
//       return Colors.green.shade800;
//     }

//     return Colors.black;
//   }

//   IconData? _getChoiceIcon(Choice choice) {
//     if (_selectedChoiceId == null) return null;

//     if (choice.id == _selectedChoiceId) {
//       return choice.isCorrect ? Icons.check_circle : Icons.cancel;
//     }

//     if (choice.isCorrect && _showFeedback) {
//       return Icons.check_circle;
//     }

//     return null;
//   }

//   Color _getChoiceIconColor(Choice choice) {
//     if (_selectedChoiceId == null) return Colors.transparent;

//     if (choice.id == _selectedChoiceId) {
//       return choice.isCorrect ? Colors.green : Colors.red;
//     }

//     if (choice.isCorrect && _showFeedback) {
//       return Colors.green;
//     }

//     return Colors.transparent;
//   }

//   @override
//   Widget build(BuildContext context) {
//     return ScaleTransition(
//       scale: _scaleAnimation,
//       child: Container(
//         padding: const EdgeInsets.all(20),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // En-tête de la question
//             Container(
//               padding: const EdgeInsets.all(16),
//               decoration: BoxDecoration(
//                 color: Colors.white,
//                 borderRadius: BorderRadius.circular(15),
//                 boxShadow: [
//                   BoxShadow(
//                     color: Colors.blue.shade100,
//                     blurRadius: 10,
//                     offset: const Offset(0, 5),
//                   ),
//                 ],
//               ),
//               child: Row(
//                 children: [
//                   Container(
//                     width: 40,
//                     height: 40,
//                     decoration: BoxDecoration(
//                       color: const Color(0xFF1565C0),
//                       shape: BoxShape.circle,
//                     ),
//                     child: const Icon(
//                       Icons.help_outline,
//                       color: Colors.white,
//                       size: 20,
//                     ),
//                   ),
//                   const SizedBox(width: 15),
//                   Expanded(
//                     child: Text(
//                       widget.question.questionText,
//                       style: const TextStyle(
//                         fontSize: 18,
//                         fontWeight: FontWeight.w600,
//                         color: Color(0xFF1565C0),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),

//             const SizedBox(height: 20),

//             // Points de la question
//             Container(
//               padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
//               decoration: BoxDecoration(
//                 color: Colors.amber.shade100,
//                 borderRadius: BorderRadius.circular(20),
//               ),
//               child: Text(
//                 '${widget.question.points} points',
//                 style: const TextStyle(
//                   fontWeight: FontWeight.bold,
//                   color: Color.fromARGB(255, 255, 145, 0),
//                 ),
//               ),
//             ),

//             const SizedBox(height: 20),

//             // Choices avec animations
//             Expanded(
//               child: ListView.builder(
//                 itemCount: widget.question.choices.length,
//                 itemBuilder: (context, index) {
//                   final choice = widget.question.choices[index];

//                   return AnimatedContainer(
//                     duration: const Duration(milliseconds: 500),
//                     margin: const EdgeInsets.only(bottom: 12),
//                     child: Card(
//                       elevation: 3,
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(12),
//                       ),
//                       child: InkWell(
//                         onTap: () => _handleAnswerSelection(choice.id),
//                         borderRadius: BorderRadius.circular(12),
//                         child: Container(
//                           padding: const EdgeInsets.all(16),
//                           decoration: BoxDecoration(
//                             color: _getChoiceColor(choice),
//                             borderRadius: BorderRadius.circular(12),
//                             border: _selectedChoiceId == choice.id
//                                 ? Border.all(
//                                     color: choice.isCorrect
//                                         ? Colors.green
//                                         : Colors.red,
//                                     width: 2,
//                                   )
//                                 : null,
//                           ),
//                           child: Row(
//                             children: [
//                               AnimatedContainer(
//                                 duration: const Duration(milliseconds: 300),
//                                 width: 24,
//                                 height: 24,
//                                 decoration: BoxDecoration(
//                                   color: _selectedChoiceId == choice.id
//                                       ? (choice.isCorrect
//                                             ? Colors.green
//                                             : Colors.red)
//                                       : Colors.grey.shade300,
//                                   shape: BoxShape.circle,
//                                 ),
//                                 child: _selectedChoiceId == choice.id
//                                     ? Icon(
//                                         choice.isCorrect
//                                             ? Icons.check
//                                             : Icons.close,
//                                         color: Colors.white,
//                                         size: 16,
//                                       )
//                                     : null,
//                               ),
//                               const SizedBox(width: 15),
//                               Expanded(
//                                 child: Text(
//                                   choice.choiceText,
//                                   style: TextStyle(
//                                     fontSize: 16,
//                                     fontWeight: FontWeight.w500,
//                                     color: _getChoiceTextColor(choice),
//                                   ),
//                                 ),
//                               ),
//                               AnimatedOpacity(
//                                 opacity: _getChoiceIcon(choice) != null
//                                     ? 1.0
//                                     : 0.0,
//                                 duration: const Duration(milliseconds: 300),
//                                 child: Icon(
//                                   _getChoiceIcon(choice),
//                                   color: _getChoiceIconColor(choice),
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ),
//                     ),
//                   );
//                 },
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }




import 'package:flutter/material.dart';
import 'package:quiz_app/models/quiz_session_model.dart';

class QuestionCard extends StatefulWidget {
  final Question question;
  final Function(int) onAnswerSelected;
  final bool isEnabled;

  const QuestionCard({
    super.key,
    required this.question,
    required this.onAnswerSelected,
    this.isEnabled = true,
  });

  @override
  State<QuestionCard> createState() => _QuestionCardState();
}

class _QuestionCardState extends State<QuestionCard> {
  int? _selectedChoiceId;
  bool _answerSubmitted = false;

  @override
  void initState() {
    super.initState();
    if (widget.question.isAnswered) {
      _selectedChoiceId = widget.question.userAnswerId;
      _answerSubmitted = true;
    }
  }

  @override
  void didUpdateWidget(QuestionCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    
    if (oldWidget.question.id != widget.question.id) {
      _selectedChoiceId = widget.question.userAnswerId;
      _answerSubmitted = widget.question.isAnswered;
    }
  }

  void _handleAnswerSelection(int choiceId) {
    if (!widget.isEnabled || _answerSubmitted) return;

    setState(() {
      _selectedChoiceId = choiceId;
      _answerSubmitted = true;
    });

    Future.delayed(const Duration(milliseconds: 1500), () {
      if (mounted) {
        widget.onAnswerSelected(choiceId);
      }
    });
  }

  Color _getChoiceColor(Choice choice) {
    if (!_answerSubmitted) {
      return _selectedChoiceId == choice.id 
          ? Colors.blue.shade100 
          : Colors.white;
    }

    if (choice.isCorrect) {
      return Colors.green.shade100;
    }

    if (_selectedChoiceId == choice.id && !choice.isCorrect) {
      return Colors.red.shade100;
    }

    return Colors.white;
  }

  Color _getChoiceTextColor(Choice choice) {
    if (!_answerSubmitted) {
      return _selectedChoiceId == choice.id 
          ? Colors.blue.shade900 
          : Colors.black;
    }

    if (choice.isCorrect) {
      return Colors.white;
    }

    if (_selectedChoiceId == choice.id) {
      return Colors.white;
    }

    return Colors.black;
  }

  Color _getChoiceBorderColor(Choice choice) {
    if (!_answerSubmitted) {
      return _selectedChoiceId == choice.id 
          ? Colors.blue.shade600 
          : Colors.grey.shade300;
    }

    if (choice.isCorrect) {
      return Colors.green;
    }

    if (_selectedChoiceId == choice.id && !choice.isCorrect) {
      return Colors.red;
    }

    return Colors.grey.shade300;
  }

  Widget _buildChoiceIndicator(Choice choice) {
    if (!_answerSubmitted) {
      return Container(
        width: 24,
        height: 24,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            color: _selectedChoiceId == choice.id 
                ? Colors.blue.shade600 
                : Colors.grey.shade400,
            width: 2,
          ),
          color: _selectedChoiceId == choice.id 
              ? Colors.blue.shade600 
              : Colors.transparent,
        ),
        child: _selectedChoiceId == choice.id
            ? const Icon(Icons.check, size: 16, color: Colors.white)
            : null,
      );
    }

    if (choice.isCorrect) {
      return const Icon(Icons.check_circle, color: Colors.green, size: 24);
    }

    if (_selectedChoiceId == choice.id && !choice.isCorrect) {
      return const Icon(Icons.cancel, color: Colors.red, size: 24);
    }

    return Container(
      width: 24,
      height: 24,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: Colors.grey.shade400, width: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
              boxShadow: [
                BoxShadow(
                  color: Colors.blue.shade100,
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: const BoxDecoration(
                    color: Color(0xFF1565C0),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.help_outline,
                    color: Colors.white,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: Text(
                    widget.question.questionText,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF1565C0),
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.amber.shade100,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              '${widget.question.points} points',
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: Color.fromARGB(255, 255, 145, 0),
              ),
            ),
          ),

          const SizedBox(height: 20),

          ...widget.question.choices.map((choice) {
            return Card(
              elevation: 3,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
                side: BorderSide(
                  color: _getChoiceBorderColor(choice),
                  width: 2,
                ),
              ),
              child: InkWell(
                onTap: () => _handleAnswerSelection(choice.id),
                borderRadius: BorderRadius.circular(12),
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: _getChoiceColor(choice),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      _buildChoiceIndicator(choice),
                      const SizedBox(width: 15),
                      Expanded(
                        child: Text(
                          choice.choiceText,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: _getChoiceTextColor(choice),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}