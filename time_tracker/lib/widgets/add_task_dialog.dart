import 'package:provider/provider.dart';

import 'package:flutter/material.dart';
import 'package:time_tracker/models/task.dart';
import '../providers/project_task_provider.dart';

class AddTaskDialog extends StatefulWidget {
  final Function(Task) onAdd;

  AddTaskDialog({required this.onAdd});

  @override
  _AddTaskDialogState createState() => _AddTaskDialogState();
}

class _AddTaskDialogState extends State<AddTaskDialog> {
  final TextEditingController _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text('Add New Task'),
      content: TextField(
        controller: _controller,
        decoration: InputDecoration(labelText: 'Task Name'),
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
              var newTask = Task(
                id: DateTime.now().toString(),
                name: _controller.text.trim(),
              );
              
              Provider.of<ProjectTaskProvider>(
                context,
                listen: false,
              ).addTask(newTask);
              
              // Depois chamar o callback
              widget.onAdd(newTask);
              
              _controller.clear();
              Navigator.of(context).pop();
            } else {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Please enter a task name!'),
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