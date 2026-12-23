class Task {
  Task({required this.id, required this.title, this.done = false});

  final int id;
  final String title;
  bool done;

  factory Task.fromJson(Map<String, dynamic> json) {
    return Task(
      id: json['id'] as int,
      title: json['title'] as String,
      done: json['completed'] as bool? ?? false,
    );
  }
}
