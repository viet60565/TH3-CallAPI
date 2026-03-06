class Product {
  final int id;
  final String title;
  final String description;
  final double price;
  final double rating;
  final int ratingCount;
  final String thumbnail;
  final String category;

  Product({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.rating,
    required this.ratingCount,
    required this.thumbnail,
    required this.category,
  });

  // FakeStore API: image field, rating is { "rate": x, "count": y }
  factory Product.fromJson(Map<String, dynamic> json) {
    final ratingObj = json['rating'] as Map<String, dynamic>;
    return Product(
      id: json['id'] as int,
      title: json['title'] as String,
      description: json['description'] as String,
      price: (json['price'] as num).toDouble(),
      rating: (ratingObj['rate'] as num).toDouble(),
      ratingCount: ratingObj['count'] as int,
      thumbnail: json['image'] as String,
      category: json['category'] as String,
    );
  }
}
