class Playlist {
  final int id;
  final String name;
  final String description;

  Playlist({
    required this.id,
    required this.name,
    required this.description,
  });

  factory Playlist.fromJson(Map<String, dynamic> json) {
    return Playlist(
      id: json['id'],
      name: json['name'],
      description: json['description'] ?? '',
    );
  }
}