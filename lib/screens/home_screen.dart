import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';
import '../constants.dart';
import '../models/book.dart';
import '../services/api_service.dart';
import '../services/storage_service.dart';
import 'add_book_screen.dart';
import 'detail_book_screen.dart';
import 'summary_settings_screen.dart';

class HomeScreen extends StatefulWidget {
  final bool isDarkMode;
  final VoidCallback onToggleTheme;
  final Locale currentLocale;
  final ValueChanged<Locale> onChangeLanguage;

  const HomeScreen({
    super.key,
    required this.isDarkMode,
    required this.onToggleTheme,
    required this.currentLocale,
    required this.onChangeLanguage,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ApiService _apiService = ApiService();
  final StorageService _storageService = StorageService();
  List<Book> _books = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _initData();
  }

  Future<void> _initData() async {
    setState(() => _isLoading = true);
    try {
      // 1. Muat data tersimpan dari books.json terlebih dahulu
      final cachedBooks = await _storageService.loadBooks();
      if (cachedBooks.isNotEmpty) {
        setState(() {
          _books = cachedBooks;
          _isLoading = false;
        });
      } else {
        // 2. Jika kosong, ambil 5 data awal dari API GET lalu simpan
        final apiBooks = await _apiService.fetchInitialBooks();
        await _storageService.saveBooks(apiBooks);
        setState(() {
          _books = apiBooks;
          _isLoading = false;
        });
      }
    } catch (e) {
      setState(() => _isLoading = false);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error loading data: $e')),
        );
      }
    }
  }

  Future<void> _deleteBook(Book book) async {
    setState(() => _isLoading = true);
    try {
      await _apiService.deleteBook(book.id);
      setState(() {
        _books.removeWhere((item) => item.id == book.id);
      });
      await _storageService.saveBooks(_books);
      if (mounted) {
        final l10n = AppLocalizations.of(context)!;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('${l10n.delete}: ${book.title}')),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to delete: $e')),
        );
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        // Aturan NIM Ganjil: Diawali '[NIM] - '
        title: Text('${AppConstants.studentNim} - ${l10n.bookCatalog}'),
        actions: [
          IconButton(
            tooltip: l10n.darkMode,
            icon: Icon(widget.isDarkMode ? Icons.light_mode : Icons.dark_mode),
            onPressed: widget.onToggleTheme,
          ),
          IconButton(
            tooltip: l10n.summaryAndSettings,
            icon: const Icon(Icons.bar_chart_rounded),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => SummarySettingsScreen(
                    books: _books,
                    currentLocale: widget.currentLocale,
                    onChangeLanguage: widget.onChangeLanguage,
                  ),
                ),
              );
            },
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator(color: Colors.teal))
      // Aturan NIM Ganjil: Wajib menggunakan ListView
          : ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: _books.length,
        itemBuilder: (context, index) {
          final book = _books[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 10),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor:
                book.isRead ? Colors.teal : Colors.grey.shade400,
                child: Icon(
                  book.isRead ? Icons.check : Icons.book,
                  color: Colors.white,
                ),
              ),
              title: Text(
                book.title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(
                '${book.author} • ${book.isRead ? l10n.read : l10n.notRead}',
              ),
              trailing: IconButton(
                icon: const Icon(Icons.delete_outline, color: Colors.red),
                tooltip: l10n.delete,
                onPressed: () => _deleteBook(book),
              ),
              onTap: () async {
                final updated = await Navigator.push<bool>(
                  context,
                  MaterialPageRoute(
                    builder: (_) => DetailBookScreen(book: book),
                  ),
                );
                if (updated == true) {
                  setState(() {});
                  await _storageService.saveBooks(_books);
                }
              },
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
        onPressed: () async {
          final newBook = await Navigator.push<Book>(
            context,
            MaterialPageRoute(
              builder: (_) => AddBookScreen(apiService: _apiService),
            ),
          );
          if (newBook != null) {
            setState(() {
              _books.insert(0, newBook);
            });
            await _storageService.saveBooks(_books);
          }
        },
        icon: const Icon(Icons.add),
        label: Text(l10n.addBook),
      ),
    );
  }
}
