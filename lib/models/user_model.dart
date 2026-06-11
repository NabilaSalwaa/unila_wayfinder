class UserModel {
  final String uid;
  final String npm;
  final String name;
  final String faculty;
  final String email;
  final List<String> favoriteLocationIds;

  UserModel({
    required this.uid,
    required this.npm,
    required this.name,
    required this.faculty,
    required this.email,
    this.favoriteLocationIds = const [],
  });

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      uid: map['uid'] ?? '',
      npm: map['npm'] ?? '',
      name: map['name'] ?? '',
      faculty: map['faculty'] ?? '',
      email: map['email'] ?? '',
      favoriteLocationIds: List<String>.from(map['favoriteLocationIds'] ?? []),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'npm': npm,
      'name': name,
      'faculty': faculty,
      'email': email,
      'favoriteLocationIds': favoriteLocationIds,
    };
  }

  UserModel copyWith({
    String? name,
    String? faculty,
    List<String>? favoriteLocationIds,
  }) {
    return UserModel(
      uid: uid,
      npm: npm,
      name: name ?? this.name,
      faculty: faculty ?? this.faculty,
      email: email,
      favoriteLocationIds: favoriteLocationIds ?? this.favoriteLocationIds,
    );
  }
}
