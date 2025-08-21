import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';
import 'package:time_tracker/models/task.dart';
import 'package:time_tracker/providers/time_entry_provider.dart';

class GetTaskNameById extends StatelessWidget {
  final String taskId;

  const GetTaskNameById({super.key, required this.taskId});

  @override
  Widget build(BuildContext context) {
   return Consumer<TimeEntryProvider>(
      builder: (context, expenseProvider, child) {
        final task = expenseProvider.tasks.firstWhere(
          (task) => task.id == taskId,
          orElse: () => Task(id: '', name: 'Task not found'),
        );
        return Text(task.name);
      },
    );
  }
}