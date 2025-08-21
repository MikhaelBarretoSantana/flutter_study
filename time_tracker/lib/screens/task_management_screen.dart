import "package:flutter/material.dart";
import "package:provider/provider.dart";
import "package:time_tracker/widgets/add_project_dialog.dart";
import "package:time_tracker/widgets/add_task_dialog.dart";
import "../models/project.dart";
import "../models/task.dart";
import "../providers/time_entry_provider.dart";
import "../providers/project_task_provider.dart";

class TaskManagementScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Center(child: Text("Manage Tasks"))),

      body: Consumer<ProjectTaskProvider>(
        builder: (context, provider, child) {
          return ListView.builder(
            itemCount: provider.tasks.length,
            itemBuilder: (context, index) {
              final task = provider.tasks[index];
              return ListTile(
                title: Text(task.name),
                trailing: IconButton(
                  onPressed: () {
                    provider.deleteTask(task.id);
                  },
                  icon: Icon(Icons.delete, color: Colors.red),
                ),
              );
            },
          );
          // List for managing projects and tasks would be implemented here
        },
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showDialog(
            context: context,
            builder: (context) => AddTaskDialog(
              onAdd: (newTask) {
                Navigator.pop(context);
              },
            ),
          );
          // Add new project or task
        },
        child: Icon(Icons.add),
        tooltip: "Add Task",
      ),
    );
  }
}
