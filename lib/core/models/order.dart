import 'menu_item.dart';

class Order {
  final String customerName;
  final List<MenuItem> items;
  final double total;
  final DateTime orderDate;

  Order({
    required this.customerName,
    required this.items,
    required this.total,
    DateTime? orderDate,
  }) : orderDate = orderDate ?? DateTime.now();
}