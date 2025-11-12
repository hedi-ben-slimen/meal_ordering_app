import 'package:flutter/foundation.dart';
import '../models/cart_item.dart';
import '../models/meal.dart';

class CartProvider with ChangeNotifier {
  Map<String, CartItem> _items = {};

  Map<String, CartItem> get items => {..._items};

  int get itemCount => _items.length;

  double get totalAmount {
    double total = 0.0;
    _items.forEach((key, cartItem) {
      total += cartItem.totalPrice;
    });
    return total;
  }

  void addItem(Meal meal) {
    if (_items.containsKey(meal.id)) {
      _items.update(
        meal.id,
        (existingItem) => CartItem(
          id: existingItem.id,
          meal: existingItem.meal,
          quantity: existingItem.quantity + 1,
        ),
      );
    } else {
      _items.putIfAbsent(
        meal.id,
        () => CartItem(id: DateTime.now().toString(), meal: meal),
      );
    }
    notifyListeners();
  }

  void removeItem(String mealId) {
    _items.remove(mealId);
    notifyListeners();
  }

  void removeSingleItem(String mealId) {
    if (!_items.containsKey(mealId)) {
      return;
    }
    if (_items[mealId]!.quantity > 1) {
      _items.update(
        mealId,
        (existingItem) => CartItem(
          id: existingItem.id,
          meal: existingItem.meal,
          quantity: existingItem.quantity - 1,
        ),
      );
    } else {
      _items.remove(mealId);
    }
    notifyListeners();
  }

  void clear() {
    _items = {};
    notifyListeners();
  }
}
