import "package:flutter/material.dart";
import "package:provider/provider.dart";
import "package:time_tracker/widgets/add_project_dialog.dart";
import "../models/project.dart";
import "../models/task.dart";
import "../providers/time_entry_provider.dart";
import "../providers/project_task_provider.dart";

class ProjectManagementScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Center(child: Text("Manage Projects"))),
      body: Consumer<ProjectTaskProvider>(
        builder: (context, provider, child) {
          return ListView.builder(
            itemCount: provider.projects.length,
            itemBuilder: (context, index) {
              final project = provider.projects[index];
              return ListTile(
                title: Text(project.name),
                trailing: IconButton(
                  onPressed: () {
                    provider.deleteProject(project.id);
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
            builder: (context) => AddProjectDialog(
              onAdd: (newProject) {
                Navigator.pop(context);
              },
            ),
          );
        },
        child: Icon(Icons.add),
        tooltip: "Add Project",
      ),
    );
  }
}
