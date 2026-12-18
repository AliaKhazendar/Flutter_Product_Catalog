import '../models/category_model.dart';
import '../repository/products_repository.dart';
import '../utils/api_exception.dart';
import '../utils/view_state.dart';

class CategoriesViewModel {
  CategoriesViewModel(this._repository);
  final ProductsRepository _repository;

  List<ProductCategory> categories = [];
  ViewState state = ViewState.idle;
  String? error;

  Future<void> fetchCategories() async {
    if (state == ViewState.loading) return;
    state = ViewState.loading;
    error = null;
    try {
      categories = await _repository.fetchCategories();
      state = ViewState.success;
    } catch (exception) {
      error = errorMessage(exception);
      state = ViewState.error;
    }
  }
}
