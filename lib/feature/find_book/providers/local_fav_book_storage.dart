import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/book_response_model.dart';

class LocalStorageService {
  static const String _favoritesKey = 'favorites';

  /// Save favorites list to SharedPreferences
  Future<void> saveFavorites(List<Item> favorites) async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = jsonEncode(favorites.map((e) => e.toJson()).toList());
    await prefs.setString(_favoritesKey, encoded);
  }

  /// Load favorites list from SharedPreferences
  Future<List<Item>> loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getString(_favoritesKey);
    if (saved == null) return [];
    final List decoded = jsonDecode(saved);
    return decoded.map((e) => Item.fromJson(e)).toList();
  }

  /// Clear favorites (optional utility)
  Future<void> clearFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_favoritesKey);
  }
}
