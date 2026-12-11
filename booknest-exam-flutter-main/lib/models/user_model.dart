class User {
  final String name, email;
  User.fromJson(Map<String, dynamic> j)
      : name = j['name'] ?? '',
        email = j['email'] ?? '';

  String get initials => name.trim().split(RegExp(r'\s+'))
      .where((w) => w.isNotEmpty).take(2).map((w) => w[0].toUpperCase()).join();
}
