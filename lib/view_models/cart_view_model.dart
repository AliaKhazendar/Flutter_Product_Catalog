import '../models/cart_item_model.dart';
import '../models/product_model.dart';
import '../repository/cart_repository.dart';

class CartViewModel {
  CartViewModel(this._repository);
  final CartRepository _repository;

  List<CartItem> get items => _repository.items;
  double get totalPrice => _repository.totalPrice;
  void addToCart(Product product) => _repository.addToCart(product);
  void increaseQuantity(int productId) => _repository.increaseQuantity(productId);
  void decreaseQuantity(int productId) => _repository.decreaseQuantity(productId);
  void removeItem(int productId) => _repository.removeItem(productId);
}
