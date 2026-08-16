import 'package:flutter/material.dart';

class Coffee {
  final String id;
  final String name;
  final String description;
  final String category;
  final double basePrice;
  final List<Color> gradient;
  final String? imagePath;

  const Coffee({
    required this.id,
    required this.name,
    required this.description,
    required this.category,
    required this.basePrice,
    required this.gradient,
    this.imagePath,
  });
}

final List<Coffee> coffeeMenu = [
  const Coffee(
    id: 'cappuccino',
    name: 'Cappuccino',
    description: 'A perfect balance of espresso, steamed milk, and foam. Smooth, rich and classic.',
    category: 'Cappuccino',
    basePrice: 3.80,
    gradient: [Color(0xFF6F4E37), Color(0xFF3C2A21)],
    imagePath: 'assets/images/cappuccino.jpg',
  ),

  const Coffee(
    id: 'caramel_macchiato',
    name: 'Caramel Macchiato',
    description: 'Caramel with steamed milk',
    category: 'Latte',
    basePrice: 3.80,
    gradient: [Color(0xFF5A3A2E), Color(0xFF2B1D16)],
    imagePath: 'assets/images/caramel_macchiato.jpg',
  ),

  const Coffee(
    id: 'cold_brew',
    name: 'Cold Brew',
    description: 'Cool & Refreshing',
    category: 'Espresso',
    basePrice: 4.20,
    gradient: [Color(0xFFC8956A), Color(0xFF7A5230)],
    imagePath: 'assets/images/cold_brew.jpg',
  ),

  const Coffee(
    id: 'espresso',
    name: 'Espresso',
    description: 'Strong and bold coffee',
    category: 'Espresso',
    basePrice: 2.50,
    gradient: [Color(0xFF8B5E3C), Color(0xFF4A2E1D)],
    imagePath: 'assets/images/espresso.jpg',
  ),

  const Coffee(
    id: 'flat_white',
    name: 'Flat White',
    description: 'Rich & Creamy Coffee',
    category: 'Cappuccino',
    basePrice: 3.00,
    gradient: [Color(0xFFD9A05B), Color(0xFF7A4E28)],
    imagePath: 'assets/images/flat_white.jpg',
  ),

  const Coffee(
    id: 'frappuccino',
    name: 'Frappuccino',
    description: 'Blended iced coffee treat',
    category: 'Mocha',
    basePrice: 4.50,
    gradient: [Color(0xFFBE9370), Color(0xFF5C3D26)],
    imagePath: 'assets/images/frappuccino.jpg',
  ),

  const Coffee(
    id: 'iced_mocha',
    name: 'Iced Mocha',
    description: 'Chilled chocolatey coffee',
    category: 'Mocha',
    basePrice: 4.10,
    gradient: [Color(0xFF6B4226), Color(0xFF3A2414)],
    imagePath: 'assets/images/iced_mocha.jpg',
  ),

  const Coffee(
    id: 'latte',
    name: 'Latte',
    description: 'Smooth and creamy coffee',
    category: 'Latte',
    basePrice: 3.80,

    gradient: [Color(0xFFA9C9D9), Color(0xFF5C7A8A)],
    imagePath: 'assets/images/latte.jpg',
  ),
  const Coffee(
  id: 'salted',
  name: 'Salted',
  description: 'Blended iced coffee treat',
  category: 'Mocha',
  basePrice: 4.50,
  gradient: [
    Color(0xFF3B2A20),
    Color(0xFF1E1611),
  ],
  imagePath: 'assets/images/salted.jpg',
),

const Coffee(
  id: 'caramel',
  name: 'Caramel',
  description: 'Chilled chocolatey coffee',
  category: 'Mocha',
  basePrice: 4.10,
  gradient: [
    Color(0xFF6B4226),
    Color(0xFF3A2414),
  ],
  imagePath: 'assets/images/caramel.jpg',
),

  
];

const List<String> categories = [
  'All',
  'Espresso',
  'Cappuccino',
  'Latte',
  'Mocha',
];

const List<String> sizes = ['S', 'M', 'L'];

const List<String> milkOptions = [
  'Regular',
  'Skimmed',
  'Oat Milk',
  'Almond Milk',
];

class Extra {
  final String name;
  final double price;

  const Extra(this.name, this.price);
}

const List<Extra> extraOptions = [
  Extra('Extra Shot', 0.50),
  Extra('Caramel Syrup', 0.50),
];

// Price adjustment for size relative to base (M) price
double sizeAdjustment(String size) {
  switch (size) {
    case 'S':
      return -0.50;
    case 'L':
      return 0.60;
    default:
      return 0.0;
  }
}