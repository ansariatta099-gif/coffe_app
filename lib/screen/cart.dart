
import 'package:coffee_shop_app/widgels/coffe_tgumb.dart';
import 'package:flutter/material.dart';
import '../providers/app_state.dart';
import '../models/cart_item.dart';
import '../theme/app_theme.dart';


class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListenableBuilder(
        listenable: appState,
        builder: (context, _) {
          final items = appState.cartItems;
          return _buildBody(context, items);
        },
      ),
    );
  }

  Widget _buildBody(BuildContext context, List<CartItem> items) {
    return Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
            child: Row(
              children: [
                if (Navigator.canPop(context))
                  IconButton(
                    onPressed: () => Navigator.maybePop(context),
                    icon: const Icon(Icons.arrow_back_ios_new,
                        color: AppColors.textWhite, size: 18),
                  )
                else
                  const SizedBox(width: 48),
                const Expanded(
                  child: Text('My Cart',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          color: AppColors.textWhite,
                          fontSize: 20,
                          fontWeight: FontWeight.bold)),
                ),
                const SizedBox(width: 48),
              ],
            ),
          ),
          Expanded(
            child: items.isEmpty
                ? Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: const [
                        Icon(Icons.shopping_cart_outlined,
                            color: AppColors.textGrey, size: 60),
                        SizedBox(height: 12),
                        Text('Your cart is empty',
                            style: TextStyle(color: AppColors.textGrey)),
                      ],
                    ),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: items.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final item = items[index];
                      return Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: AppColors.card,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CoffeeThumb(coffee: item.coffee, size: 60, radius: 12),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(item.coffee.name,
                                          style: const TextStyle(
                                              color: AppColors.textWhite,
                                              fontWeight: FontWeight.bold)),
                                      GestureDetector(
                                        onTap: () =>
                                            appState.removeFromCart(item.cartId),
                                        child: const Icon(Icons.close,
                                            color: AppColors.textGrey, size: 18),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    'Size: ${item.size} • Milk: ${item.milk}'
                                    '${item.extras.isNotEmpty ? ' • ${item.extras.join(', ')}' : ''}',
                                    style: const TextStyle(
                                        color: AppColors.textGrey, fontSize: 11),
                                  ),
                                  const SizedBox(height: 8),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                          '\$${item.totalPrice.toStringAsFixed(2)}',
                                          style: const TextStyle(
                                              color: AppColors.orange,
                                              fontWeight: FontWeight.bold)),
                                      Container(
                                        decoration: BoxDecoration(
                                          color: AppColors.chipUnselected,
                                          borderRadius:
                                              BorderRadius.circular(8),
                                        ),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            IconButton(
                                              padding: EdgeInsets.zero,
                                              constraints:
                                                  const BoxConstraints(),
                                              onPressed: () => appState
                                                  .decrementQuantity(
                                                      item.cartId),
                                              icon: const Icon(Icons.remove,
                                                  color: AppColors.textWhite,
                                                  size: 16),
                                            ),
                                            Padding(
                                              padding: const EdgeInsets
                                                  .symmetric(horizontal: 8),
                                              child: Text('${item.quantity}',
                                                  style: const TextStyle(
                                                      color:
                                                          AppColors.textWhite)),
                                            ),
                                            IconButton(
                                              padding: EdgeInsets.zero,
                                              constraints:
                                                  const BoxConstraints(),
                                              onPressed: () => appState
                                                  .incrementQuantity(
                                                      item.cartId),
                                              icon: const Icon(Icons.add,
                                                  color: AppColors.textWhite,
                                                  size: 16),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
          ),
          if (items.isNotEmpty)
            Container(
              padding: const EdgeInsets.all(20),
              decoration: const BoxDecoration(
                color: AppColors.background,
                border: Border(top: BorderSide(color: Colors.black26)),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Total',
                          style: TextStyle(
                              color: AppColors.textGrey, fontSize: 15)),
                      Text('\$${appState.cartTotal.toStringAsFixed(2)}',
                          style: const TextStyle(
                              color: AppColors.textWhite,
                              fontSize: 20,
                              fontWeight: FontWeight.bold)),
                    ],
                  ),
                  const SizedBox(height: 14),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        showDialog(
                          context: context,
                          builder: (_) => AlertDialog(
                            backgroundColor: AppColors.card,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16)),
                            title: const Text('Order Placed! 🎉',
                                style: TextStyle(color: AppColors.textWhite)),
                            content: const Text(
                                'Your coffee order has been placed successfully.',
                                style: TextStyle(color: AppColors.textGrey)),
                            actions: [
                              TextButton(
                                onPressed: () {
                                  appState.clearCart();
                                  Navigator.pop(context);
                                },
                                child: const Text('OK',
                                    style: TextStyle(color: AppColors.orange)),
                              ),
                            ],
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.orange,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                      ),
                      child: const Text('Checkout',
                          style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold)),
                    ),
                  ),
                ],
              ),
            ),
        ],
      );
  }
}

