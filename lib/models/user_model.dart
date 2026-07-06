import 'mixin_model.dart';

// UserModel menggunakan mixin Validatable
class UserModel with Validatable {
  final String uid;
  final String nama;
  final String email;

  UserModel({
    required this.uid,
    required this.nama,
    required this.email,
  });

  // Validasi email pakai mixin
  bool get emailValid => isValidEmail(email);
  bool get namaValid => isNotEmpty(nama);

  factory UserModel.fromMap(Map<String, dynamic> map, String uid) {
    return UserModel(
      uid: uid,
      nama: map['nama'] ?? '',
      email: map['email'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'nama': nama,
      'email': email,
    };
  }
}