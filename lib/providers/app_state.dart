import 'package:flutter/material.dart';
import '../models/coffee.dart';
import '../models/cart_item.dart';

final AppState appState = AppState();

class AppState extends ChangeNotifier {
  final Set<String> _favoriteIds = {};
  final List<CartItem> _cartItems = [];
  String _searchQuery = '';
  String _selectedCategory = 'All';
  int _uidCounter = 0;

  // ---------- Favorites ----------
  Set<String> get favoriteIds => _favoriteIds;

  bool isFavorite(String coffeeId) => _favoriteIds.contains(coffeeId);

  void toggleFavorite(String coffeeId) {
    if (_favoriteIds.contains(coffeeId)) {
      _favoriteIds.remove(coffeeId);
    } else {
      _favoriteIds.add(coffeeId);
    }
    notifyListeners();
  }

  List<Coffee> get favoriteCoffees =>
      coffeeMenu.where((c) => _favoriteIds.contains(c.id)).toList();

  // ---------- Search / Category filter ----------
  String get searchQuery => _searchQuery;
  String get selectedCategory => _selectedCategory;

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  void setCategory(String category) {
    _selectedCategory = category;
    notifyListeners();
  }

  List<Coffee> get filteredCoffees {
    return coffeeMenu.where((c) {
      final matchesCategory =
          _selectedCategory == 'All' || c.category == _selectedCategory;
      final matchesSearch =
          c.name.toLowerCase().contains(_searchQuery.toLowerCase());
      return matchesCategory && matchesSearch;
    }).toList();
  }

  // ---------- Cart ----------
  List<CartItem> get cartItems => _cartItems;

  int get cartCount =>
      _cartItems.fold(0, (sum, item) => sum + item.quantity);

  double get cartTotal =>
      _cartItems.fold(0.0, (sum, item) => sum + item.totalPrice);

  void addToCart({
    required Coffee coffee,
    required String size,
    required String milk,
    required List<String> extras,
    required int quantity,
  }) {
    // Check if identical customization already exists -> merge quantity
    final existingIndex = _cartItems.indexWhere((item) =>
        item.coffee.id == coffee.id &&
        item.size == size &&
        item.milk == milk &&
        _sameExtras(item.extras, extras));

    if (existingIndex != -1) {
      _cartItems[existingIndex].quantity += quantity;
    } else {
      _uidCounter++;
      _cartItems.add(CartItem(
        cartId: 'cart_$_uidCounter',
        coffee: coffee,
        size: size,
        milk: milk,
        extras: extras,
        quantity: quantity, imagePath: '??',
      ));
    }
    notifyListeners();
  }

  bool _sameExtras(List<String> a, List<String> b) {
    if (a.length != b.length) return false;
    final sortedA = [...a]..sort();
    final sortedB = [...b]..sort();
    for (int i = 0; i < sortedA.length; i++) {
      if (sortedA[i] != sortedB[i]) return false;
    }
    return true;
  }

  void removeFromCart(String cartId) {
    _cartItems.removeWhere((item) => item.cartId == cartId);
    notifyListeners();
  }

  void incrementQuantity(String cartId) {
    final item = _cartItems.firstWhere((item) => item.cartId == cartId);
    item.quantity++;
    notifyListeners();
  }

  void decrementQuantity(String cartId) {
    final item = _cartItems.firstWhere((item) => item.cartId == cartId);
    if (item.quantity > 1) {
      item.quantity--;
    } else {
      _cartItems.removeWhere((i) => i.cartId == cartId);
    }
    notifyListeners();
  }

  void clearCart() {
    _cartItems.clear();
    notifyListeners();
  }
}
