import 'package:flutterproject/models/users.dart';
 const Object undefined = Object();

class SkillModel {
  final String id;
  final String title;
  final String description;
  final String category;
  final String? imageURL;
  final UserModel performer;
  final bool isMine;

  SkillModel({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    this.imageURL,
    required this.performer,
    this.isMine=false,
  });

  SkillModel modifySkill({
    String? title,
    String? description,
    String? category,
    Object? imageURL=undefined,
    UserModel? performer,
    bool? isMine,
  }) {
    return SkillModel(
      id: this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      category: category ?? this.category,
      imageURL: identical(imageURL, undefined)? this.imageURL : imageURL as String?,
      performer: performer ?? this.performer,
      isMine: isMine ?? this.isMine,
    );
  }
}
