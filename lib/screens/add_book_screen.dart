import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';
import '../constants.dart';
import '../models/book.dart';
import '../services/api_service.dart';
import '../services/location_service.dart';

class AddBookScreen extends StatefulWidget {
  final ApiService apiService;

  const AddBookScreen({super.key, required this.apiService});

  @override
  State<AddBookScreen> createState() => _AddBookScreenState();
}

class _AddBookScreenState extends State<AddBookScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _authorController = TextEditingController();
  final _descController = TextEditingController();
  final LocationService _locationService = LocationService();

  double _latitude = 0.0;
  double _longitude = 0.0;
  bool _isGettingLocation = false;
  bool _isSubmitting = false;

  Future<void> _fetchLocation() async {
    setState(() => _isGettingLocation = true);
    final coords = await _locationService.getCurrentCoordinates();
    setState(() {
      _latitude = coords['latitude']!;
      _longitude = coords['longitude']!;
      _isGettingLocation = false;
    });
  }

  Future<void> _submitBook() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isSubmitting = true);
    try {
      final draftBook = Book(
        id: DateTime.now().millisecondsSinceEpoch,
        title: _titleController.text.trim(),
        author: _authorController.text.trim(),
        description: _descController.text.trim(),
        isRead: false,
        latitude: _latitude,
        longitude: _longitude,
      );

      final createdBook = await widget.apiService.createBook(draftBook);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Book added: ${createdBook.title}')),
        );
        Navigator.pop(context, createdBook);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e')),
        );
      }
    } finally {
      if (mounted) setState(() => _isSubmitting = false);
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _authorController.dispose();
    _descController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text('${AppConstants.studentNim} - ${l10n.addBook}'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _titleController,
                decoration: InputDecoration(
                  labelText: l10n.title,
                  hintText: l10n.enterBookTitle,
                  border: const OutlineInputBorder(),
                ),
                validator: (value) => (value == null || value.trim().isEmpty)
                    ? l10n.emptyValidation
                    : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _authorController,
                decoration: InputDecoration(
                  labelText: l10n.author,
                  hintText: l10n.enterAuthorName,
                  border: const OutlineInputBorder(),
                ),
                validator: (value) => (value == null || value.trim().isEmpty)
                    ? l10n.emptyValidation
                    : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _descController,
                maxLines: 3,
                decoration: InputDecoration(
                  labelText: l10n.description,
                  hintText: l10n.enterDescription,
                  border: const OutlineInputBorder(),
                ),
                validator: (value) => (value == null || value.trim().isEmpty)
                    ? l10n.emptyValidation
                    : null,
              ),
              const SizedBox(height: 16),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${l10n.location}: $_latitude, $_longitude',
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                      const SizedBox(height: 8),
                      OutlinedButton.icon(
                        onPressed: _isGettingLocation ? null : _fetchLocation,
                        icon: _isGettingLocation
                            ? const SizedBox(
                          width: 16,
                          height: 16,
                          child:
                          CircularProgressIndicator(strokeWidth: 2),
                        )
                            : const Icon(Icons.my_location),
                        label: Text(l10n.getLocation),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor: Colors.teal,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                onPressed: _isSubmitting ? null : _submitBook,
                child: _isSubmitting
                    ? const CircularProgressIndicator(color: Colors.white)
                    : Text(l10n.saveBook),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
