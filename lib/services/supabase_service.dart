import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/playlist.dart';
import '../models/satsang.dart';

class SupabaseService {
  final supabase = Supabase.instance.client;

  // 📁 Get all playlists
  Future<List<Playlist>> fetchPlaylists() async {
    final response = await supabase.from('playlists').select();

    return (response as List).map((e) => Playlist.fromJson(e)).toList();
  }

  // 🎥 Get videos by playlist
  Future<List<Satsang>> fetchByPlaylist(int playlistId) async {
    final response = await supabase
        .from('satsangs')
        .select()
        .eq('playlist_id', playlistId);

    return (response as List).map((e) => Satsang.fromJson(e)).toList();
  }

  Future<List<Satsang>> fetchAllSatsangs() async {
    final response = await supabase.from('satsangs').select();

    return (response as List).map((e) => Satsang.fromJson(e)).toList();
  }
}
