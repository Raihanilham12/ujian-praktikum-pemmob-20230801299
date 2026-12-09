import 'package:flutter_test/flutter_test.dart';
import 'package:pertemuan_10/models/book.dart';

void main() {
  test('Book.fromJson mengonversi JSON API dan menerapkan nilai default', () {
    final jsonMap = {
      'userId': 3,
      'id': 1,
      'title': 'Clean Architecture',
      'body': 'Catatan NIM 20230801299',
    };

    final book = Book.fromJson(jsonMap);

    expect(book.id, 1);
    expect(book.title, 'Clean Architecture');
    expect(book.author, 'Penulis Demo 3');
    expect(book.isRead, false);
    expect(book.latitude, 0.0);
    expect(book.longitude, 0.0);
  });
}
