class Product {
  final String name;
  final String image;
  final int price;
  final double rating;
  final int reviews;

  Product({
    required this.name,
    required this.image,
    required this.price,
    required this.rating,
    required this.reviews,
  });

  factory Product.fromMap(Map<String, dynamic> map) {
    return Product(
      name: map['name'] ?? '',
      image: map['image'] ?? '',
      price: (map['price'] ?? 0) as int,
      rating: (map['rating'] ?? 0).toDouble(),
      reviews: (map['reviews'] ?? 0) as int,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'image': image,
      'price': price,
      'rating': rating,
      'reviews': reviews,
    };
  }
}
