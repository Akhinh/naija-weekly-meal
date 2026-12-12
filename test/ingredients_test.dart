import 'package:flutter_test/flutter_test.dart';
import 'package:naija_meals/data/food_pool.dart';
import 'package:naija_meals/data/ingredients.dart';
import 'package:naija_meals/services/shopping_list.dart';

void main() {
  final allDishes = [for (final dishes in pool.values) ...dishes];

  test('every dish has a non-empty ingredient list', () {
    for (final dish in allDishes) {
      expect(ingredients[dish], isNotNull, reason: 'No ingredients for "$dish" in ingredients.dart');
      expect(ingredients[dish]!, isNotEmpty, reason: '"$dish" has an empty ingredient list');
    }
  });

  test('every ingredient entry matches a dish name (catches typos)', () {
    for (final key in ingredients.keys) {
      expect(allDishes.contains(key), isTrue, reason: '"$key" is not a dish in food_pool.dart');
    }
  });

  test('no dish lists the same ingredient twice', () {
    ingredients.forEach((dish, list) {
      final keys = list.map(ingredientKey).toList();
      expect(keys.toSet().length, keys.length, reason: 'Duplicate ingredient in "$dish"');
    });
  });
}
