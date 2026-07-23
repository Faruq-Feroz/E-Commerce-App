import 'package:flutter/foundation.dart';
import '../../../data/models/product_model.dart';

class CartProvider extends ChangeNotifier {
  final List<Product> _items = [];

  List<Product> get items => _items;

  int get itemCount => _items.length;

  double get total {
    return _items.fold(0, (sum, product) => sum + double.parse(product.price));
  }

  void addToCart(Product product) {
    _items.add(product);
    notifyListeners();
  }

  void removeFromCart(Product product) {
    _items.remove(product);
    notifyListeners();
  }
  void clearCart() {
    _items.clear();
    notifyListeners();
  }
}

// A single shared instance, accessible from anywhere in the app.
final cartProvider = CartProvider();