import '../models/product_model.dart';
import '../repository/products_repository.dart';
import '../utils/api_exception.dart';
import '../utils/view_state.dart';

class ProductDetailsViewModel {
  ProductDetailsViewModel(this._repository);
  final ProductsRepository _repository;

  Product? product;
  ViewState state = ViewState.idle;
  String? error;

  Future<void> fetchProductDetails(int id) async {
    if (state == ViewState.loading) return;
    state = ViewState.loading;
    error = null;
    try {
      product = await _repository.fetchProductDetails(id);
      state = ViewState.success;
    } catch (exception) {
      error = errorMessage(exception);
      state = ViewState.error;
    }
  }
}
