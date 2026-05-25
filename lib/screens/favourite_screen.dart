import 'package:flutter/material.dart';
import '../models/satsang.dart';
import '../services/supabase_service.dart';
import '../services/favorite_service.dart';
import 'player_screen.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  final SupabaseService service = SupabaseService();
  final FavoriteService favoriteService = FavoriteService();

  List<Satsang> allVideos = [];
  List<Satsang> favoriteVideos = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    loadFavorites();
  }

  Future<void> loadFavorites() async {
    try {
      // 1. Get all videos from database
      final videos = await service.fetchAllSatsangs();

      // 2. Get favorite IDs from storage
      final favIds = await favoriteService.getFavorites();

      // 3. Filter videos
      final filtered = videos.where((video) {
        return favIds.contains(video.id.toString());
      }).toList();

      setState(() {
        allVideos = videos;
        favoriteVideos = filtered;
        loading = false;
      });
    } catch (e) {
      debugPrint("Error loading favorites: $e");

      setState(() {
        loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "My Favorite Satsang",
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.deepOrange,
      ),

      body: loading
          ? const Center(child: CircularProgressIndicator())
          : favoriteVideos.isEmpty
          ? const Center(
              child: Text("No favorites yet", style: TextStyle(fontSize: 16)),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: favoriteVideos.length,
              itemBuilder: (context, index) {
                final video = favoriteVideos[index];

                return Card(
                  child: ListTile(
                    title: Text(video.title),
                    subtitle: Text(video.speaker),

                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => PlayerScreen(satsang: video),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
    );
  }
}
