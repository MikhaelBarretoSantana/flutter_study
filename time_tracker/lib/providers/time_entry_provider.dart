import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:localstorage/localstorage.dart';
import 'package:time_tracker/models/time_entry.dart';
import 'package:time_tracker/models/project.dart';
import 'package:time_tracker/models/task.dart';
import 'package:time_tracker/providers/project_task_provider.dart';

class TimeEntryProvider with ChangeNotifier {
  final LocalStorage storage;
  final ProjectTaskProvider projectTaskProvider;

  List<TimeEntry> _entries = [];

  List<TimeEntry> get entries => _entries;

  List<Project> get projects => projectTaskProvider.projects;

  List<Task> get tasks => projectTaskProvider.tasks;

  TimeEntryProvider(this.storage, this.projectTaskProvider) {
    _loadTimeEntryFromStorage();
  }

  void _loadTimeEntryFromStorage() async {
    var storedTimeEntries = storage.getItem("timeEntries");
    if (storedTimeEntries != null) {
      _entries = List<TimeEntry>.from(
        (storedTimeEntries as List).map((item) => TimeEntry.fromJson(item)),
      );
      notifyListeners();
    }
  }

  void addOrUpdateTimeEntry(TimeEntry timeEntry) {
    int index = _entries.indexWhere((e) => e.id == timeEntry.id);
    if (index != -1) {
      _entries[index] = timeEntry;
    } else {
      _entries.add(timeEntry);
    }

    _saveTimeEntryToStorage();
    notifyListeners();
  }

  void addTimeEntry(TimeEntry entry) {
    _entries.add(entry);
    _saveTimeEntryToStorage();
    notifyListeners();
  }

  void deleteTimeEntry(String id) {
    _entries.removeWhere((entry) => entry.id == id);
    _saveTimeEntryToStorage();
    notifyListeners();
  }

  Project? getProjectById(String projectId) {
    try {
      return projects.firstWhere((project) => project.id == projectId);
    } catch (e) {
      return null;
    }
  }

  Task? getTaskById(String taskId) {
    try {
      return tasks.firstWhere((task) => task.id == taskId);
    } catch (e) {
      return null;
    }
  }

  List<TimeEntry> getEntriesByProject(String projectId) {
    return _entries.where((entry) => entry.projectId == projectId).toList();
  }

  List<TimeEntry> getEntriesByTask(String taskId) {
    return _entries.where((entry) => entry.taskId == taskId).toList();
  }

  double getTotalTimeByProject(String projectId) {
    return getEntriesByProject(projectId)
        .fold(0.0, (total, entry) => total + entry.totalTime);
  }

  double getTotalTimeByTask(String taskId) {
    return getEntriesByTask(taskId)
        .fold(0.0, (total, entry) => total + entry.totalTime);
  }

  void _saveTimeEntryToStorage() {
    storage.setItem(
      "timeEntries",
      jsonEncode(_entries.map((e) => e.toJson()).toList()),
    );
  }
}