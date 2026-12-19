import 'package:flutter/material.dart';
import 'package:flutterproject/models/tasks.dart';
import 'package:flutterproject/theme/app_colors.dart';

class TaskCard extends StatelessWidget {
  final TaskModel task;

  const TaskCard({
    super.key,
    required this.task,
  });

  @override
  Widget build(BuildContext context) {
    bool isExpired =
    !task.deadline.isAfter(DateTime.now());

    return Directionality(
      textDirection: TextDirection.ltr,

      child: Card(
        color: AppColors.card,
        elevation: 0,
        margin: EdgeInsets.only(bottom: 12),

        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),

        child: Padding(
          padding: EdgeInsets.all(16),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              // Task icon, title, category and budget
              Row(
                children: [
                  Container(
                    padding: EdgeInsets.all(12),

                    decoration: BoxDecoration(
                      color: AppColors.secondary,
                      borderRadius: BorderRadius.circular(12),
                    ),

                    child: Icon(
                      Icons.assignment_outlined,
                      color: AppColors.primary,
                    ),
                  ),

                  SizedBox(width: 12),

                  Expanded(
                    child: Column(
                      crossAxisAlignment:
                      CrossAxisAlignment.start,

                      children: [
                        Text(
                          task.title,
                          textAlign: TextAlign.left,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: AppColors.text,
                          ),
                        ),

                        SizedBox(height: 4),

                        Text(
                          task.category,
                          style: TextStyle(
                            color: AppColors.primary,
                          ),
                        ),
                      ],
                    ),
                  ),

                  Container(
                    padding: EdgeInsets.all(8),

                    decoration: BoxDecoration(
                      color: AppColors.accent.withValues(
                        alpha: 0.15,
                      ),
                      borderRadius: BorderRadius.circular(10),
                    ),

                    child: Text(
                      '${task.budget} ${task.currency}',
                      style: TextStyle(
                        color: AppColors.text,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(height: 14),

              // Task description
              Text(
                task.description,
                textAlign: TextAlign.left,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,

                style: TextStyle(
                  color: AppColors.text,
                ),
              ),

              SizedBox(height: 12),

              // Deadline
              Row(
                children: [
                  Icon(
                    Icons.calendar_today_outlined,
                    color: AppColors.primary,
                    size: 16,
                  ),

                  SizedBox(width: 6),

                  Expanded(
                    child: Text(
                      'Deadline: ${task.deadline.day}/'
                          '${task.deadline.month}/'
                          '${task.deadline.year}',

                      style: TextStyle(
                        color: AppColors.text,
                        fontSize: 12,
                      ),
                    ),
                  ),

                  if (isExpired)
                    Text(
                      'Expired',
                      style: TextStyle(
                        color: Colors.orange,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                ],
              ),

              Divider(height: 24),

              // Requester and details
              Row(
                children: [
                  Icon(
                    Icons.account_circle_outlined,
                    color: AppColors.primary,
                  ),

                  SizedBox(width: 6),

                  Expanded(
                    child: Text(
                      task.requester.name,
                      style: TextStyle(
                        color: AppColors.text,
                      ),
                    ),
                  ),
                  Text("Contact"),
                  IconButton(onPressed: (){}, icon: Icon(Icons.mail))
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}