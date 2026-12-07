import 'dart:convert';
import 'package:http/http.dart' as http;

/// The key is supplied at build time and never stored in source:
///   flutter run --dart-define=PEXELS_KEY=your_key
const _pexelsKey = String.fromEnvironment('PEXELS_KEY');

final Map<String, Future<String?>> _cache = {};

/// Finds a photo URL for [food] on Pexels. Returns null when there is no key,
/// no result, or the request fails, so the UI can show a placeholder.
Future<String?> fetchFoodImage(String food) {
  if (_pexelsKey.isEmpty) return Future.value(null);
  return _cache.putIfAbsent(food, () async {
    try {
      final q = Uri.encodeQueryComponent('Nigerian $food');
      final res = await http.get(
        Uri.parse('https://api.pexels.com/v1/search?query=$q&per_page=1'),
        headers: {'Authorization': _pexelsKey},
      );
      final photos = jsonDecode(res.body)['photos'] as List;
      return photos.isEmpty ? null : photos.first['src']['large'] as String;
    } catch (_) {
      return null;
    }
  });
}
