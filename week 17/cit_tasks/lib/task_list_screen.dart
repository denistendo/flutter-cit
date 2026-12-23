import 'package:flutter/material.dart';

import 'task.dart';

class TaskListScreen extends StatefulWidget {
  const TaskListScreen({super.key});

  @override
  State<TaskListScreen> createState() => _TaskListScreenState();
}

class _TaskListScreenState extends State<TaskListScreen> {
  final TextEditingController _controller = TextEditingController();
  final List<Task> _tasks = [Task(id: 1, title: 'Pay school fees')];
  int _nextId = 2;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _addTask() {
    final title = _controller.text.trim();
    if (title.isEmpty) return;

    setState(() {
      _tasks.add(Task(id: _nextId++, title: title));
    });
    _controller.clear();
  }

  void _deleteTask(Task task) {
    setState(() {
      _tasks.remove(task);
    });
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Task deleted')));
  }

  void _clearCompleted() {
    setState(() {
      _tasks.removeWhere((task) => task.done);
    });
  }

  @override
  Widget build(BuildContext context) {
    final tasksLeft = _tasks.where((task) => !task.done).length;
    final hasCompletedTasks = _tasks.any((task) => task.done);

    return Scaffold(
      appBar: AppBar(title: Text('My Tasks ($tasksLeft left)')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    onSubmitted: (_) => _addTask(),
                    decoration: const InputDecoration(labelText: 'New task'),
                  ),
                ),
                const SizedBox(width: 8),
                FilledButton(onPressed: _addTask, child: const Text('Add')),
              ],
            ),
          ),
          Expanded(
            child: _tasks.isEmpty
                ? const Center(child: Text('No tasks yet. Add your first one!'))
                : ListView.builder(
                    itemCount: _tasks.length,
                    itemBuilder: (context, index) {
                      final task = _tasks[index];
                      return CheckboxListTile(
                        controlAffinity: ListTileControlAffinity.leading,
                        value: task.done,
                        onChanged: (_) {
                          setState(() {
                            task.done = !task.done;
                          });
                        },
                        title: Text(
                          task.title,
                          style: TextStyle(
                            decoration: task.done
                                ? TextDecoration.lineThrough
                                : TextDecoration.none,
                          ),
                        ),
                        secondary: IconButton(
                          tooltip: 'Delete task',
                          icon: const Icon(Icons.delete_outline),
                          onPressed: () => _deleteTask(task),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: hasCompletedTasks
          ? FloatingActionButton(
              tooltip: 'Clear completed',
              onPressed: _clearCompleted,
              child: const Icon(Icons.done_all),
            )
          : null,
    );
  }
}
