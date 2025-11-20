import '/core/models/menu_item.dart';

double calculateTotalPrice(List<MenuItem> items) {
  final total = items.fold<double>(
    0.0,
    (sum, i) => sum + i.price
  );

  final hasSandwich = items.any((i) => i.type == 'sandwich');
  final hasFries = items.any((i) => i.id == 'fries');
  final hasSoftDrink = items.any((i) => i.id == 'soft_drink');

  if(hasSandwich && hasFries && hasSoftDrink) {
    return total * 0.8; // aplica 20% de desconto
  }
  if(hasSandwich && hasSoftDrink) {
    return total * 0.85; // aplica 15% de desconto
  }
  if(hasSandwich && hasFries) {
    return total * 0.9; // aplica 10% de desconto
  }

  return total;
}

double calculateRawTotal(List<MenuItem> items) {
  return items.fold(
    0.0,
    (sum, item) => sum + item.price
  );
}