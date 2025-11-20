import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/menu_provider.dart';
import '../widgets/menu_card.dart';
import 'package:good_hamburger/features/cart/providers/cart_provider.dart';

class MenuPage extends ConsumerWidget {
  const MenuPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final menuAsync = ref.watch(menuProvider);
    final filter = ref.watch(filterProvider);

    return Scaffold(
      appBar: AppBar(
        iconTheme: const IconThemeData(color: Colors.red),
        title: const Text(
          'Good Hamburger',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 24,
            color: Colors.red,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () => Navigator.pushNamed(context, '/cart'),
            icon: const Icon(Icons.shopping_cart, color: Colors.red),
          ),
          IconButton(
            onPressed: () => Navigator.pushNamed(context, '/orders'),
            icon: const Icon(Icons.list, color: Colors.red),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: filter == FilterType.all
                        ? Colors.red
                        : Colors.grey,
                  ),
                  onPressed: () =>
                      ref.read(filterProvider.notifier).state = FilterType.all,
                  child: const Text(
                    'All',
                    style: TextStyle(fontSize: 16, color: Colors.white),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: filter == FilterType.sandwiches
                        ? Colors.red
                        : Colors.grey,
                  ),
                  onPressed: () => ref.read(filterProvider.notifier).state =
                      FilterType.sandwiches,
                  child: const Text(
                    'Sandwiches',
                    style: TextStyle(fontSize: 16, color: Colors.white),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: filter == FilterType.extras
                        ? Colors.red
                        : Colors.grey,
                  ),
                  onPressed: () => ref.read(filterProvider.notifier).state =
                      FilterType.extras,
                  child: const Text(
                    'Extras',
                    style: TextStyle(fontSize: 16, color: Colors.white),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: menuAsync.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, st) => Center(child: Text('Error: $e')),
              data: (items) {
                final filteredItems = items.where((item) {
                  if (filter == FilterType.all) return true;
                  if (filter == FilterType.sandwiches) return item.type == "sandwich"; 
                  return item.type == "extra";
                }).toList();

                return GridView.builder(
                  padding: const EdgeInsets.all(12),
                  itemCount: filteredItems.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    mainAxisExtent: 280,
                  ),
                  itemBuilder: (ctx, i) {
                    final it = filteredItems[i];
                    return MenuCard(
                      item: it,
                      onAdd: () {
                        try {
                          ref.read(cartProvider.notifier).addItem(it);

                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('${it.name} added to cart!'),
                              backgroundColor: Colors.green,
                            ),
                          );
                        } catch (e) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(e.toString()),
                              backgroundColor: Colors.red,
                            ),
                          );
                        }
                      },
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
