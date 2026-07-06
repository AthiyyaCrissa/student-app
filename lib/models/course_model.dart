import 'mixin_model.dart';

// CourseModel menggunakan mixin Timestampable
class CourseModel with Timestampable {
  final String id;
  final String judul;
  final String deskripsi;
  final String kategori;

  CourseModel({
    required this.id,
    required this.judul,
    required this.deskripsi,
    required this.kategori,
  });

  factory CourseModel.fromMap(Map<String, dynamic> map, String id) {
    return CourseModel(
      id: id,
      judul: map['judul'] ?? '',
      deskripsi: map['deskripsi'] ?? '',
      kategori: map['kategori'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'judul': judul,
      'deskripsi': deskripsi,
      'kategori': kategori,
    };
  }
}