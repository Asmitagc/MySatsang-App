import 'package:shared_preferences/shared_preferences.dart';

class FavoriteService {
  // 🔥 Get all favorite IDs
  Future<List<String>> getFavorites() async {
    final prefs = await SharedPreferences.getInstance();

    return prefs.getStringList('favorites') ?? [];
  }

  // ❤️ Add favorite
  Future<void> addFavorite(String videoId) async {
    final prefs = await SharedPreferences.getInstance();

    List<String> favorites = prefs.getStringList('favorites') ?? [];

    // prevent duplicate
    if (!favorites.contains(videoId)) {
      favorites.add(videoId);
    }

    await prefs.setStringList('favorites', favorites);
  }

  // ❌ Remove favorite
  Future<void> removeFavorite(String videoId) async {
    final prefs = await SharedPreferences.getInstance();

    List<String> favorites = prefs.getStringList('favorites') ?? [];

    favorites.remove(videoId);

    await prefs.setStringList('favorites', favorites);
  }

  // ✅ Check favorite
  Future<bool> isFavorite(String videoId) async {
    final prefs = await SharedPreferences.getInstance();

    List<String> favorites = prefs.getStringList('favorites') ?? [];

    return favorites.contains(videoId);
  }
}
