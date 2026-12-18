class ProductCategory {
  final String slug;
  final String name;
  final String url;

  const ProductCategory({
    required this.slug,
    required this.name,
    required this.url,
  });

  factory ProductCategory.fromJson(Map<String, dynamic> json) {
    return ProductCategory(
      slug: json['slug']?.toString() ?? '',
      name: json['name']?.toString() ?? json['slug']?.toString() ?? 'Category',
      url: json['url']?.toString() ?? '',
    );
  }
}
