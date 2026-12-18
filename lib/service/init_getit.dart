import 'package:get_it/get_it.dart';
import '../repository/cart_repository.dart';
import '../repository/products_repository.dart';
import '../view_models/categories_view_model.dart';
import '../view_models/products_view_model.dart';
import '../view_models/product_details_view_model.dart';
import '../view_models/cart_view_model.dart';
import 'api_service.dart';
import 'navigation_service.dart';

final GetIt getIt = GetIt.instance;

void initGetIt() {
  if (getIt.isRegistered<ApiService>()) return;
  getIt.registerLazySingleton<NavigationService>(() => NavigationService());
  getIt.registerLazySingleton<ApiService>(() => ApiService());
  getIt.registerLazySingleton<ProductsRepository>(
    () => ProductsRepositoryImpl(getIt<ApiService>()),
  );
  getIt.registerLazySingleton<CartRepository>(() => CartRepository());

  getIt.registerFactory<CategoriesViewModel>(
    () => CategoriesViewModel(getIt<ProductsRepository>()),
  );
  getIt.registerFactory<ProductsViewModel>(
    () => ProductsViewModel(getIt<ProductsRepository>()),
  );
  getIt.registerFactory<ProductDetailsViewModel>(
    () => ProductDetailsViewModel(getIt<ProductsRepository>()),
  );
  getIt.registerFactory<CartViewModel>(
    () => CartViewModel(getIt<CartRepository>()),
  );
}
