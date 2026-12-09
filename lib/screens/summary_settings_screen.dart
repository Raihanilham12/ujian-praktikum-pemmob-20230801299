import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';
import '../constants.dart';
import '../models/book.dart';

class SummarySettingsScreen extends StatelessWidget {
  final List<Book> books;
  final Locale currentLocale;
  final ValueChanged<Locale> onChangeLanguage;

  const SummarySettingsScreen({
    super.key,
    required this.books,
    required this.currentLocale,
    required this.onChangeLanguage,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final activeLanguageCode = Localizations.localeOf(context).languageCode;
    final readCount = Book.countReadBooks(books);
    final unreadCount = Book.countUnreadBooks(books);

    return Scaffold(
      appBar: AppBar(
        title: Text('${AppConstants.studentNim} - ${l10n.summaryAndSettings}'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.readingStatus,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _StatBox(
                        label: l10n.read,
                        count: readCount,
                        color: Colors.teal,
                      ),
                      _StatBox(
                        label: l10n.notRead,
                        count: unreadCount,
                        color: Colors.amber.shade700,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Card(
            child: ListTile(
              leading: const Icon(Icons.language, color: Colors.teal),
              title: Text(l10n.language),
              trailing: SegmentedButton<String>(
                segments: const [
                  ButtonSegment(value: 'en', label: Text('EN')),
                  ButtonSegment(value: 'id', label: Text('ID')),
                ],
                selected: {activeLanguageCode},
                onSelectionChanged: (selection) {
                  onChangeLanguage(Locale(selection.first));
                },
              ),
            ),
          ),
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.studentProfile,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text('NIM: ${AppConstants.studentNim}'),
                  Text('Nama: ${AppConstants.studentName}'),
                  Text('Kategori: ${AppConstants.studentCategory}'),
                  Text('Paket: ${AppConstants.packageName}'),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _StatBox extends StatelessWidget {
  final String label;
  final int count;
  final Color color;

  const _StatBox({
    required this.label,
    required this.count,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          '$count',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
        Text(label),
      ],
    );
  }
}
