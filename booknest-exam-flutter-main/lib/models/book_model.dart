class Book {
  final int id, pages;
  final String title, author, genre, description, cover;
  final double rating;

  Book.fromJson(Map<String, dynamic> j)
      : id = j['id'],
        title = j['title'] ?? '',
        author = j['author'] ?? '',
        genre = j['genre'] ?? '',
        description = j['description'] ?? '',
        cover = j['coverImage'] ?? '',
        pages = j['pageCount'] ?? j['pages'] ?? 0,
        rating = (j['rating'] as num?)?.toDouble() ?? 0;
}
