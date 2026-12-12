import 'package:flutter/material.dart';
import '../data/ingredients.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import 'food_image.dart';
import 'heart_button.dart';

/// Bottom sheet with the dish photo and its ingredients.
Future<void> showDishDetail(BuildContext context, AppState state, String food) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: cream,
    clipBehavior: Clip.antiAlias,
    shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
    builder: (context) => DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.85,
      minChildSize: 0.5,
      maxChildSize: 0.95,
      builder: (context, controller) => _DishDetail(food: food, state: state, controller: controller),
    ),
  );
}

class _DishDetail extends StatelessWidget {
  final String food;
  final AppState state;
  final ScrollController controller;
  const _DishDetail({required this.food, required this.state, required this.controller});

  @override
  Widget build(BuildContext context) {
    final items = ingredientsFor(food);
    final hasItems = items != null && items.isNotEmpty;
    return ListView(
      controller: controller,
      padding: EdgeInsets.zero,
      children: [
        Center(
          child: Container(
            margin: const EdgeInsets.only(top: 10, bottom: 12),
            width: 40,
            height: 4,
            decoration: BoxDecoration(color: line, borderRadius: BorderRadius.circular(2)),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Stack(
              children: [
                AspectRatio(aspectRatio: 4 / 3, child: FoodImage(food: food, height: double.infinity)),
                Positioned(
                  right: 10,
                  top: 10,
                  child: ListenableBuilder(
                    listenable: state,
                    builder: (_, __) => HeartButton(
                      on: state.favourites.contains(food),
                      onTap: () => state.toggleFavourite(food),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 18, 20, 0),
          child: Text(food, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color: ink, height: 1.2, letterSpacing: -0.3)),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 4),
          child: Text(
            hasItems ? 'INGREDIENTS  ·  ${items.length}' : 'INGREDIENTS',
            style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700, letterSpacing: 1, color: muted),
          ),
        ),
        if (!hasItems)
          const Padding(
            padding: EdgeInsets.fromLTRB(20, 8, 20, 0),
            child: Text('Ingredients for this dish are coming soon.', style: TextStyle(color: muted, height: 1.4)),
          )
        else
          for (final item in items) _IngredientRow(item),
        const SizedBox(height: 32),
      ],
    );
  }
}

class _IngredientRow extends StatelessWidget {
  final String name;
  const _IngredientRow(this.name);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: line))),
      child: Row(
        children: [
          const Icon(Icons.eco_outlined, size: 18, color: leaf),
          const SizedBox(width: 12),
          Expanded(child: Text(name, style: const TextStyle(fontSize: 16, color: ink))),
        ],
      ),
    );
  }
}
