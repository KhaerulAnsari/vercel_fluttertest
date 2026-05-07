class CategoryShop {
  final int id;
  final String name;

  CategoryShop({required this.id, required this.name});

  factory CategoryShop.fromJson(Map<String, dynamic> json) {
    return CategoryShop(id: json['id'] ?? 0, name: json['name'] ?? '');
  }
}
