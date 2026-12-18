class ApiConstants {
  static const String baseUrl = 'https://dummyjson.com';
  static const String categories = '/products/categories';
  static const String products = '/products';
  static const String search = '/products/search';

  static String productsByCategory(String slug) =>
      '/products/category/${Uri.encodeComponent(slug)}';

  static String productDetails(int id) => '/products/$id';

  static const Map<String, String> headers = {'Accept': 'application/json'};
  static const int pageSize = 10;
  static const Duration requestTimeout = Duration(seconds: 15);
  static const Duration searchDebounce = Duration(milliseconds: 500);
  static const double paginationThreshold = 300;
}
