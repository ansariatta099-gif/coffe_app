import 'coffee.dart';

class CartItem {
  final String cartId; // unique per customization combo
  final Coffee coffee;
  final String size;
  final String milk;
  final String imagePath; // optional image path for the coffee
  final List<String> extras;

  int quantity;

  CartItem({
    required this.cartId,
    required this.coffee,
    required this.size,
    required this.milk,
    required this.extras,
    required this.imagePath,
    this.quantity = 1, 
  });

  double get unitPrice {
    double price = coffee.basePrice + sizeAdjustment(size);
    for (final extraName in extras) {
      final extra = extraOptions.firstWhere((e) => e.name == extraName);
      price += extra.price;
    }
    return price;
  }

  double get totalPrice => unitPrice * quantity;
}
