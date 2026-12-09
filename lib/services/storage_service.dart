import 'dart:convert';
import 'dart:io';
import 'package:path_provider/path_provider.dart';
import '../models/book.dart';

class StorageService {
  Future<File> get _localFile async {
    final directory = await getApplicationDocumentsDirectory();
    return File('${directory.path}/books.json');
  }

  Future<List<Book>> loadBooks() async {
    try {
      final file = await _localFile;
      if (!await file.exists()) {
        return [];
      }
      final contents = await file.readAsString();
      final List<dynamic> jsonList = jsonDecode(contents);
      return jsonList.map((json) => Book.fromJson(json)).toList();
    } catch (_) {
      // Kembalikan list kosong jika dijalankan di Flutter Web (Chrome)
      return [];
    }
  }

  Future<void> saveBooks(List<Book> books) async {
    try {
      final file = await _localFile;
      final jsonString = jsonEncode(books.map((b) => b.toJson()).toList());
      await file.writeAsString(jsonString);
    } catch (_) {
// Abaikan penyimpanan file lokal jika dijalankan di Flutter Web (Chrome)
    }
  }
}

