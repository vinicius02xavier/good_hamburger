import 'package:flutter_riverpod/flutter_riverpod.dart';
import '/core/models/menu_item.dart';

class CartException implements Exception {
  final String message;
  CartException(this.message);
  @override
  String toString() => message;
}

class CartNotifier extends StateNotifier<List<MenuItem>> {
  CartNotifier() : super([]);

  void addItem(MenuItem item) {
    // regras: um sanduíche, um extra e um drink
    if (item.type == 'sandwich' && state.any((e) => e.type == 'sandwich')) {
      throw CartException('Only 1 sandwich allowed per order.');
    }

    if (item.id == 'fries' && state.any((e) => e.id == 'fries')) {
      throw CartException('Only 1 fries allowed per order.');
    }

    if (item.id == 'soft_drink' && state.any((e) => e.id == 'soft_drink')) {
      throw CartException('Only 1 soft drink allowed per order.');
    }

    state = [...state, item];
  }

  void removeItem(MenuItem item) {
    state = state.where((e) => e != item).toList();
  }

  void clearCart() {
    state = [];
  }
}

final cartProvider = StateNotifierProvider<CartNotifier, List<MenuItem>>(
  (ref) => CartNotifier(),
);