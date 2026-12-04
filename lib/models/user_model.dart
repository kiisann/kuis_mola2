class UserModel {
  const UserModel({required this.name, required this.email});

  final String name;
  final String email;

  factory UserModel.fromJson(Map<String, dynamic> json) {
    final name = json['name'];
    final email = json['email'];
    if (name is! String || name.trim().isEmpty || email is! String) {
      throw const FormatException('Nama atau email pengguna tidak valid.');
    }
    return UserModel(name: name, email: email);
  }
}
