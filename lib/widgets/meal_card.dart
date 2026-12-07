import 'package:flutter/material.dart';
import '../models/meal.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import 'food_image.dart';
import 'heart_button.dart';

class MealCard extends StatelessWidget {
  final String slot;
  final Meal meal;
  final AppState state;
  const MealCard({super.key, required this.slot, required this.meal, required this.state});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      clipBehavior: Clip.antiAlias,
      decoration: cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              AspectRatio(
                aspectRatio: 4 / 3,
                child: FoodImage(food: meal.main, height: double.infinity),
              ),
              Positioned(
                left: 12,
                top: 12,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(color: cream, borderRadius: BorderRadius.circular(20)),
                  child: Text(
                    slot.toUpperCase(),
                    style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w800, letterSpacing: 1, color: forest),
                  ),
                ),
              ),
              Positioned(
                right: 10,
                top: 10,
                child: HeartButton(
                  on: state.favourites.contains(meal.main),
                  onTap: () => state.toggleFavourite(meal.main),
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 6),
            child: Text(meal.main, style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w700, color: ink, height: 1.25)),
          ),
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 8, 16, 4),
            child: Text('ALTERNATIVES', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, letterSpacing: 1, color: muted)),
          ),
          for (var i = 0; i < meal.alts.length; i++) _AltRow(food: meal.alts[i], onUse: () => state.swap(meal, i)),
          const SizedBox(height: 8),
        ],
      ),
    );
  }
}

class _AltRow extends StatelessWidget {
  final String food;
  final VoidCallback onUse;
  const _AltRow({required this.food, required this.onUse});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onUse,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        child: Row(
          children: [
            ClipRRect(borderRadius: BorderRadius.circular(10), child: FoodImage(food: food, height: 48, width: 48)),
            const SizedBox(width: 12),
            Expanded(child: Text(food, style: const TextStyle(fontSize: 15, color: ink, fontWeight: FontWeight.w500))),
            const Icon(Icons.swap_vert, size: 20, color: leaf),
            const SizedBox(width: 4),
            const Text('Use', style: TextStyle(color: leaf, fontWeight: FontWeight.w700, fontSize: 14)),
          ],
        ),
      ),
    );
  }
}
