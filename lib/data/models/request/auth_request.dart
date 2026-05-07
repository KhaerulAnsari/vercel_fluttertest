class AuthRequest {
  final String? name;
  final String email;
  final String password;
  final String? phoneNumber;
  final String? imageUrl;

  AuthRequest({
    this.name,
    required this.email,
    required this.password,
    this.phoneNumber,
    this.imageUrl,
  });
}
