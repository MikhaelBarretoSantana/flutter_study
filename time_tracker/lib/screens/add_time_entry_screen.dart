import 'package:flutter/material.dart';
import "package:provider/provider.dart";
import "package:time_tracker/build/build_date_field.dart";
import "package:time_tracker/build/build_project_dropdown.dart";
import "package:time_tracker/build/build_task_dropdown.dart";
import "package:time_tracker/providers/project_task_provider.dart";
import '../models/time_entry.dart';
import "../providers/time_entry_provider.dart";
import "../build/build_text_field.dart";

class AddTimeEntryScreen extends StatefulWidget {
  final TimeEntry? initialTimeEntry;

  const AddTimeEntryScreen({Key? key, this.initialTimeEntry}) : super(key: key);

  @override
  _AddTimeEntryScreenState createState() => _AddTimeEntryScreenState();
}

class _AddTimeEntryScreenState extends State<AddTimeEntryScreen> {
  String? _selectedProject;
  String? _selectedTask;
  late TextEditingController _totalTimeController;
  DateTime _selectedDate = DateTime.now();
  late TextEditingController _notesController;

  @override
  void initState() {
    super.initState();
    _selectedProject = widget.initialTimeEntry?.projectId;
    _selectedTask = widget.initialTimeEntry?.taskId;
    _totalTimeController = TextEditingController(
      text: widget.initialTimeEntry?.totalTime.toString() ?? "",
    );
    _selectedDate = widget.initialTimeEntry?.date ?? DateTime.now();
    _notesController = TextEditingController(
      text: widget.initialTimeEntry?.notes ?? "",
    );
  }

  void _onProjectSelected(String? projectId) {
    setState(() {
      _selectedProject = projectId;
      _selectedTask = null;
    });
  }

  void _onTaskSelected(String? taskId) {
    setState(() {
      _selectedTask = taskId;
    });
  }

  void _saveTimeEntry() {
    if (_totalTimeController.text.isEmpty ||
        _selectedProject == null ||
        _selectedTask == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Please fill in all required fields!')),
      );
      return;
    }

    if (double.tryParse(_totalTimeController.text) == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Please enter a valid time value!')),
      );
      return;
    }

    final timeEntry = TimeEntry(
      id: widget.initialTimeEntry?.id ?? DateTime.now().toString(),
      projectId: _selectedProject!,
      taskId: _selectedTask!,
      totalTime: double.parse(_totalTimeController.text),
      date: _selectedDate,
      notes: _notesController.text,
    );

    // Calling the provider to add or update the expense
    Provider.of<TimeEntryProvider>(
      context,
      listen: false,
    ).addOrUpdateTimeEntry(timeEntry);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final timeEntryProvider = Provider.of<TimeEntryProvider>(context);
    final projectTaskProvider = Provider.of<ProjectTaskProvider>(
      context,
    ); // Obtenha o provider de projetos

    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.initialTimeEntry == null
              ? "Add Time Entry"
              : "Edit Time Entry",
        ),
        backgroundColor: Colors.greenAccent[500],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(bottom: 8.0),
              child: BuildProjectDropdown(
                provider: projectTaskProvider,
                initialProjectId: _selectedProject,
                onProjectSelected: _onProjectSelected,
              ),
            ),

            Padding(
              padding: const EdgeInsets.only(bottom: 8.0),
              child: BuildTaskDropdown(
                provider: projectTaskProvider,
                initialTaskId: _selectedTask,
                onTaskSelected: _onTaskSelected,
              ),
            ),

            BuildDateField(
              initialDate: _selectedDate,
              onDateSelected: (newDate) {
                setState(() {
                  _selectedDate = newDate;
                });
              },
            ),

            BuildTextField(
              controller: _totalTimeController,
              label: "Total Time",
              type: TextInputType.numberWithOptions(decimal: true),
            ),

            BuildTextField(
              controller: _notesController,
              label: "Notes",
              type: TextInputType.text,
            ),
          ],
        ),
      ),

      bottomNavigationBar: Padding(
        padding: EdgeInsets.all(8.0),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.lightGreen,
            foregroundColor: Colors.white,
            minimumSize: Size(double.infinity, 50),
          ),
          onPressed: _saveTimeEntry,
          child: Text("Save Time Entry"),
        ),
      ),
    );
  }
}
