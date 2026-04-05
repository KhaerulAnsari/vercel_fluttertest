class UserModel {
  final String? id;
  final String key;
  final String name;
  final String phone;
  final String email;
  final String profilePicture;

  UserModel({
    this.id,
    required this.key,
    required this.name,
    required this.phone,
    required this.email,
    required this.profilePicture,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] ?? '',
      key: json['firebase_uid'] ?? '',
      name: json['name'] ?? '',
      phone: json['phone'] ?? '',
      email: json['email'] ?? '',
      profilePicture: json['profile_picture'] ?? '',
    );
  }
}
