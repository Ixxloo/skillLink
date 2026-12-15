import 'package:flutterproject/models/users.dart';

class TaskModel {
  final String id;
  final String title;
  final String description;
  final String category;
  final double budget;
  final String currency;
  final DateTime deadline;
  final UserModel requester;
  final bool isMine;

  TaskModel({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.budget,
    required this.currency,
    required this.deadline,
    required this.requester,
    this.isMine=false,
  }){
    if(budget<=0)
      throw ArgumentError("Budget must be greater than 0");
    if(!deadline.isAfter(DateTime.now()))
      throw ArgumentError("Deadline must be in the future");
  }

  TaskModel modifyTask({
    String? title,
    String? description,
    String? category,
    double? budget,
    String? currency,
    DateTime? deadline,
    UserModel? requester,
    bool? isMine,
  }) {
    return TaskModel(
      id: this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      category: category ?? this.category,
      budget: budget ?? this.budget,
      currency: currency ?? this.currency,
      deadline: deadline ?? this.deadline,
      requester: requester ?? this.requester,
      isMine: isMine ?? this.isMine,
    );
  }
}
