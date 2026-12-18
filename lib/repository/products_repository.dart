import '../constants/api_constants.dart';
import '../models/category_model.dart';
import '../models/product_model.dart';
import '../models/product_page_model.dart';
import '../service/api_service.dart';
import '../utils/api_exception.dart';

abstract class ProductsRepository {
  Future<List<ProductCategory>> fetchCategories();

  Future<ProductPage> fetchProducts({
    int limit = ApiConstants.pageSize,
    int skip = 0,
    String? categorySlug,
    String? query,
  });

  Future<Product> fetchProductDetails(int id);
}

class ProductsRepositoryImpl implements ProductsRepository {
  ProductsRepositoryImpl(this._apiService);

  final ApiService _apiService;

  @override
  Future<List<ProductCategory>> fetchCategories() async {
    final data = await _apiService.get(ApiConstants.categories);
    if (data is! List) {
      throw const ApiException('Could not read the categories response.');
    }
    try {
      return data.map((item) =>
          ProductCategory.fromJson(item as Map<String, dynamic>)).toList();
    } on TypeError {
      throw const ApiException('Invalid category data.');
    }
  }

  @override
  Future<ProductPage> fetchProducts({
    int limit = ApiConstants.pageSize,
    int skip = 0,
    String? categorySlug,
    String? query,
  }) async {
    final searchText = query?.trim() ?? '';
    final hasCategory = categorySlug != null && categorySlug.isNotEmpty;
    final isCategorySearch = searchText.isNotEmpty && hasCategory;
    final path = searchText.isNotEmpty
        ? ApiConstants.search
        : hasCategory
            ? ApiConstants.productsByCategory(categorySlug!)
            : ApiConstants.products;

    final params = <String, String>{
      'limit': isCategorySearch ? '0' : '$limit',
      'skip': isCategorySearch ? '0' : '$skip',
      if (searchText.isNotEmpty) 'q': searchText,
    };
    final data = await _apiService.get(path, queryParameters: params);
    if (data is! Map<String, dynamic> || data['products'] is! List) {
      throw const ApiException('Could not read the products response.');
    }
    try {
      final page = ProductPage.fromJson(data);
      if (isCategorySearch) {
        final matches = page.products
            .where((product) => product.category == categorySlug).toList();
        final items = matches.skip(skip);
        return ProductPage(
          products: (limit == 0 ? items : items.take(limit)).toList(),
          total: matches.length,
          skip: skip,
          limit: limit,
        );
      }
      return page;
    } on TypeError {
      throw const ApiException('Invalid product data.');
    }
  }

  @override
  Future<Product> fetchProductDetails(int id) async {
    final data = await _apiService.get(ApiConstants.productDetails(id));
    if (data is! Map<String, dynamic>) {
      throw const ApiException('Could not read the product details.');
    }
    try {
      return Product.fromJson(data);
    } on TypeError {
      throw const ApiException('Invalid product details.');
    }
  }
}
