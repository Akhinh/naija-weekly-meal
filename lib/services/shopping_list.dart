import '../data/food_pool.dart';
import '../data/ingredients.dart';
import '../models/week.dart';

/// Normalised key used to merge duplicates ("Onions" == "onions ").
String ingredientKey(String name) => name.toLowerCase().trim().replaceAll(RegExp(r'\s+'), ' ');

class ShoppingItem {
  final String key;
  final String name;
  final List<String> meals; // distinct dishes that need this item
  ShoppingItem(this.key, this.name, this.meals);
  int get count => meals.length;
}

/// Combines the ingredients of every main meal in [week] into one list,
/// merging duplicates and sorting A to Z.
List<ShoppingItem> buildShoppingList(Week week) {
  final items = <String, ShoppingItem>{};
  for (final day in week) {
    for (final slot in slots) {
      final dish = day[slot]!.main;
      for (final ingredient in ingredientsFor(dish) ?? const <String>[]) {
        final key = ingredientKey(ingredient);
        final item = items.putIfAbsent(key, () => ShoppingItem(key, ingredient.trim(), []));
        if (!item.meals.contains(dish)) item.meals.add(dish);
      }
    }
  }
  return items.values.toList()..sort((a, b) => a.key.compareTo(b.key));
}

/// Dishes in [week] that have no ingredient list yet.
List<String> dishesMissingIngredients(Week week) {
  final missing = <String>{};
  for (final day in week) {
    for (final slot in slots) {
      final dish = day[slot]!.main;
      if ((ingredientsFor(dish) ?? const <String>[]).isEmpty) missing.add(dish);
    }
  }
  return missing.toList();
}
