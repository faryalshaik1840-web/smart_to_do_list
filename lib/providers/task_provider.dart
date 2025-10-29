import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../models/task.dart';
import '../services/notification_service.dart';

class TaskProvider with ChangeNotifier {
  List<Task> _tasks = [];

  List<Task> get tasks => _tasks;

  TaskProvider() {
    loadTasks();
  }

  void addTask(Task task) {
    _tasks.add(task);
    saveTasks();
    if (task.reminderTime != null) {
      NotificationService.scheduleNotification(task); // ✅ fixed
    }
    notifyListeners();
  }

  void updateTask(String id, Task updatedTask) {
    int index = _tasks.indexWhere((t) => t.id == id);
    if (index != -1) {
      _tasks[index] = updatedTask;
      saveTasks();
      NotificationService.cancelNotification(id); // ✅ fixed
      if (updatedTask.reminderTime != null) {
        NotificationService.scheduleNotification(updatedTask); // ✅ fixed
      }
      notifyListeners();
    }
  }

  void deleteTask(String id) {
    _tasks.removeWhere((t) => t.id == id);
    saveTasks();
    NotificationService.cancelNotification(id); // ✅ fixed
    notifyListeners();
  }

  void toggleComplete(String id) {
    Task task = _tasks.firstWhere((t) => t.id == id);
    task.isCompleted = !task.isCompleted;
    updateTask(id, task);
  }

  Future<void> loadTasks() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? tasksJson = prefs.getString('tasks');
    if (tasksJson != null) {
      List<dynamic> decoded = json.decode(tasksJson);
      _tasks = decoded.map((e) => Task.fromJson(e)).toList();
    } else {
      // Preloaded sample tasks (12 total)
      _tasks = [
        Task(
          id: '1',
          title: 'Finish Flutter Project',
          description: 'Complete the to-do app with reminders and UI polish.',
          reminderTime: DateTime.now().add(Duration(hours: 2)),
          category: TaskCategory.work,
        ),
        Task(
          id: '2',
          title: 'Buy Groceries',
          description: 'Milk, bread, eggs, and fresh vegetables.',
          reminderTime: DateTime.now().add(Duration(days: 1)),
          category: TaskCategory.personal,
        ),
        Task(
          id: '3',
          title: 'Call Mom',
          description: 'Weekly check-in call to discuss family updates.',
          category: TaskCategory.personal,
        ),
        Task(
          id: '4',
          title: 'Review Code',
          description: 'Check pull requests and provide feedback.',
          reminderTime: DateTime.now().add(Duration(hours: 4)),
          category: TaskCategory.work,
        ),
        Task(
          id: '5',
          title: 'Exercise',
          description: '30-minute workout at the gym.',
          reminderTime: DateTime.now().add(Duration(hours: 1)),
          category: TaskCategory.other,
        ),
        Task(
          id: '6',
          title: 'Plan Vacation',
          description: 'Research destinations and book flights.',
          reminderTime: DateTime.now().add(Duration(days: 3)),
          category: TaskCategory.personal,
        ),
        Task(
          id: '7',
          title: 'Update Resume',
          description: 'Add recent projects and skills.',
          category: TaskCategory.work,
        ),
        Task(
          id: '8',
          title: 'Read Book',
          description: 'Finish reading "Atomic Habits" by James Clear.',
          reminderTime: DateTime.now().add(Duration(days: 2)),
          category: TaskCategory.other,
        ),
        Task(
          id: '9',
          title: 'Dentist Appointment',
          description: 'Annual check-up at 3 PM.',
          reminderTime: DateTime.now().add(Duration(days: 5)),
          category: TaskCategory.personal,
        ),
        Task(
          id: '10',
          title: 'Team Meeting',
          description: 'Discuss project milestones with the team.',
          reminderTime: DateTime.now().add(Duration(hours: 6)),
          category: TaskCategory.work,
        ),
        Task(
          id: '11',
          title: 'Clean House',
          description: 'Vacuum, dust, and organize closets.',
          category: TaskCategory.other,
        ),
        Task(
          id: '12',
          title: 'Learn New Skill',
          description: 'Start a Dart programming tutorial.',
          reminderTime: DateTime.now().add(Duration(days: 7)),
          category: TaskCategory.other,
        ),
      ];
      saveTasks();
    }
    notifyListeners();
  }

  Future<void> saveTasks() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String tasksJson = json.encode(_tasks.map((t) => t.toJson()).toList());
    prefs.setString('tasks', tasksJson);
  }
}
