class CategoryProductModel {
  final int? id;
  final String? storeId;
  final String? type;

  const CategoryProductModel({this.id, this.storeId, this.type});

  factory CategoryProductModel.fromJson(Map<String, dynamic> json) {
    return CategoryProductModel(
      id: json['id'] as int?,
      storeId: json['store_id'] as String?,
      type: json['type'] as String?,
    );
  }
}
