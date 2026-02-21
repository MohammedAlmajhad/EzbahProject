class Episode {
  final String title;
  final String imageUrl;
  final String youtubeUrl;
  final String description;

  Episode({
    required this.title,
    required this.imageUrl,
    required this.youtubeUrl,
    required this.description,
  });
  factory Episode.fromJson(Map<String, dynamic> json) {
    return Episode(
      title: json['title'] ?? '',
      imageUrl: json['imageUrl'] ?? '',
      youtubeUrl: json['youtubeUrl'] ?? '',
      description: json['description'] ?? '',
    );
  }

  String? get summary => null;

  String? get videoUrl => null;

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'imageUrl': imageUrl,
      'youtubeUrl': youtubeUrl,
      'description': description,
    };
  }
}
