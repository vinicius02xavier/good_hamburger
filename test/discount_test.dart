import 'package:flutter_test/flutter_test.dart';
import 'package:good_hamburger/core/models/menu_item.dart';
import 'package:good_hamburger/utils/price_utils.dart';

void main() {
  group('Discount calculation tests', () {
    test('Applies 20% discount when sandwich + fries + soft drink', () {
      final items = [
        MenuItem(id: 'burger', name: 'Burger', price: 5.0, type: 'sandwich'),
        MenuItem(id: 'fries', name: 'Fries', price: 2.0, type: 'extra'),
        MenuItem(id: 'soft_drink', name: 'Soft Drink', price: 2.5, type: 'extra'),
      ];

      final total = calculateTotalPrice(items);

      // total sem desconto = 9.5
      expect(total, closeTo(9.5 * 0.8, 0.0001)); // 20% OFF
    });

    test('Applies 15% discount when sandwich + soft drink only', () {
      final items = [
        MenuItem(id: 'burger', name: 'Burger', price: 5.0, type: 'sandwich'),
        MenuItem(id: 'soft_drink', name: 'Soft Drink', price: 2.5, type: 'extra'),
      ];

      final total = calculateTotalPrice(items);

      // total sem desconto = 7.5
      expect(total, closeTo(7.5 * 0.85, 0.0001)); // 15% OFF
    });

    test('Applies 10% discount when sandwich + fries only', () {
      final items = [
        MenuItem(id: 'bacon', name: 'Bacon', price: 7.0, type: 'sandwich'),
        MenuItem(id: 'fries', name: 'Fries', price: 2.0, type: 'extra'),
      ];

      final total = calculateTotalPrice(items);

      // total sem desconto = 9.0
      expect(total, closeTo(9.0 * 0.9, 0.0001)); // 10% OFF
    });

    test('No discount when items do not match any rule', () {
      final items = [
        MenuItem(id: 'fries', name: 'Fries', price: 2.0, type: 'extra'),
      ];

      final total = calculateTotalPrice(items);

      expect(total, 2.0);
    });
  });
}
