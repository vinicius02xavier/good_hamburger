import 'package:flutter_riverpod/flutter_riverpod.dart';
import '/core/models/menu_item.dart';
import '/core/services/menu_service.dart';

final menuProvider = FutureProvider<List<MenuItem>>((ref) {
  final menuService = MenuService();
  return menuService.loadMenu();
});

enum FilterType { all, sandwiches, extras }

final filterProvider = StateProvider<FilterType>((ref) => FilterType.all);