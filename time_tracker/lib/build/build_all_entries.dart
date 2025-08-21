import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:time_tracker/misc/get_project_name_by_id.dart';
import 'package:time_tracker/misc/get_task_name_by_id.dart';
import 'package:time_tracker/providers/time_entry_provider.dart';

class BuildAllEntries extends StatefulWidget {
  final BuildContext buildContext;

  const BuildAllEntries({Key? key, required this.buildContext})
    : super(key: key);

  @override
  State<StatefulWidget> createState() => _BuildAllEntries();
}

class _BuildAllEntries extends State<BuildAllEntries> {
  @override
  Widget build(BuildContext context) {
    return Consumer<TimeEntryProvider>(
      builder: (context, provider, child) {
        if (provider.entries.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.timelapse, color: Colors.grey[600], size: 64),
                const SizedBox(height: 16),
                Text(
                  "No time entries yet!",
                  style: TextStyle(color: Colors.grey[600], fontSize: 18),
                ),
                const SizedBox(height: 8),
                Text(
                  "Tap the + button to add your first entry.",
                  style: TextStyle(color: Colors.grey[400], fontSize: 12),
                ),
              ],
            ),
          );
        }
        return ListView.builder(
          itemCount: provider.entries.length,
          itemBuilder: (context, index) {
            final timeEntry = provider.entries[index];
            String formattedDate = DateFormat(
              'MMM dd, yyyy',
            ).format(timeEntry.date);
            return Dismissible(
              key: Key(timeEntry.id),
              direction: DismissDirection.endToStart,
              onDismissed: (direction) {
                provider.deleteTimeEntry(timeEntry.id);
              },
              background: Container(
                color: Colors.red,
                padding: EdgeInsets.symmetric(horizontal: 20),
                alignment: Alignment.centerRight,
                child: Icon(Icons.delete, color: Colors.white),
              ),
              child: Card(
                color: Colors.white,
                margin: EdgeInsets.symmetric(horizontal: 10, vertical: 12),
                child: ListTile(
                  title: Text(
                    "${ProjectNameHelper.getProjectName(provider, timeEntry.projectId)} - ${ProjectNameHelper.getTaskName(provider, timeEntry.taskId)}",
                    style: TextStyle(color: Colors.greenAccent[700]),
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Total Time: ${timeEntry.totalTime}",
                        style: TextStyle(color: Colors.grey[700]),
                      ),
                      Text(
                        "Date: $formattedDate",
                        style: TextStyle(color: Colors.grey[600]),
                      ),
                      Text(
                        "Note: ${timeEntry.notes}",
                        style: TextStyle(color: Colors.grey[700]),
                      ),
                    ],
                  ),
                  isThreeLine: true,
                ),
              ),
            );
          },
        );
      },
    );
  }
}
