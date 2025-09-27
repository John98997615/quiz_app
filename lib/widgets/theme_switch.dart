import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:quiz_app/providers/theme_provider.dart';

class AnimatedThemeSwitch extends StatefulWidget {
  const AnimatedThemeSwitch({super.key});

  @override
  State<AnimatedThemeSwitch> createState() => _AnimatedThemeSwitchState();
}

class _AnimatedThemeSwitchState extends State<AnimatedThemeSwitch>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _toggleTheme(ThemeProvider themeProvider) {
    if (themeProvider.isDarkMode) {
      _animationController.reverse();
    } else {
      _animationController.forward();
    }
    themeProvider.toggleTheme(!themeProvider.isDarkMode);
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);

    return GestureDetector(
      onTap: () => _toggleTheme(themeProvider),
      child: Container(
        width: 70,
        height: 35,
        padding: const EdgeInsets.all(2),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: LinearGradient(
            colors: themeProvider.isDarkMode
                ? [const Color(0xFFBB86FC), const Color(0xFF03DAC6)]
                : [const Color(0xFF1565C0), const Color(0xFF42A5F5)],
          ),
        ),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
          alignment: themeProvider.isDarkMode 
              ? Alignment.centerRight 
              : Alignment.centerLeft,
          child: Container(
            width: 30,
            height: 30,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.3),
                  blurRadius: 5,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              child: themeProvider.isDarkMode
                  ? const Icon(Icons.nightlight_round, 
                      color: Color(0xFF121212), size: 18)
                  : const Icon(Icons.wb_sunny, 
                      color: Color(0xFFFFA000), size: 18),
            ),
          ),
        ),
      ),
    );
  }
}