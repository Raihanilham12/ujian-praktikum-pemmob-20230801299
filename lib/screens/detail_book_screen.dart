import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';
import '../constants.dart';
import '../models/book.dart';

class DetailBookScreen extends StatefulWidget {
  final Book book;

  const DetailBookScreen({super.key, required this.book});

  @override
  State<DetailBookScreen> createState() => _DetailBookScreenState();
}

class _DetailBookScreenState extends State<DetailBookScreen> {
  bool _hasChanged = false;

  void _toggleReadStatus() {
    setState(() {
      widget.book.isRead = !widget.book.isRead;
      _hasChanged = true;
    });
    final l10n = AppLocalizations.of(context)!;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          '${l10n.readingStatus}: ${widget.book.isRead ? l10n.read : l10n.notRead}',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) {
          Navigator.pop(context, _hasChanged);
        }
      },
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => Navigator.pop(context, _hasChanged),
          ),
          title: Text('${AppConstants.studentNim} - ${widget.book.title}'),
        ),
        body: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.book.title,
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text('${l10n.author}: ${widget.book.author}'),
              const Divider(height: 28),
              Text(
                l10n.description,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 4),
              Text(
                widget.book.description.isEmpty ? '-' : widget.book.description,
              ),
              const SizedBox(height: 16),
              Text(
                '${l10n.location}: ${widget.book.latitude}, ${widget.book.longitude}',
                style: const TextStyle(fontWeight: FontWeight.w500),
              ),
              const SizedBox(height: 16),
              Chip(
                backgroundColor: widget.book.isRead
                    ? Colors.teal.shade100
                    : Colors.orange.shade100,
                label: Text(
                  '${l10n.readingStatus}: ${widget.book.isRead ? l10n.read : l10n.notRead}',
                  style: TextStyle(
                    color: widget.book.isRead
                        ? Colors.teal.shade900
                        : Colors.orange.shade900,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  style: FilledButton.styleFrom(backgroundColor: Colors.teal),
                  onPressed: _toggleReadStatus,
                  icon: const Icon(Icons.sync),
                  label: Text(l10n.toggleStatus),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
