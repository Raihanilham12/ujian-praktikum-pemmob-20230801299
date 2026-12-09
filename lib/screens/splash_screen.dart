import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';
import '../constants.dart';
import 'home_screen.dart';

class SplashScreen extends StatelessWidget {
  final bool isDarkMode;
  final VoidCallback onToggleTheme;
  final Locale currentLocale;
  final ValueChanged<Locale> onChangeLanguage;

  const SplashScreen({
    super.key,
    required this.isDarkMode,
    required this.onToggleTheme,
    required this.currentLocale,
    required this.onChangeLanguage,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.menu_book_rounded, size: 96, color: Colors.teal),
              const SizedBox(height: 24),
              Text(
                '${AppConstants.studentNim} -${l10n.bookCatalog}',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Colors.teal,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                '${AppConstants.studentName}\n(${AppConstants.studentCategory})',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              const SizedBox(height: 32),
              FilledButton.icon(
                style: FilledButton.styleFrom(
                  backgroundColor: Colors.teal,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 28,
                    vertical: 14,
                  ),
                ),
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (_) => HomeScreen(
                        isDarkMode: isDarkMode,
                        onToggleTheme: onToggleTheme,
                        currentLocale: currentLocale,
                        onChangeLanguage: onChangeLanguage,
                      ),
                    ),
                  );
                },
                icon: const Icon(Icons.arrow_forward),
                label: Text(l10n.enterApp),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
