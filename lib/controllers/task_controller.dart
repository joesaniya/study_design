import 'package:flutter/material.dart';
import '../models/task.dart';

class TaskController extends ChangeNotifier {
  // Initialize mock tasks: 5 completed out of 7 total (exactly 71.4% -> rounds to 71%)
  final List<Task> _tasks = [
    Task(
      id: 'task1',
      title: 'Complete Lumio UI Mockups',
      isCompleted: true,
      date: DateTime.now().subtract(const Duration(days: 1)),
      category: TaskCategory.creative,
    ),
    Task(
      id: 'task2',
      title: 'Design dynamic progress ticks',
      isCompleted: true,
      date: DateTime.now().subtract(const Duration(hours: 4)),
      category: TaskCategory.creative,
    ),
    Task(
      id: 'task3',
      title: 'Morning mindfulness meditation',
      isCompleted: true,
      date: DateTime.now().subtract(const Duration(hours: 12)),
      category: TaskCategory.wellness,
    ),
    Task(
      id: 'task4',
      title: 'Refactor Provider to MVC pattern',
      isCompleted: true,
      date: DateTime.now().subtract(const Duration(days: 2)),
      category: TaskCategory.work,
    ),
    Task(
      id: 'task5',
      title: 'Read 2 chapters of UX Design',
      isCompleted: true,
      date: DateTime.now().subtract(const Duration(days: 2)),
      category: TaskCategory.study,
    ),
    Task(
      id: 'task6',
      title: 'Write controller unit test suites',
      isCompleted: false,
      date: DateTime.now(),
      category: TaskCategory.work,
    ),
    Task(
      id: 'task7',
      title: 'Format walkthrough documentation',
      isCompleted: false,
      date: DateTime.now(),
      category: TaskCategory.personal,
    ),
  ];

  // Filtering state
  TaskCategory? _categoryFilter;
  TaskCategory? get categoryFilter => _categoryFilter;

  // Active theme preference
  ThemeMode _themeMode = ThemeMode.dark;
  ThemeMode get themeMode => _themeMode;

  // Getters for tasks
  List<Task> get tasks {
    List<Task> filtered = List.from(_tasks);
    if (_categoryFilter != null) {
      filtered = filtered.where((t) => t.category == _categoryFilter).toList();
    }
    // Sort so pending tasks are on top, and sorted by date
    filtered.sort((a, b) {
      if (a.isCompleted != b.isCompleted) {
        return a.isCompleted ? 1 : -1; // Pending first
      }
      return b.date.compareTo(a.date); // Newest first
    });
    return filtered;
  }

  List<Task> get allTasks => List.unmodifiable(_tasks);

  // Math aggregates
  int get totalCount => _tasks.length;
  int get completedCount => _tasks.where((t) => t.isCompleted).length;
  
  double get progressPercentage {
    if (totalCount == 0) return 0.0;
    return completedCount / totalCount;
  }

  // State mutations
  void addTask(Task task) {
    _tasks.add(task);
    notifyListeners();
  }

  void toggleTaskCompletion(String id) {
    final index = _tasks.indexWhere((t) => t.id == id);
    if (index != -1) {
      _tasks[index] = _tasks[index].copyWith(isCompleted: !_tasks[index].isCompleted);
      notifyListeners();
    }
  }

  void deleteTask(String id) {
    _tasks.removeWhere((t) => t.id == id);
    notifyListeners();
  }

  void setFilter(TaskCategory? filter) {
    _categoryFilter = filter;
    notifyListeners();
  }

  void toggleThemeMode() {
    _themeMode = _themeMode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    notifyListeners();
  }
}
