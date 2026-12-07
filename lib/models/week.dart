import 'meal.dart';

/// week[dayIndex][slot] -> Meal. Day 0 is Sunday.
typedef Week = List<Map<String, Meal>>;

List weekToJson(Week w) => [
      for (final d in w) {for (final e in d.entries) e.key: e.value.toJson()}
    ];

Week weekFromJson(List data) => [
      for (final d in data)
        <String, Meal>{for (final e in (d as Map).entries) e.key as String: Meal.fromJson(e.value as Map)}
    ];

Week cloneWeek(Week w) => [
      for (final d in w) <String, Meal>{for (final e in d.entries) e.key: e.value.clone()}
    ];
