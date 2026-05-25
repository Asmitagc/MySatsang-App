import 'package:flutter/material.dart';
import 'package:youtube_player_iframe/youtube_player_iframe.dart';

import '../models/satsang.dart';
import '../services/favorite_service.dart';

class PlayerScreen extends StatefulWidget {
  final Satsang satsang;

  const PlayerScreen({super.key, required this.satsang});

  @override
  State<PlayerScreen> createState() => _PlayerScreenState();
}

class _PlayerScreenState extends State<PlayerScreen> {
  late YoutubePlayerController controller;

  final FavoriteService favoriteService = FavoriteService();

  bool isFavorite = false;

  @override
  void initState() {
    super.initState();

    loadFavoriteStatus();

    final videoId = YoutubePlayerController.convertUrlToId(
      widget.satsang.youtubeUrl,
    );

    controller = YoutubePlayerController.fromVideoId(
      videoId: videoId ?? '',
      autoPlay: false,
      params: const YoutubePlayerParams(
        showControls: true,
        showFullscreenButton: true,
      ),
    );
  }

  Future<void> loadFavoriteStatus() async {
    bool result = await favoriteService.isFavorite(
      widget.satsang.id.toString(),
    );

    setState(() {
      isFavorite = result;
    });
  }

  Future<void> toggleFavorite() async {
    final id = widget.satsang.id.toString();

    if (isFavorite) {
      await favoriteService.removeFavorite(id);
    } else {
      await favoriteService.addFavorite(id);
    }

    setState(() {
      isFavorite = !isFavorite;
    });
  }

  @override
  void dispose() {
    controller.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = widget.satsang;

    return Scaffold(
      backgroundColor: const Color(0xFFFDF6F0),

      appBar: AppBar(
        backgroundColor: Colors.deepOrange,

        title: Text(s.title),

        actions: [
          // ❤️ FAVORITE BUTTON
          IconButton(
            onPressed: toggleFavorite,

            icon: Icon(
              isFavorite ? Icons.favorite : Icons.favorite_border,
              color: isFavorite ? Colors.white : Colors.white,
            ),
          ),
        ],
      ),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            YoutubePlayer(controller: controller),

            Padding(
              padding: const EdgeInsets.all(18),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    s.title,

                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 12),

                  Row(
                    children: [
                      CircleAvatar(
                        backgroundColor: Colors.deepOrange.shade100,

                        child: const Icon(
                          Icons.person,
                          color: Colors.deepOrange,
                        ),
                      ),

                      const SizedBox(width: 10),

                      Text(
                        s.speaker,

                        style: const TextStyle(
                          fontSize: 16,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 24),

                  Container(
                    padding: const EdgeInsets.all(16),

                    decoration: BoxDecoration(
                      color: Colors.orange.shade50,

                      borderRadius: BorderRadius.circular(18),
                    ),

                    child: const Text(
                      "📿 Listen carefully and absorb the wisdom peacefully.",

                      style: TextStyle(fontSize: 15, height: 1.5),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
