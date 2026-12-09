import 'package:flutter_test/flutter_test.dart';
import 'package:pertemuan_10/models/book.dart';


void main() {
  test('Perubahan status isRead dan perhitungan jumlah buku sudah dibaca', () {
    final books = [
      Book(id: 1, title: 'Buku A', author: 'Penulis A', isRead: false),
      Book(id: 2, title: 'Buku B', author: 'Penulis B', isRead: false),
      Book(id: 3, title: 'Buku C', author: 'Penulis C', isRead: true),
    ];

    expect(Book.countReadBooks(books), 1);
    expect(Book.countUnreadBooks(books), 2);

    // Ubah status buku pertama dari false menjadi true
    books[0].isRead = true;

    expect(books[0].isRead, true);
    expect(Book.countReadBooks(books), 2);
    expect(Book.countUnreadBooks(books), 1);
  });
}
