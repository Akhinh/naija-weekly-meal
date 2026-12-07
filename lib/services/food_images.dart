import 'package:flutter/services.dart';

/// Turns a dish name into its photo file name (without extension).
///   "Jollof Rice and Chicken"   -> "jollof_rice_and_chicken"
///   "Ewedu, Gbegiri and Amala"  -> "ewedu_gbegiri_and_amala"
String foodSlug(String food) => food
    .toLowerCase()
    .replaceAll(RegExp(r'[^a-z0-9]+'), '_')
    .replaceAll(RegExp(r'^_+|_+$'), '');

/// Looks up bundled photos in assets/foods/. A dish without a photo simply
/// returns null, and the UI shows a leaf placeholder instead.
class FoodImages {
  static const folder = 'assets/foods/';
  static const _extensions = ['jpg', 'jpeg', 'png', 'webp'];
  static Set<String> _available = {};

  /// Call once at startup, before runApp.
  static Future<void> load() async {
    try {
      final manifest = await AssetManifest.loadFromAssetBundle(rootBundle);
      _available = manifest.listAssets().where((p) => p.startsWith(folder)).toSet();
    } catch (_) {
      _available = {};
    }
  }

  static String? pathFor(String food) {
    final slug = foodSlug(food);
    for (final ext in _extensions) {
      final path = '$folder$slug.$ext';
      if (_available.contains(path)) return path;
    }
    return null;
  }
}
