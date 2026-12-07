import 'package:flutter/material.dart';
import 'app.dart';
import 'services/food_images.dart';
import 'state/app_state.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await FoodImages.load();
  final state = AppState();
  await state.load();
  runApp(NaijaMealsApp(state: state));
}
