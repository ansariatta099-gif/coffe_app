
import 'package:coffee_shop_app/screen/cart.dart';
import 'package:coffee_shop_app/screen/favorites_screen.dart';
import 'package:coffee_shop_app/screen/home_screen.dart';
import 'package:coffee_shop_app/screen/menu_screen.dart';
import 'package:coffee_shop_app/screen/profile_screen.dart';
import 'package:flutter/material.dart';
import '../providers/app_state.dart';
import '../theme/app_theme.dart';


class RootNav extends StatefulWidget {
  const RootNav({super.key});

  @override
  State<RootNav> createState() => _RootNavState();
}

class _RootNavState extends State<RootNav> {
  int _currentIndex = 0;

  final List<Widget> _screens = const [
    HomeScreen(),
    MenuScreen(),
    FavoritesScreen(),
    CartScreen(),
    ProfileScreen(),
  ];

  void goToTab(int index) {
    setState(() => _currentIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _screens,
      ),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: AppColors.card,
          border: Border(top: BorderSide(color: Colors.black26, width: 1)),
        ),
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: SafeArea(
          child: ListenableBuilder(
            listenable: appState,
            builder: (context, _) {
              return Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _navItem(Icons.home_rounded, 'Home', 0),
                  _navItem(Icons.menu_book_rounded, 'Menu', 1),
                  _navItem(Icons.favorite_rounded, 'Favorites', 2),
                  _navItem(Icons.shopping_cart_rounded, 'Cart', 3,
                      badgeCount: appState.cartCount),
                  _navItem(Icons.person_rounded, 'Profile', 4),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _navItem(IconData icon, String label, int index, {int badgeCount = 0}) {
    final selected = _currentIndex == index;
    final color = selected ? AppColors.orange : AppColors.textGrey;

    return InkWell(
      onTap: () => goToTab(index),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                Icon(icon, color: color, size: 24),
                if (badgeCount > 0)
                  Positioned(
                    right: -6,
                    top: -4,
                    child: Container(
                      padding: const EdgeInsets.all(3),
                      decoration: const BoxDecoration(
                        color: AppColors.orange,
                        shape: BoxShape.circle,
                      ),
                      constraints:
                          const BoxConstraints(minWidth: 16, minHeight: 16),
                      child: Text(
                        '$badgeCount',
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                  color: color,
                  fontSize: 11,
                  fontWeight: selected ? FontWeight.bold : FontWeight.normal),
            ),
          ],
        ),
      ),
    );
  }
}
