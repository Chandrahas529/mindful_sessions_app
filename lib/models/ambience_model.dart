class Ambience {
  final int id;
  final String title;
  final String tag;
  final List<String> tags;
  final String description;
  final String image;
  final String audio;
  final int duration;

  Ambience({
    required this.id,
    required this.title,
    required this.tag,
    required this.tags,
    required this.description,
    required this.image,
    required this.audio,
    required this.duration,
  });

  factory Ambience.fromJson(Map<String, dynamic> json) {
    return Ambience(
      id: json["id"],
      title: json["title"],
      tag: json["tag"],
      tags: List<String>.from(json["tags"]),
      description: json["description"],
      image: json["image"],
      audio: json["audio"],
      duration: json["duration"],
    );
  }
}