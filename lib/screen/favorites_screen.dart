
import 'package:coffee_shop_app/widgels/coffe_tgumb.dart';
import 'package:flutter/material.dart';
import '../providers/app_state.dart';
import '../models/coffee.dart';
import '../theme/app_theme.dart';

import 'detail_screen.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListenableBuilder(
        listenable: appState,
        builder: (context, _) {
          final favorites = appState.favoriteCoffees;
          return _buildBody(context, favorites);
        },
      ),
    );
  }

  Widget _buildBody(BuildContext context, List<Coffee> favorites) {
    return Column(
        children: [
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 16),
            child: Text('Favorites',
                style: TextStyle(
                    color: AppColors.textWhite,
                    fontSize: 20,
                    fontWeight: FontWeight.bold)),
          ),
          Expanded(
            child: favorites.isEmpty
                ? const Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.favorite_border,
                            color: AppColors.textGrey, size: 60),
                        SizedBox(height: 12),
                        Text('No favorites yet',
                            style: TextStyle(color: AppColors.textGrey)),
                      ],
                    ),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: favorites.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final coffee = favorites[index];
                      return GestureDetector(
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => DetailScreen(coffee: coffee)),
                        ),
                        child: Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: AppColors.card,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Row(
                            children: [
                              CoffeeThumb(coffee: coffee, size: 60, radius: 12),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(coffee.name,
                                        style: const TextStyle(
                                            color: AppColors.textWhite,
                                            fontWeight: FontWeight.bold)),
                                    Text(coffee.description,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                            color: AppColors.textGrey,
                                            fontSize: 12)),
                                    const SizedBox(height: 4),
                                    Text(
                                        '\$${coffee.basePrice.toStringAsFixed(2)}',
                                        style: const TextStyle(
                                            color: AppColors.orange,
                                            fontWeight: FontWeight.bold)),
                                  ],
                                ),
                              ),
                              GestureDetector(
                                onTap: () => appState.toggleFavorite(coffee.id),
                                child: const Icon(Icons.favorite,
                                    color: AppColors.orange, size: 22),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      );
  }
}
