import 'package:flutter/material.dart';
import '../models/satsang.dart';
import '../services/supabase_service.dart';
import 'player_screen.dart';

class VideoListScreen extends StatefulWidget {
  final int playlistId;
  final String playlistName;

  const VideoListScreen({
    super.key,
    required this.playlistId,
    required this.playlistName,
  });

  @override
  State<VideoListScreen> createState() =>
      _VideoListScreenState();
}

class _VideoListScreenState extends State<VideoListScreen> {
  final SupabaseService service = SupabaseService();

  List<Satsang> videos = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    loadVideos();
  }

  Future<void> loadVideos() async {
    final data =
        await service.fetchByPlaylist(widget.playlistId);

    setState(() {
      videos = data;
      loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDF6F0),

      appBar: AppBar(
        backgroundColor: Colors.deepOrange,
        title: Text(widget.playlistName),
      ),

      body: loading
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: videos.length,
              itemBuilder: (context, index) {
                final v = videos[index];

                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            PlayerScreen(satsang: v),
                      ),
                    );
                  },
                  child: Container(
                    margin:
                        const EdgeInsets.only(bottom: 16),
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius:
                          BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          blurRadius: 8,
                          offset: const Offset(0, 4),
                          color:
                              Colors.black.withOpacity(0.08),
                        ),
                      ],
                    ),

                    child: Row(
                      children: [
                        Container(
                          height: 60,
                          width: 60,
                          decoration: BoxDecoration(
                            color:
                                Colors.deepOrange.shade100,
                            borderRadius:
                                BorderRadius.circular(16),
                          ),
                          child: const Icon(
                            Icons.play_arrow_rounded,
                            color: Colors.deepOrange,
                            size: 34,
                          ),
                        ),

                        const SizedBox(width: 16),

                        Expanded(
                          child: Column(
                            crossAxisAlignment:
                                CrossAxisAlignment.start,
                            children: [
                              Text(
                                v.title,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight:
                                      FontWeight.bold,
                                ),
                              ),

                              const SizedBox(height: 6),

                              Text(
                                v.speaker,
                                style: const TextStyle(
                                  color: Colors.grey,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}