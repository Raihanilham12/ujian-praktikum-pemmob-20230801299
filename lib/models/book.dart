class Book {
  final int id;
  final String title;
  final String author;
  final String description;
  bool isRead;
  final double latitude;
  final double longitude;

  Book({
    required this.id,
    required this.title,
    required this.author,
    this.description = '',
    this.isRead = false,
    this.latitude = 0.0,
    this.longitude = 0.0,
  });

  factory Book.fromJson(Map<String, dynamic> json) {
    final userId = json['userId'] ?? 1;
    return Book(
      id: json['id'] is int
          ? json['id']
          : int.tryParse(json['id'].toString()) ?? 0,
      title: json['title']?.toString() ?? 'Untitled',
      author: json['author']?.toString() ?? 'Penulis Demo $userId',
      description:
      json['description']?.toString() ?? json['body']?.toString() ?? '',
      isRead: json['isRead'] is bool ? json['isRead'] : false,
      latitude: (json['latitude'] is num)
          ? (json['latitude'] as num).toDouble()
          : 0.0,
      longitude: (json['longitude'] is num)
          ? (json['longitude'] as num).toDouble()
          : 0.0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'author': author,
      'description': description,
      'isRead': isRead,
      'latitude': latitude,
      'longitude': longitude,
    };
  }

  // Helper logika untuk unit test & statistik
  static int countReadBooks(List<Book> books) {
    return books.where((book) => book.isRead).length;
  }

  static int countUnreadBooks(List<Book> books) {
    return books.where((book) => !book.isRead).length;
  }
}
