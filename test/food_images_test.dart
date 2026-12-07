import 'package:flutter_test/flutter_test.dart';
import 'package:naija_meals/data/food_pool.dart';
import 'package:naija_meals/services/food_images.dart';

void main() {
  test('foodSlug builds clean file names', () {
    expect(foodSlug('Jollof Rice and Chicken'), 'jollof_rice_and_chicken');
    expect(foodSlug('Ewedu, Gbegiri and Amala'), 'ewedu_gbegiri_and_amala');
    expect(foodSlug('Masa'), 'masa');
  });

  test('every dish has a unique photo file name', () {
    final all = [for (final dishes in pool.values) ...dishes];
    final slugs = all.map(foodSlug).toList();
    expect(slugs.toSet().length, slugs.length, reason: 'two dishes share a file name');
  });

  test('a dish with no bundled photo returns null (placeholder shown)', () {
    expect(FoodImages.pathFor('Jollof Rice and Chicken'), isNull);
  });
}
