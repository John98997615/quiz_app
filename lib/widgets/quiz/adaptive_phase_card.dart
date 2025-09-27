import 'package:flutter/material.dart';
import 'package:quiz_app/models/phase_model.dart';

class AdaptivePhaseCard extends StatelessWidget {
  final Phase phase;
  final VoidCallback onTap;

  const AdaptivePhaseCard({
    super.key,
    required this.phase,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return Card(
      margin: const EdgeInsets.only(bottom: 20),
      elevation: 8,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: phase.isCompleted
                  ? [
                      isDark ? Colors.green.shade900 : Colors.green.shade100,
                      isDark ? Colors.green.shade700 : Colors.green.shade300,
                    ]
                  : [
                      isDark ? Colors.blue.shade900 : Colors.blue.shade50,
                      isDark ? Colors.blue.shade700 : Colors.blue.shade100,
                    ],
            ),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: phase.isCompleted 
                          ? Colors.green 
                          : Theme.of(context).colorScheme.primary,
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      '${phase.order}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: Text(
                      phase.name,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).colorScheme.onSurface,
                      ),
                    ),
                  ),
                  if (phase.isCompleted)
                    Icon(Icons.check_circle, 
                         color: Colors.green, size: 30),
                ],
              ),
              // ... reste du code adaptatif
            ],
          ),
        ),
      ),
    );
  }
}