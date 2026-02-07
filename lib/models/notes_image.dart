class NotesImage {
  final String id;
  final String title;
  final String description;
  final String? imageUrl;
  final DateTime createdAt;

  NotesImage({
    required this.id,
    required this.title,
    required this.description,
    required this.createdAt,
    this.imageUrl,
  });

  factory NotesImage.fromJson(Map<String, dynamic> json) => NotesImage(
    id: json['id'],
    title: json['title'],
    description: json['description'],
    imageUrl: json['image_url'],
    createdAt: DateTime.parse(json['created_at']),
  );

  Map<String, dynamic> toJson() {
    return {'title': title, 'description': description};
  }
}
