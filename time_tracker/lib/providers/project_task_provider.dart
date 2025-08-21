import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:localstorage/localstorage.dart';
import 'package:time_tracker/models/project.dart';
import 'package:time_tracker/models/task.dart';

// Tem que conseguir Adicionar Projetos e Tasks
class ProjectTaskProvider with ChangeNotifier {
  final LocalStorage storage;

  List<Project> _projects = [];
  List<Task> _tasks = [];

  List<Project> get projects => _projects;
  List<Task> get tasks => _tasks;

  ProjectTaskProvider(this.storage) {
    _loadProjectFromStorage();
    _loadTasksFromStorage();
  }

  // ******************* PROJECTS *******************
  void _loadProjectFromStorage() async {
    var storedProjects = storage.getItem("projects");
    if (storedProjects != null) {
      _projects = List<Project>.from(
        (storedProjects as List).map((item) => Project.fromJson(item)),
      );
      notifyListeners();
    }
  }

  void addOrUpdateProject(Project project) {
    int index = _projects.indexWhere((e) => e.id == project.id);
    if (index != -1) {
      _projects[index] = project;
    } else {
      _projects.add(project);
    }

    _saveProjectsToStorage();
    notifyListeners();
  }

  void addProject(Project entry) {
    _projects.add(entry);
    _saveProjectsToStorage();
    notifyListeners();
  }

  void deleteProject(String id) {
    _projects.removeWhere((entry) => entry.id == id);
    _saveProjectsToStorage();
    notifyListeners();
  }

  void _saveProjectsToStorage() {
    storage.setItem(
      "projects",
      jsonEncode(_projects.map((e) => e.toJson()).toList()),
    );
  }

  //  ******************* TASKS *******************
  void _loadTasksFromStorage() async {
    var storedTasks = storage.getItem("tasks");
    if (storedTasks != null) {
      _tasks = List<Task>.from(
        (storedTasks as List).map((item) => Task.fromJson(item)),
      );
      notifyListeners();
    }
  }

  void addOrUpdateTask(Task task) {
    int index = _tasks.indexWhere((e) => e.id == task.id);
    if (index != -1) {
      _tasks[index] = task;
    } else {
      _tasks.add(task);
    }

    _saveTaskToStorage();
    notifyListeners();
  }

  void addTask(Task entry) {
    _tasks.add(entry);
    _saveTaskToStorage();
    notifyListeners();
  }

  void deleteTask(String id) {
    _tasks.removeWhere((entry) => entry.id == id);
    _saveTaskToStorage();
    notifyListeners();
  }

  void _saveTaskToStorage() {
    storage.setItem(
      "tasks",
      jsonEncode(_tasks.map((e) => e.toJson()).toList()),
    );
  }
}
