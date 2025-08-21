import 'package:provider/provider.dart';

import 'package:flutter/material.dart';
import '../models/project.dart';
import '../providers/project_task_provider.dart';

class AddProjectDialog extends StatefulWidget {
  final Function(Project) onAdd;

  AddProjectDialog({required this.onAdd});

  @override
  _AddProjectDialogState createState() => _AddProjectDialogState();
}

class _AddProjectDialogState extends State<AddProjectDialog> {
  final TextEditingController _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text('Add New Project'),
      content: TextField(
        controller: _controller,
        decoration: InputDecoration(labelText: 'Project Name'),
      ),
      actions: [
        TextButton(
          child: Text('Cancel'),
          onPressed: () => Navigator.of(context).pop(),
        ),
        TextButton(
          child: Text('Add'),
          onPressed: () {
            if (_controller.text.trim().isNotEmpty) {
              var newProject = Project(
                id: DateTime.now().toString(),
                name: _controller.text.trim(),
              );
              
              Provider.of<ProjectTaskProvider>(
                context,
                listen: false,
              ).addProject(newProject);
              
              widget.onAdd(newProject);
              
              _controller.clear();
              Navigator.of(context).pop();
            } else {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Please enter a project name!'),
                  backgroundColor: Colors.red,
                  duration: Duration(seconds: 2),
                ),
              );
            }
          },
        ),
      ],
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}