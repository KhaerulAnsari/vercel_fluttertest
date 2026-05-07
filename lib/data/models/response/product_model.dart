class ProductModel {
  final int? id;
  final String? productName;
  final String? title;
  final String? storeId;
  final String? profileUrl;
  final String? productType;
  final double? price;
  final double? stock;

  const ProductModel({
    this.id,
    this.productName,
    this.title,
    this.storeId,
    this.profileUrl,
    this.price,
    this.stock,
    this.productType,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'] ?? 0,
      productName: json['product_name'] ?? '',
      title: json['title'] ?? '',
      storeId: json['store_id'] ?? '',
      profileUrl: json['profile_url'] ?? '',
      price: (json['price'] as num?)?.toDouble() ?? 0.0,
      stock: (json['stock'] as num?)?.toDouble() ?? 0.0,
      productType: json['product_type'] ?? '',
    );
  }
}
