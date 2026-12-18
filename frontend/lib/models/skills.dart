import 'package:flutterproject/models/users.dart';

class SkillModel {
  final String id;
  final String title;
  final String description;
  final String category;
  final UserModel performer;
  final bool isMine;

  SkillModel({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.performer,
    this.isMine=false,
  });

  SkillModel modifySkill({
    String? title,
    String? description,
    String? category,
    UserModel? performer,
    bool? isMine,
  }) {
    return SkillModel(
      id: this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      category: category ?? this.category,
      performer: performer ?? this.performer,
      isMine: isMine ?? this.isMine,
    );
  }
}
