import 'package:flutter/material.dart';
import '../providers/app_state.dart';
import '../models/coffee.dart';
import '../theme/app_theme.dart';

class DetailScreen extends StatefulWidget {
  final Coffee coffee;
  const DetailScreen({super.key, required this.coffee});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  String selectedSize = 'M';
  String selectedMilk = 'Regular';
  final Set<String> selectedExtras = {};
  int quantity = 1;

  double get unitPrice {
    double price = widget.coffee.basePrice + sizeAdjustment(selectedSize);
    for (final name in selectedExtras) {
      final extra = extraOptions.firstWhere((e) => e.name == name);
      price += extra.price;
    }
    return price;
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: appState,
      builder: (context, _) {
        final isFav = appState.isFavorite(widget.coffee.id);
        return _buildScaffold(context, isFav);
      },
    );
  }

  Widget _buildScaffold(BuildContext context, bool isFav) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    onPressed: () => Navigator.maybePop(context),
                    icon: const Icon(Icons.arrow_back_ios_new,
                        color: AppColors.textWhite, size: 18),
                  ),
                  IconButton(
                    onPressed: () => appState.toggleFavorite(widget.coffee.id),
                    icon: Icon(
                      isFav ? Icons.favorite : Icons.favorite_border,
                      color: isFav ? AppColors.orange : AppColors.textWhite,
                    ),
                  ),
                ],
              ),
            ),
            // Big image
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 20),
              height: 240,
              clipBehavior: Clip.antiAlias,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                gradient: LinearGradient(
                  colors: widget.coffee.gradient,
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: widget.coffee.imagePath != null
                  ? Image.asset(
                      widget.coffee.imagePath!,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) => Icon(
                          Icons.local_cafe,
                          color: Colors.white.withOpacity(0.9),
                          size: 100),
                    )
                  : Icon(Icons.local_cafe,
                      color: Colors.white.withOpacity(0.9), size: 100),
            ),
            const SizedBox(height: 10),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(widget.coffee.name,
                            style: const TextStyle(
                                color: AppColors.textWhite,
                                fontSize: 24,
                                fontWeight: FontWeight.bold)),
                        Text('\$${unitPrice.toStringAsFixed(2)}',
                            style: const TextStyle(
                                color: AppColors.orange,
                                fontSize: 20,
                                fontWeight: FontWeight.bold)),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(widget.coffee.description,
                        style: const TextStyle(
                            color: AppColors.textGrey, height: 1.4)),
                    const SizedBox(height: 20),

                    const Text('Size',
                        style: TextStyle(
                            color: AppColors.textWhite,
                            fontWeight: FontWeight.bold)),
                    const SizedBox(height: 10),
                    Row(
                      children: sizes.map((s) {
                        final selected = selectedSize == s;
                        return Padding(
                          padding: const EdgeInsets.only(right: 10),
                          child: GestureDetector(
                            onTap: () => setState(() => selectedSize = s),
                            child: Container(
                              width: 46,
                              height: 46,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: selected
                                    ? AppColors.orange
                                    : AppColors.chipUnselected,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(s,
                                  style: TextStyle(
                                      color: selected
                                          ? Colors.white
                                          : AppColors.textGrey,
                                      fontWeight: FontWeight.bold)),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 20),

                    const Text('Milk',
                        style: TextStyle(
                            color: AppColors.textWhite,
                            fontWeight: FontWeight.bold)),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: milkOptions.map((m) {
                        final selected = selectedMilk == m;
                        return GestureDetector(
                          onTap: () => setState(() => selectedMilk = m),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 10),
                            decoration: BoxDecoration(
                              color: selected
                                  ? AppColors.orange
                                  : AppColors.chipUnselected,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(m,
                                style: TextStyle(
                                    color: selected
                                        ? Colors.white
                                        : AppColors.textGrey,
                                    fontSize: 13)),
                          ),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 20),

                    const Text('Extras',
                        style: TextStyle(
                            color: AppColors.textWhite,
                            fontWeight: FontWeight.bold)),
                    const SizedBox(height: 10),
                    Column(
                      children: extraOptions.map((extra) {
                        final selected = selectedExtras.contains(extra.name);
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: GestureDetector(
                            onTap: () {
                              setState(() {
                                if (selected) {
                                  selectedExtras.remove(extra.name);
                                } else {
                                  selectedExtras.add(extra.name);
                                }
                              });
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 16, vertical: 12),
                              decoration: BoxDecoration(
                                color: AppColors.chipUnselected,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    '${extra.name}   + \$${extra.price.toStringAsFixed(2)}',
                                    style: const TextStyle(
                                        color: AppColors.textWhite,
                                        fontSize: 13),
                                  ),
                                  Icon(
                                    selected
                                        ? Icons.check_box
                                        : Icons.check_box_outline_blank,
                                    color: selected
                                        ? AppColors.orange
                                        : AppColors.textGrey,
                                    size: 20,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 100),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        decoration: const BoxDecoration(
          color: AppColors.background,
          border: Border(top: BorderSide(color: Colors.black26)),
        ),
        child: SafeArea(
          top: false,
          child: Row(
            children: [
              Container(
                decoration: BoxDecoration(
                  color: AppColors.card,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    IconButton(
                      onPressed: () {
                        if (quantity > 1) setState(() => quantity--);
                      },
                      icon: const Icon(Icons.remove, color: AppColors.textWhite),
                    ),
                    Text('$quantity',
                        style: const TextStyle(
                            color: AppColors.textWhite,
                            fontWeight: FontWeight.bold,
                            fontSize: 16)),
                    IconButton(
                      onPressed: () => setState(() => quantity++),
                      icon: const Icon(Icons.add, color: AppColors.textWhite),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    appState.addToCart(
                      coffee: widget.coffee,
                      size: selectedSize,
                      milk: selectedMilk,
                      extras: selectedExtras.toList(),
                      quantity: quantity,
                    );
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('${widget.coffee.name} added to cart'),
                        backgroundColor: AppColors.orange,
                        duration: const Duration(seconds: 1),
                      ),
                    );
                    Navigator.maybePop(context);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.orange,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text('Add to Cart',
                          style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold)),
                      const SizedBox(width: 8),
                      Text('\$${(unitPrice * quantity).toStringAsFixed(2)}',
                          style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
