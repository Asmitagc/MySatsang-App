class Satsang {
  final int id;
  final String title;
  final String speaker;
  final String youtubeUrl;
  final int playlistId;

  Satsang({
    required this.id,
    required this.title,
    required this.speaker,
    required this.youtubeUrl,
    required this.playlistId,
  });

  factory Satsang.fromJson(Map<String, dynamic> json) {
    return Satsang(
      id: json['id'],
      title: json['title'],
      speaker: json['speaker'] ?? '',
      youtubeUrl: json['youtube_url'],
      playlistId: json['playlist_id'],
    );
  }
}