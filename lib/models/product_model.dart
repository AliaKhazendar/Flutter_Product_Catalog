class Product {
  final int id;
  final String title;
  final String description;
  final double price;
  final double discountPercentage;
  final double rating;
  final int stock;
  final String category;
  final String thumbnail;
  final List<String> images;

  const Product({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.discountPercentage,
    required this.rating,
    required this.stock,
    required this.category,
    required this.thumbnail,
    required this.images,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    final rawImages = json['images'];

    return Product(
      id: (json['id'] as num?)?.toInt() ?? 0,
      title: json['title']?.toString() ?? 'Unknown product',
      description: json['description']?.toString() ?? '',
      price: (json['price'] as num?)?.toDouble() ?? 0,
      discountPercentage:
          (json['discountPercentage'] as num?)?.toDouble() ?? 0,
      rating: (json['rating'] as num?)?.toDouble() ?? 0,
      stock: (json['stock'] as num?)?.toInt() ?? 0,
      category: json['category']?.toString() ?? '',
      thumbnail: json['thumbnail']?.toString() ?? '',
      images: rawImages is List
          ? rawImages.map((image) => image.toString()).toList()
          : <String>[],
    );
  }

 // double get discountedPrice {
  //اضمن إنه نسبة الخصم تكون بين 0 و100
 //   final discount = discountPercentage.clamp(0.0, 100.0).toDouble();
  //  return price * (1 - discount / 100);
 // }
  double get discountedPrice =>
      price - (price * discountPercentage / 100);

  bool get isInStock => stock > 0;
}
