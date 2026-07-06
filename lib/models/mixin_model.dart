// Mixin - bisa dipakai oleh class manapun tanpa inheritance
mixin Timestampable {
  String get createdAt => DateTime.now().toString();
}

mixin Validatable {
  bool isNotEmpty(String value) => value.trim().isNotEmpty;
  bool isValidEmail(String value) => value.contains('@');
  bool isMinLength(String value, int min) => value.length >= min;
}