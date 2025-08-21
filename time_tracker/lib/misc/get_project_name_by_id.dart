import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:time_tracker/models/project.dart';
import 'package:time_tracker/providers/time_entry_provider.dart';

class GetProjectNameById extends StatelessWidget {
  final String projectId;
  final TextStyle? style;
  final Color? color;

  const GetProjectNameById({
    super.key, 
    required this.projectId,
    this.style,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer<TimeEntryProvider>(
      builder: (context, timeEntryProvider, child) {
        final project = timeEntryProvider.getProjectById(projectId);
        
        if (project == null) {
          return Text(
            'Project not found',
            style: style?.copyWith(
              color: color ?? Colors.red,
              fontStyle: FontStyle.italic,
            ) ?? TextStyle(
              color: color ?? Colors.red,
              fontStyle: FontStyle.italic,
            ),
          );
        }
        
        return Text(
          project.name,
          style: style?.copyWith(color: color) ?? TextStyle(color: color),
        );
      },
    );
  }
}

class ProjectNameHelper {
  static String getProjectName(TimeEntryProvider provider, String projectId) {
    final project = provider.getProjectById(projectId);
    return project?.name ?? 'Project not found';
  }
  
  static String getTaskName(TimeEntryProvider provider, String taskId) {
    final task = provider.getTaskById(taskId);
    return task?.name ?? 'Task not found';
  }
}