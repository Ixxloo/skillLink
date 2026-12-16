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
        color: Colors.white,
        elevation: 0,
        margin: const EdgeInsets.only(bottom: 12),

        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),

        child: Padding(
          padding: const EdgeInsets.all(16),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              // Task icon, title, category and budget
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),

                    decoration: BoxDecoration(
                      color: AppColors.secondary,
                      borderRadius: BorderRadius.circular(12),
                    ),

                    child: const Icon(
                      Icons.assignment_outlined,
                      color: AppColors.primary,
                    ),
                  ),

                  const SizedBox(width: 12),

                  Expanded(
                    child: Column(
                      crossAxisAlignment:
                      CrossAxisAlignment.start,

                      children: [
                        Text(
                          task.title,
                          textAlign: TextAlign.left,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: AppColors.text,
                          ),
                        ),

                        const SizedBox(height: 4),

                        Text(
                          task.category,
                          style: const TextStyle(
                            color: AppColors.primary,
                          ),
                        ),
                      ],
                    ),
                  ),

                  Container(
                    padding: const EdgeInsets.all(8),

                    decoration: BoxDecoration(
                      color: AppColors.accent.withValues(
                        alpha: 0.15,
                      ),
                      borderRadius: BorderRadius.circular(10),
                    ),

                    child: Text(
                      '${task.budget} ${task.currency}',
                      style: const TextStyle(
                        color: AppColors.text,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 14),

              // Task description
              Text(
                task.description,
                textAlign: TextAlign.left,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,

                style: const TextStyle(
                  color: AppColors.text,
                ),
              ),

              const SizedBox(height: 12),

              // Deadline
              Row(
                children: [
                  const Icon(
                    Icons.calendar_today_outlined,
                    color: AppColors.primary,
                    size: 16,
                  ),

                  const SizedBox(width: 6),

                  Expanded(
                    child: Text(
                      'Deadline: ${task.deadline.day}/'
                          '${task.deadline.month}/'
                          '${task.deadline.year}',

                      style: const TextStyle(
                        color: AppColors.text,
                        fontSize: 12,
                      ),
                    ),
                  ),

                  if (isExpired)
                    const Text(
                      'Expired',
                      style: TextStyle(
                        color: Colors.orange,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                ],
              ),

              const Divider(height: 24),

              // Requester and details
              Row(
                children: [
                  const Icon(
                    Icons.account_circle_outlined,
                    color: AppColors.primary,
                  ),

                  const SizedBox(width: 6),

                  Expanded(
                    child: Text(
                      task.requester.name,
                      style: const TextStyle(
                        color: AppColors.text,
                      ),
                    ),
                  ),

                  const Text(
                    'View details',
                    style: TextStyle(
                      color: AppColors.primary,
                    ),
                  ),

                  const Icon(
                    Icons.chevron_right,
                    color: AppColors.primary,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}