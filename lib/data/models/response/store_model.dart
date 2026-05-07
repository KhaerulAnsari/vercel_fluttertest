class StoreModel {
  final String? id;
  final String? userId;
  final String? storeName;
  final String? storeType;
  final String? profileUrl;
  final String? storeAddress;

  StoreModel({
    this.id,
    this.userId,
    this.storeName,
    this.storeType,
    this.profileUrl,
    this.storeAddress,
  });

  factory StoreModel.fromJson(Map<String, dynamic> json) {
    return StoreModel(
      id: json['id'] ?? '',
      userId: json['user_id'] ?? '',
      storeName: json['store_name'] ?? '',
      storeType: json['store_type'] ?? '',
      profileUrl: json['profile_url'] ?? '',
      storeAddress: json['address'] ?? '',
    );
  }
}
