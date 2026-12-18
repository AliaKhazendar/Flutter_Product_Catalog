import '../constants/api_constants.dart';
import '../models/product_model.dart';
import '../repository/products_repository.dart';
import '../utils/api_exception.dart';
import '../utils/view_state.dart';

class ProductsViewModel {
  ProductsViewModel(this._repository);
  final ProductsRepository _repository;

  List<Product> products = [];
  ViewState state = ViewState.idle;
  String? error;
  bool isFetchingMore = false;
  bool hasMore = true;
  int skip = 0;
  String searchQuery = '';
  int _requestNumber = 0;

  bool get isLoading => state == ViewState.loading;

  void prepareSearch(String query) {
    // Ignore old responses , the user edits the search text.
    _requestNumber++;
    searchQuery = query.trim();
    products = [];
    skip = 0;
    hasMore = true;
    error = null;
    isFetchingMore = false;
    state = ViewState.loading;
  }

  Future<void> fetchProducts({
    bool refresh = false,
    String? query,
    String? categorySlug,
  }) async {
    if (!refresh && (isLoading || isFetchingMore || !hasMore)) return;
    if (refresh) prepareSearch(query ?? searchQuery);
    final requestNumber = _requestNumber;
    error = null;
    if (!refresh) isFetchingMore = true;

    try {
      final page = await _repository.fetchProducts(
        limit: ApiConstants.pageSize,
        skip: skip,
        categorySlug: categorySlug,
        query: searchQuery,
      );
      if (requestNumber != _requestNumber) return;
      products.addAll(page.products);
      skip += page.products.length;
      hasMore = skip < page.total && page.products.isNotEmpty;
      state = ViewState.success;
    } catch (exception) {
      if (requestNumber != _requestNumber) return;
      error = errorMessage(exception);
      state = ViewState.error;
    } finally {
      if (requestNumber == _requestNumber) isFetchingMore = false;
    }
  }

  void sortByPrice({required bool ascending}) {
    products.sort((a, b) => ascending
        ? a.discountedPrice.compareTo(b.discountedPrice)
        : b.discountedPrice.compareTo(a.discountedPrice));
  }

  void sortByRating() => products.sort((a, b) => b.rating.compareTo(a.rating));
}
