import 'package:flutter/material.dart';
import 'package:quiz_app/models/theme_model.dart';

class ThemeCard extends StatelessWidget {
  final ThemeModel theme;
  final VoidCallback onTap;

  const ThemeCard({
    super.key,
    required this.theme,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 15),
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(15),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: theme.isCompleted ? Colors.green.shade50 : Colors.white,
            borderRadius: BorderRadius.circular(15),
          ),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: theme.isCompleted ? Colors.green : const Color(0xFF1565C0),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  theme.isCompleted ? Icons.check : Icons.library_books,
                  color: Colors.white,
                  size: 20,
                ),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      theme.name,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: theme.isCompleted ? Colors.green.shade800 : const Color(0xFF1565C0),
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      '${theme.answeredQuestions}/${theme.totalQuestions} questions',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),
              ),
              if (theme.isCompleted)
                const Icon(Icons.check_circle, color: Colors.green, size: 24)
              else
                const Icon(Icons.arrow_forward_ios, color: Colors.grey, size: 16),
            ],
          ),
        ),
      ),
    );
  }
}