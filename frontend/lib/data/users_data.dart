import 'package:flutterproject/models/users.dart';

List<UserModel> users = [
  UserModel(
    id: "u1",
    name: "Mustafa",
    email: "mustafa@gmail.com",
    role: Role.requester,
    bio: "Journalist, writer, content creator",
    password: "12345678",
    imageURL: "images/mustafa.png",
  ),
  UserModel(
    id: "u2",
    name: "Mona",
    email: "mona@gmail.com",
    role: Role.performer,
    bio: "Arabic-English translator with 7 years experience.",
    password: "12345678",
  ),
  UserModel(
    id: "u3",
    name: "Mohmmad",
    email: "mohmmad@gmail.com",
    role: Role.requester,
    bio: "lawyer has 5 year experince",
    password: "12345678",
    imageURL: "images/moh.jpg",

  ),
];

void registerUser({
  required String id,
  required String name,
  required String email,
  required String password,
  required Role role,
  String bio = '',
  String? imageURL,
}) {
  if (password.length < 8)
    throw ArgumentError("Password must be at least 8 characters long");
  if (users.any((user) => user.id == id))
    throw ArgumentError("ID already exists");
  final newUser = UserModel(
    id: id,
    name: name,
    email: email,
    password: password,
    role: role,
    bio: bio,
    imageURL: imageURL,
  );
  users.add(newUser);
}
