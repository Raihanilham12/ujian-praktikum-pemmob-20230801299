import 'dart:convert';
import 'package:http/http.dart' as http;
import '../constants.dart';
import '../models/book.dart';

class ApiService {
  static const String baseUrl = 'https://jsonplaceholder.typicode.com/posts';

  Future<List<Book>> fetchInitialBooks() async {
    final response = await http.get(Uri.parse('$baseUrl?_limit=5'));
    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((item) => Book.fromJson(item)).toList();
    } else {
      throw Exception('Failed to load books from API');
    }
  }

  Future<Book> createBook(Book book) async {
    // Aturan NIM Ganjil: Cantumkan NIM pada deskripsi/catatan data POST
    final String descriptionWithNim =
    book.description.contains(AppConstants.studentNim)
        ? book.description
        : '${book.description} (NIM: ${AppConstants.studentNim})'.trim();

    final payload = {
      'title': book.title,
      'author': book.author,
      'description': descriptionWithNim,
      'latitude': book.latitude,
      'longitude': book.longitude,
      'userId': 1,
    };

    final response = await http.post(
      Uri.parse(baseUrl),
      headers: {'Content-Type': 'application/json; charset=UTF-8'},
      body: jsonEncode(payload),
    );

    if (response.statusCode == 201 || response.statusCode == 200) {
      final responseData = jsonDecode(response.body);
      return Book(
        id: responseData['id'] ?? DateTime.now().millisecondsSinceEpoch,
        title: book.title,
        author: book.author,
        description: descriptionWithNim,
        isRead: book.isRead,
        latitude: book.latitude,
        longitude: book.longitude,
      );
    } else {
      throw Exception('Failed to post new book');
    }
  }

  Future<bool> deleteBook(int id) async {
    final response = await http.delete(Uri.parse('$baseUrl/$id'));
    return response.statusCode == 200 || response.statusCode == 204;
  }
}
