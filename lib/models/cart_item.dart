import 'meal.dart';

class CartItem {
  final String id;
  final Meal meal;
  int quantity;

  CartItem({required this.id, required this.meal, this.quantity = 1});

  double get totalPrice =>
      meal.duration * quantity * 0.5; // Simple price calculation
}
