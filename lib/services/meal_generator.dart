import 'dart:math';
import '../data/food_pool.dart';
import '../models/meal.dart';
import '../models/week.dart';

/// Builds a random week.
///
/// Rules:
///  * a main meal never repeats within a week (per slot);
///  * every meal gets two alternatives drawn from foods that are not a main
///    that week, so alternatives never clash with the menu or each other.
///
/// Pass a seeded [random] to get a repeatable result (used in tests).
Week generateWeek({Random? random}) {
  final rng = random ?? Random();
  final week = List.generate(7, (_) => <String, Meal>{});
  for (final slot in slots) {
    final shuffled = [...pool[slot]!]..shuffle(rng);
    final mains = shuffled.take(7).toList();
    final rest = shuffled.skip(7).toList();
    for (var d = 0; d < 7; d++) {
      week[d][slot] = Meal(
        mains[d],
        [rest[(2 * d) % rest.length], rest[(2 * d + 1) % rest.length]],
      );
    }
  }
  return week;
}
