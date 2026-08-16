import 'package:flutter/material.dart';
import '../models/coffee.dart';

class CoffeeThumb extends StatelessWidget {
  final Coffee coffee;
  final double size;
  final double radius;
  final BoxFit fit;

  const CoffeeThumb({
    super.key,
    required this.coffee,
    this.size = 60,
    this.radius = 12,
    this.fit = BoxFit.cover,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: SizedBox(
        width: size,
        height: size,
        child: coffee.imagePath != null
            ? Image.asset(
                coffee.imagePath!,
                fit: fit,
                errorBuilder: (context, error, stackTrace) => _placeholder(),
              )
            : _placeholder(),
      ),
    );
  }

  Widget _placeholder() {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: coffee.gradient,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Icon(
        Icons.local_cafe,
        color: Colors.white.withOpacity(0.9),
        size: size * 0.5,
      ),
    );
  }
}
