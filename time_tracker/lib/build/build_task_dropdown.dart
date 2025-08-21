import 'package:flutter/material.dart';
import 'package:time_tracker/models/task.dart';
import 'package:time_tracker/providers/project_task_provider.dart';
import 'package:time_tracker/models/project.dart';

class BuildTaskDropdown extends StatefulWidget {
  final ProjectTaskProvider provider;
  final String? initialTaskId;
  final ValueChanged<String?> onTaskSelected;

  const BuildTaskDropdown({
    Key? key,
    required this.provider,
    this.initialTaskId,
    required this.onTaskSelected,
  }) : super(key: key);

  @override
  State<BuildTaskDropdown> createState() => _BuildTaskDropdownState();
}

class _BuildTaskDropdownState extends State<BuildTaskDropdown> {
  String? _selectedTaskId;
  late TextEditingController _newTaskController;

  @override
  void initState() {
    super.initState();
    _selectedTaskId = widget.initialTaskId;
    _newTaskController = TextEditingController();
  }

  @override
  void dispose() {
    _newTaskController.dispose();
    super.dispose();
  }

  void _showAddTaskDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add New Task'),
        content: TextField(
          controller: _newTaskController,
          decoration: const InputDecoration(
            labelText: 'Task Name',
            border: OutlineInputBorder(),
          ),
          autofocus: true,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              if (_newTaskController.text.isNotEmpty) {
                final newTask = Task(
                  id: DateTime.now().toString(),
                  name: _newTaskController.text,
                );

                widget.provider.addTask(newTask);

                setState(() {
                  _selectedTaskId = newTask.id;
                });

                widget.onTaskSelected(newTask.id);
                _newTaskController.clear();
                Navigator.pop(context);
              }
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final tasks = widget.provider.tasks;

    return DropdownButtonFormField<String>(
      value: _selectedTaskId,
      onChanged: (String? newValue) {
        if (newValue == 'new_task') {
          _showAddTaskDialog(context);
        } else {
          setState(() {
            _selectedTaskId = newValue;
          });
          widget.onTaskSelected(newValue);
        }
      },
      items: [
        ...tasks.map<DropdownMenuItem<String>>((task) {
          return DropdownMenuItem<String>(
            value: task.id,
            child: Text(task.name),
          );
        }).toList(),
        const DropdownMenuItem<String>(
          value: 'new_task',
          child: Text(
            'Add New Task...',
            style: TextStyle(color: Colors.blue),
          ),
        ),
      ],
      decoration: const InputDecoration(
        labelText: 'Task',
        border: OutlineInputBorder(),
      ),
    );
  }
}
