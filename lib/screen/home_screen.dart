import 'package:flutter/material.dart';
import '../providers/app_state.dart';
import '../models/coffee.dart';
import '../theme/app_theme.dart';
import 'detail_screen.dart';
import 'menu_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListenableBuilder(
        listenable: appState,
        builder: (context, _) {
          // Popular coffee = a fixed curated subset, filtered by search query
          final popular = coffeeMenu
              .where((c) => [
                    'cold_brew',
                    'cappuccino',
                    'latte',
                    'iced_mocha',
                    'frappuccino',
                    'caramel_macchiato',
                    'salted',
                    'caramel'
                  ].contains(c.id))
              .where((c) => c.name
                  .toLowerCase()
                  .contains(_searchController.text.toLowerCase()))
              .toList();

          return SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Icon(Icons.menu, color: AppColors.textWhite),
                    Stack(
                      clipBehavior: Clip.none,
                      children: [
                        const Icon(Icons.notifications_none_rounded,
                            color: AppColors.textWhite, size: 26),
                        Positioned(
                          right: -4,
                          top: -4,
                          child: Container(
                            padding: const EdgeInsets.all(4),
                            decoration: const BoxDecoration(
                              color: AppColors.orange,
                              shape: BoxShape.circle,
                            ),
                            child: const Text('3',
                                style:
                                    TextStyle(color: Colors.white, fontSize: 9)),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                const Text('Good Morning,',
                    style: TextStyle(color: AppColors.orange, fontSize: 15)),
                const SizedBox(height: 4),
                const Row(
                  children: [
                    Text('Saira Ansari',
                        style: TextStyle(
                            color: AppColors.textWhite,
                            fontSize: 24,
                            fontWeight: FontWeight.bold)),
                    SizedBox(width: 6),
                    Text('☕', style: TextStyle(fontSize: 20)),
                  ],
                ),
                const SizedBox(height: 20),

                // Search bar
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        decoration: BoxDecoration(
                          color: AppColors.card,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        padding: const EdgeInsets.symmetric(horizontal: 14),
                        child: TextField(
                          controller: _searchController,
                          onChanged: (_) => setState(() {}),
                          style: const TextStyle(color: AppColors.textWhite),
                          decoration: const InputDecoration(
                            icon: Icon(Icons.search, color: AppColors.textGrey),
                            hintText: 'Search your coffee...',
                            hintStyle: TextStyle(color: AppColors.textGrey),
                            border: InputBorder.none,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: AppColors.orange,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: const Icon(Icons.tune, color: Colors.white, size: 20),
                    ),
                  ],
                ),
                const SizedBox(height: 20),

                // Category chips
                SizedBox(
                  height: 40,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: categories.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 10),
                    itemBuilder: (context, index) {
                      final cat = categories[index];
                      final selected = appState.selectedCategory == cat;
                      return GestureDetector(
                        onTap: () {
                          appState.setCategory(cat);
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (_) => const MenuScreen()),
                          );
                        },
                        child: Container(
                          alignment: Alignment.center,
                          padding: const EdgeInsets.symmetric(horizontal: 18),
                          decoration: BoxDecoration(
                            color: selected
                                ? AppColors.orange
                                : AppColors.chipUnselected,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            cat,
                            style: TextStyle(
                              color:
                                  selected ? Colors.white : AppColors.textGrey,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 24),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Popular Coffee',
                        style: TextStyle(
                            color: AppColors.textWhite,
                            fontSize: 17,
                            fontWeight: FontWeight.bold)),
                    GestureDetector(
                      onTap: () {
                        appState.setCategory('All');
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => const MenuScreen()),
                        );
                      },
                      child: const Text('View All',
                          style: TextStyle(color: AppColors.orange)),
                    ),
                  ],
                ),
                const SizedBox(height: 14),

                // Popular grid
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: popular.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 14,
                    crossAxisSpacing: 14,
                    childAspectRatio: 0.78,
                  ),
                  itemBuilder: (context, index) {
                    final coffee = popular[index];
                    final isFav = appState.isFavorite(coffee.id);
                    return GestureDetector(
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => DetailScreen(coffee: coffee)),
                      ),
                      child: Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: AppColors.card,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Stack(
                              children: [
                                SizedBox(
                                  height: 90,
                                  width: double.infinity,
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(12),
                                    child: coffee.imagePath != null
                                        ? Image.asset(
                                            coffee.imagePath!,
                                            fit: BoxFit.cover,
                                            errorBuilder: (context, error,
                                                    stackTrace) =>
                                                _gridPlaceholder(coffee),
                                          )
                                        : _gridPlaceholder(coffee),
                                  ),
                                ),
                                Positioned(
                                  top: 4,
                                  right: 4,
                                  child: GestureDetector(
                                    onTap: () =>
                                        appState.toggleFavorite(coffee.id),
                                    child: Icon(
                                      isFav
                                          ? Icons.favorite
                                          : Icons.favorite_border,
                                      color: isFav
                                          ? AppColors.orange
                                          : Colors.white,
                                      size: 20,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Text(coffee.name,
                                style: const TextStyle(
                                    color: AppColors.textWhite,
                                    fontWeight: FontWeight.bold)),
                            Text(coffee.description,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                    color: AppColors.textGrey, fontSize: 12)),
                            const Spacer(),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text('\$${coffee.basePrice.toStringAsFixed(2)}',
                                    style: const TextStyle(
                                        color: AppColors.orange,
                                        fontWeight: FontWeight.bold)),
                                GestureDetector(
                                  onTap: () {
                                    appState.addToCart(
                                      coffee: coffee,
                                      size: 'M',
                                      milk: 'Regular',
                                      extras: [],
                                      quantity: 1,
                                    );
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content:
                                            Text('${coffee.name} added to cart'),
                                        duration: const Duration(seconds: 1),
                                        backgroundColor: AppColors.orange,
                                      ),
                                    );
                                  },
                                  child: Container(
                                    padding: const EdgeInsets.all(6),
                                    decoration: const BoxDecoration(
                                      color: AppColors.orange,
                                      shape: BoxShape.circle,
                                    ),
                                    child: const Icon(Icons.add,
                                        color: Colors.white, size: 16),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 20),

                // Promo banner
                Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: AppColors.card,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('Special Offer',
                                style: TextStyle(
                                    color: AppColors.textGrey, fontSize: 12)),
                            const SizedBox(height: 4),
                            const Text('Buy 1 Get 1 Free',
                                style: TextStyle(
                                    color: AppColors.textWhite,
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold)),
                            const Text('On All Coffee',
                                style: TextStyle(
                                    color: AppColors.textGrey, fontSize: 12)),
                            const SizedBox(height: 12),
                            ElevatedButton(
                              onPressed: () {
                                appState.setCategory('All');
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => const MenuScreen()),
                                );
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.orange,
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10)),
                              ),
                              child: const Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text('Order Now',
                                      style: TextStyle(color: Colors.white)),
                                  SizedBox(width: 4),
                                  Icon(Icons.arrow_forward,
                                      color: Colors.white, size: 16),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 10),
                      const Icon(Icons.coffee, color: AppColors.orange, size: 60),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _gridPlaceholder(Coffee coffee) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: coffee.gradient,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Icon(Icons.coffee, color: Colors.white.withOpacity(0.9), size: 40),
    );
  }
}
