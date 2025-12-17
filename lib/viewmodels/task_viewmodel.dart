import 'package:flutter/foundation.dart';
import '../models/task_model.dart';

class TaskViewModel extends ChangeNotifier {
  List<Task> _tasks = [];

  List<Task> get tasks => List.unmodifiable(_tasks);

  int get totalTasks => _tasks.length;

  int get completedTasks => _tasks.where((task) => task.isCompleted).length;

  TaskViewModel() {
    _initializeDummyData();
  }

  void _initializeDummyData() {
    _tasks = [
      Task(
        id: '1',
        title: 'Buy Groceries',
        description: 'Get vegetables and fruits',
        dueDate: DateTime(2024, 4, 18),
      ),
      Task(
        id: '2',
        title: 'Complete Flutter POC',
        description: 'Finish the todo app with MVVM',
        dueDate: DateTime(2024, 4, 20),
        isCompleted: true,
      ),
      Task(
        id: '3',
        title: 'Morning Workout',
        description: '30 minutes cardio exercise',
        dueDate: DateTime(2024, 4, 21),
      ),
      Task(
        id: '4',
        title: 'Read a Book',
        description: 'Continue reading Clean Code',
        dueDate: DateTime(2024, 4, 22),
      ),
    ];
  }

  void addTask(Task task) {
    _tasks.add(task);
    notifyListeners();
  }

  void toggleTaskCompletion(String taskId) {
    final index = _tasks.indexWhere((task) => task.id == taskId);
    if (index != -1) {
      _tasks[index] = _tasks[index].copyWith(
        isCompleted: !_tasks[index].isCompleted,
      );
      notifyListeners();
    }
  }

  void deleteTask(String taskId) {
    _tasks.removeWhere((task) => task.id == taskId);
    notifyListeners();
  }

  void updateTask(Task updatedTask) {
    final index = _tasks.indexWhere((task) => task.id == updatedTask.id);
    if (index != -1) {
      _tasks[index] = updatedTask;
      notifyListeners();
    }
  }

  Task? getTaskById(String taskId) {
    try {
      return _tasks.firstWhere((task) => task.id == taskId);
    } catch (e) {
      return null;
    }
  }
}