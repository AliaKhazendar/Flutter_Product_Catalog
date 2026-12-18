import '../models/cart_item_model.dart';
import '../models/product_model.dart';

class CartRepository {
  final Map<int, CartItem> _items = {};

  List<CartItem> get items => _items.values.toList(growable: false);

  int get itemCount =>
      _items.values.fold(0, (total, item) => total + item.quantity);

  double get totalPrice =>
      _items.values.fold(0, (total, item) => total + item.total);

  void addToCart(Product product) {
    final existingItem = _items[product.id];

    if (existingItem == null) {
      _items[product.id] = CartItem(product: product);
    } else {
      existingItem.quantity++;
    }
  }

  void increaseQuantity(int productId) {
    final item = _items[productId];
    if (item == null) return;
    item.quantity++;
  }

  void decreaseQuantity(int productId) {
    final item = _items[productId];
    if (item == null) return;

    if (item.quantity <= 1) {
      _items.remove(productId);
    } else {
      item.quantity--;
    }
  }

  void removeItem(int productId) {
    _items.remove(productId);
  }

  void clearCart() {
    _items.clear();
  }
}
