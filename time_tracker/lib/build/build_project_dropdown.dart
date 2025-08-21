import 'package:flutter/material.dart';
import 'package:time_tracker/providers/project_task_provider.dart';
import 'package:time_tracker/models/project.dart';

class BuildProjectDropdown extends StatefulWidget {
  final ProjectTaskProvider provider;
  final String? initialProjectId;
  final ValueChanged<String?> onProjectSelected;

  const BuildProjectDropdown({
    Key? key,
    required this.provider,
    this.initialProjectId,
    required this.onProjectSelected,
  }) : super(key: key);

  @override
  State<BuildProjectDropdown> createState() => _BuildProjectDropdownState();
}

class _BuildProjectDropdownState extends State<BuildProjectDropdown> {
  String? _selectedProjectId;
  late TextEditingController _newProjectController;

  @override
  void initState() {
    super.initState();
    _selectedProjectId = widget.initialProjectId;
    _newProjectController = TextEditingController();
  }

  @override
  void dispose() {
    _newProjectController.dispose();
    super.dispose();
  }

  void _showAddProjectDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add New Project'),
        content: TextField(
          controller: _newProjectController,
          decoration: const InputDecoration(
            labelText: 'Project Name',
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
              if (_newProjectController.text.isNotEmpty) {
                final newProject = Project(
                  id: DateTime.now().toString(),
                  name: _newProjectController.text,
                );

                widget.provider.addProject(newProject);

                setState(() {
                  _selectedProjectId = newProject.id;
                });

                widget.onProjectSelected(newProject.id);
                _newProjectController.clear();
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
    final projects = widget.provider.projects;

    return DropdownButtonFormField<String>(
      value: _selectedProjectId,
      onChanged: (String? newValue) {
        if (newValue == 'new_project') {
          _showAddProjectDialog(context);
        } else {
          setState(() {
            _selectedProjectId = newValue;
          });
          widget.onProjectSelected(newValue);
        }
      },
      items: [
        ...projects.map<DropdownMenuItem<String>>((project) {
          return DropdownMenuItem<String>(
            value: project.id,
            child: Text(project.name),
          );
        }).toList(),
        const DropdownMenuItem<String>(
          value: 'new_project',
          child: Text(
            'Add New Project...',
            style: TextStyle(color: Colors.blue),
          ),
        ),
      ],
      decoration: const InputDecoration(
        labelText: 'Project',
        border: OutlineInputBorder(),
      ),
    );
  }
}
