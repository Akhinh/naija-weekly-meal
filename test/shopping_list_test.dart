import 'dart:math';
import 'package:flutter_test/flutter_test.dart';
import 'package:naija_meals/models/meal.dart';
import 'package:naija_meals/models/week.dart';
import 'package:naija_meals/services/meal_generator.dart';
import 'package:naija_meals/services/shopping_list.dart';

Week fakeWeek(String morning, String afternoon, String night) => List.generate(
      7,
      (_) => {
        'Morning': Meal(morning, []),
        'Afternoon': Meal(afternoon, []),
        'Night': Meal(night, []),
      },
    );

void main() {
  test('duplicates merge and count the distinct meals that need them', () {
    final list = buildShoppingList(fakeWeek('Bread and Egg', 'Native Jollof Rice', 'Nkwobi'));
    final onions = list.firstWhere((i) => i.key == 'onions');
    expect(onions.count, 3);
    expect(list.map((i) => i.key).toSet().length, list.length);
  });

  test('list is sorted A to Z', () {
    final keys = buildShoppingList(generateWeek(random: Random(3))).map((i) => i.key).toList();
    expect(keys, [...keys]..sort());
  });

  test('a generated week produces a shopping list with no missing dishes', () {
    final week = generateWeek(random: Random(7));
    expect(buildShoppingList(week), isNotEmpty);
    expect(dishesMissingIngredients(week), isEmpty);
  });

  test('dishes without ingredients are reported', () {
    final week = fakeWeek('Mystery dish', 'Native Jollof Rice', 'Nkwobi');
    expect(dishesMissingIngredients(week), ['Mystery dish']);
  });
}
