import 'package:flutter/foundation.dart';

class Task {
  Task({
    required this.id,
    required this.title,
    this.done = false,
    this.dueDate,
  });

  final int id;
  final String title;
  bool done;
  final DateTime? dueDate;
}

class TaskStore extends ChangeNotifier {
  final List<Task> _tasks = [
    Task(id: 1, title: 'Pay school fees'),
    Task(id: 2, title: 'Buy textbooks'),
  ];
  int _nextId = 3;

  List<Task> get tasks => List<Task>.unmodifiable(_tasks);

  int get pendingCount => _tasks.where((task) => !task.done).length;

  Task? findById(int id) {
    for (final task in _tasks) {
      if (task.id == id) return task;
    }
    return null;
  }

  void add(String title, DateTime? dueDate) {
    _tasks.add(Task(id: _nextId++, title: title, dueDate: dueDate));
    notifyListeners();
  }

  void update(int id, String title, DateTime? dueDate) {
    final task = findById(id);
    if (task == null) return;
    _tasks[_tasks.indexOf(task)] = Task(
      id: task.id,
      title: title,
      done: task.done,
      dueDate: dueDate,
    );
    notifyListeners();
  }

  void toggle(int id) {
    final task = _tasks.firstWhere((task) => task.id == id);
    task.done = !task.done;
    notifyListeners();
  }

  void remove(int id) {
    _tasks.removeWhere((task) => task.id == id);
    notifyListeners();
  }
}
