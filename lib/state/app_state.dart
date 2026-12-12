import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/meal.dart';
import '../models/saved_plan.dart';
import '../models/week.dart';
import '../services/meal_generator.dart';
import '../utils/date_helpers.dart';

class AppState extends ChangeNotifier {
  late SharedPreferences _prefs;
  late Week week;
  late DateTime weekStart;
  Set<String> favourites = {};
  List<SavedPlan> plans = [];
  Set<String> shoppingChecked = {};

  Future<void> load() async {
    _prefs = await SharedPreferences.getInstance();
    favourites = (_prefs.getStringList('favs') ?? []).toSet();
    shoppingChecked = (_prefs.getStringList('shopChecked') ?? []).toSet();
    try {
      plans = (_prefs.getStringList('plans') ?? []).map((s) => SavedPlan.fromJson(jsonDecode(s))).toList();
    } catch (_) {
      plans = [];
    }
    weekStart = sundayOf(DateTime.now());
    final storedWeek = _prefs.getString('week');
    if (storedWeek != null && _prefs.getString('weekStart') == weekStart.toIso8601String()) {
      try {
        week = weekFromJson(jsonDecode(storedWeek));
        return;
      } catch (_) {}
    }
    week = generateWeek(); // a new week has started: fresh suggestions
    shoppingChecked = {};
    _prefs.remove('shopChecked');
    _saveWeek();
  }

  void _saveWeek() {
    _prefs.setString('week', jsonEncode(weekToJson(week)));
    _prefs.setString('weekStart', weekStart.toIso8601String());
  }

  void _savePlans() => _prefs.setStringList('plans', plans.map((p) => jsonEncode(p.toJson())).toList());

  void newWeek() {
    week = generateWeek();
    _resetShopping();
    _saveWeek();
    notifyListeners();
  }

  /// Swaps a meal's main with one of its alternatives.
  void swap(Meal meal, int altIndex) {
    final old = meal.main;
    meal.main = meal.alts[altIndex];
    meal.alts[altIndex] = old;
    _saveWeek();
    notifyListeners();
  }

  void toggleFavourite(String food) {
    favourites.contains(food) ? favourites.remove(food) : favourites.add(food);
    _prefs.setStringList('favs', favourites.toList());
    notifyListeners();
  }

  void savePlan(String name) {
    plans.insert(0, SavedPlan(name, DateTime.now(), cloneWeek(week)));
    _savePlans();
    notifyListeners();
  }

  void usePlan(SavedPlan p) {
    week = cloneWeek(p.week);
    _resetShopping();
    _saveWeek();
    notifyListeners();
  }

  void deletePlan(SavedPlan p) {
    plans.remove(p);
    _savePlans();
    notifyListeners();
  }

  void _resetShopping() {
    shoppingChecked = {};
    _prefs.remove('shopChecked');
  }

  void toggleShopping(String key) {
    shoppingChecked.contains(key) ? shoppingChecked.remove(key) : shoppingChecked.add(key);
    _prefs.setStringList('shopChecked', shoppingChecked.toList());
    notifyListeners();
  }

  void clearShopping() {
    _resetShopping();
    notifyListeners();
  }
}
