import 'dart:math';
import 'package:flutter_test/flutter_test.dart';
import 'package:naija_meals/data/food_pool.dart';
import 'package:naija_meals/models/week.dart';
import 'package:naija_meals/services/meal_generator.dart';

void main() {
  test('every slot pool has enough dishes for 7 mains + 2 alternatives', () {
    for (final slot in slots) {
      expect(pool[slot]!.length, greaterThanOrEqualTo(9), reason: slot);
      expect(pool[slot]!.toSet().length, pool[slot]!.length, reason: '$slot has duplicates');
    }
  });

  group('generateWeek', () {
    for (var seed = 0; seed < 50; seed++) {
      test('rules hold for seed $seed', () {
        final week = generateWeek(random: Random(seed));
        expect(week.length, 7);

        for (final slot in slots) {
          final mains = [for (final day in week) day[slot]!.main];
          expect(mains.toSet().length, 7, reason: 'a main repeated in $slot');

          for (final day in week) {
            final meal = day[slot]!;
            expect(meal.alts.length, 2);
            expect(meal.alts.toSet().length, 2, reason: 'duplicate alternatives');
            for (final alt in meal.alts) {
              expect(mains.contains(alt), isFalse, reason: '$alt is also a main in $slot');
              expect(pool[slot]!.contains(alt), isTrue);
            }
          }
        }
      });
    }
  });

  test('week survives a JSON round trip', () {
    final week = generateWeek(random: Random(1));
    final copy = weekFromJson(weekToJson(week));
    for (var d = 0; d < 7; d++) {
      for (final slot in slots) {
        expect(copy[d][slot]!.main, week[d][slot]!.main);
        expect(copy[d][slot]!.alts, week[d][slot]!.alts);
      }
    }
  });
}
