class Notes {
  final String id;
  final String title;
  final String description;
  final DateTime createdAt;

  Notes({
    required this.id,
    required this.title,
    required this.description,
    required this.createdAt,
  });

  factory Notes.fromJson(Map<String, dynamic> json) {
    return Notes(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      createdAt: DateTime.parse(json['created_at'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'description': description,
    };
  }
}