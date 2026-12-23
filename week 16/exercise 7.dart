import 'dart:math';

class Task {
  final int id;
  final String title;
  bool done;

  Task({required this.id, required this.title, this.done = false});

  Task.fromJson(Map<String, dynamic> json)
    : id = json['id'] as int,
      title = json['title'] as String,
      done = json['completed'] as bool? ?? false;

  @override
  String toString() => 'Task($id, $title, done: $done)';
}

class TaskRepository {
  final List<Task> _tasks = [];
  final Random _random = Random();

  Future<List<Task>> getAll() async {
    await Future.delayed(const Duration(seconds: 1));

    if (_random.nextInt(5) == 0) {
      throw Exception('Could not load tasks');
    }

    return List<Task>.unmodifiable(_tasks);
  }

  Future<void> add(Task task) async {
    await Future.delayed(const Duration(milliseconds: 200));
    _tasks.add(task);
  }
}

Future<void> main() async {
  final repository = TaskRepository();

  await repository.add(Task(id: 1, title: 'Pay school fees'));
  await repository.add(Task(id: 2, title: 'Buy textbooks', done: true));

  try {
    final tasks = await repository.getAll();
    print('Pending tasks:');
    for (final task in tasks) {
      if (!task.done) {
        print(task);
      }
    }
  } catch (_) {
    print('Could not load tasks. Please check your connection.');
  }
}
