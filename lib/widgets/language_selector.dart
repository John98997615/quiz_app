import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:quiz_app/providers/language_provider.dart';

class LanguageSelector extends StatelessWidget {
  const LanguageSelector({super.key});

  @override
  Widget build(BuildContext context) {
    final languageProvider = Provider.of<LanguageProvider>(context);

    return PopupMenuButton<String>(
      icon: const Icon(Icons.language),
      onSelected: (String value) {
        languageProvider.setLocale(Locale(value));
      },
      itemBuilder: (BuildContext context) => [
        PopupMenuItem(
          value: 'fr',
          child: Row(
            children: [
              Text('🇫🇷 Français'),
              if (languageProvider.isFrench) 
                const Icon(Icons.check, color: Colors.green),
            ],
          ),
        ),
        PopupMenuItem(
          value: 'en',
          child: Row(
            children: [
              Text('🇺🇸 English'),
              if (!languageProvider.isFrench) 
                const Icon(Icons.check, color: Colors.green),
            ],
          ),
        ),
      ],
    );
  }
}