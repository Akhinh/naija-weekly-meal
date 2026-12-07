import 'package:flutter/material.dart';
import '../services/food_images.dart';
import '../theme/app_theme.dart';

/// Shows the bundled photo for [food], or a leaf placeholder if there is none.
class FoodImage extends StatelessWidget {
  final String food;
  final double height;
  final double? width;
  const FoodImage({super.key, required this.food, required this.height, this.width});

  @override
  Widget build(BuildContext context) {
    final placeholder = Center(
      child: Icon(Icons.eco_outlined, color: leaf.withAlpha(120), size: height > 100 ? 40 : 22),
    );
    final path = FoodImages.pathFor(food);
    return Container(
      height: height,
      width: width ?? double.infinity,
      color: sage,
      child: path == null
          ? placeholder
          : Image.asset(
              path,
              fit: BoxFit.cover,
              cacheWidth: 900, // decode at a sensible size to save memory
              errorBuilder: (_, __, ___) => placeholder,
            ),
    );
  }
}
