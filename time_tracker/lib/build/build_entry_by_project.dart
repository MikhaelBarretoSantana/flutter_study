import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:collection/collection.dart'; // Para usar groupBy
import 'package:time_tracker/misc/get_project_name_by_id.dart';
import 'package:time_tracker/misc/get_task_name_by_id.dart';
import 'package:time_tracker/models/time_entry.dart';
import 'package:time_tracker/providers/time_entry_provider.dart';

class BuildEntryByProject extends StatefulWidget {
  final BuildContext buildContext;

  const BuildEntryByProject({Key? key, required this.buildContext})
      : super(key: key);

  @override
  State<StatefulWidget> createState() => _BuildAllEntries();
}

class _BuildAllEntries extends State<BuildEntryByProject> {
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

        // Agrupando por Projetos
        var grouped = groupBy(provider.entries, (TimeEntry e) => e.projectId);

        return ListView(
          children: grouped.entries.map((entry) {
            String projectId = entry.key;
            List<TimeEntry> projectEntries = entry.value;
            
            // Calculando tempo total do projeto
            double totalProjectTime = projectEntries.fold(
              0.0,
              (sum, timeEntry) => sum + timeEntry.totalTime,
            );

            return Card(
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: ExpansionTile(
                leading: Icon(Icons.folder, color: Colors.green[700]),
                title: GetProjectNameById(projectId: projectId),
                subtitle: Text(
                  'Total: $totalProjectTime hours',
                  style: const TextStyle(fontWeight: FontWeight.w500),
                ),
                children: projectEntries.map((timeEntry) {
                  return ListTile(
                    leading: const Icon(Icons.access_time, size: 20),
                    title: GetTaskNameById(taskId: timeEntry.taskId),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Date: ${timeEntry.date.toString().split(' ')[0]}',
                        ),
                        if (timeEntry.notes.isNotEmpty)
                          Text(
                            'Notes: ${timeEntry.notes}',
                            style: TextStyle(
                              color: Colors.grey[600],
                              fontSize: 12,
                            ),
                          ),
                      ],
                    ),
                    trailing: Text(
                      '${timeEntry.totalTime}h',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    onTap: () {
                      // Aqui você pode adicionar navegação para editar a entrada
                      _showTimeEntryDetails(context, timeEntry);
                    },
                  );
                }).toList(),
              ),
            );
          }).toList(),
        );
      },
    );
  }

  void _showTimeEntryDetails(BuildContext context, TimeEntry timeEntry) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Time Entry Details'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('ID: ${timeEntry.id}'),
            const SizedBox(height: 8),
            Row(
              children: [
                const Text('Project: '),
                GetProjectNameById(projectId: timeEntry.projectId),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                const Text('Task: '),
                GetTaskNameById(taskId: timeEntry.taskId),
              ],
            ),
            const SizedBox(height: 8),
            Text('Time: ${timeEntry.totalTime} hours'),
            const SizedBox(height: 8),
            Text('Date: ${timeEntry.date.toString().split(' ')[0]}'),
            const SizedBox(height: 8),
            if (timeEntry.notes.isNotEmpty)
              Text('Notes: ${timeEntry.notes}'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Close'),
          ),
          TextButton(
            onPressed: () {
              // Implementar edição
              Navigator.of(context).pop();
              // Navegar para tela de edição
            },
            child: const Text('Edit'),
          ),
        ],
      ),
    );
  }
}