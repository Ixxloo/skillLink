enum Role{requester, performer}

class UserModel {
  final String id;
  final String name;
  final String email;
  final String password;
  final Role role;
  final String bio;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.password,
    required this.role,
    this.bio='',
  }) {
    if (!email.contains("@")) throw ArgumentError("Invalid email");
  }

  UserModel modifyUser({
    String? name,
    String? email,
    String? password,
    Role? role,
    String? bio,
  }) {
    return UserModel(
      id: this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      password: password ?? this.password,
      role: role ?? this.role,
      bio: bio ?? this.bio,
    );
  }
}
