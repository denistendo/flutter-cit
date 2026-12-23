import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import 'task_store.dart';

final taskRouter = GoRouter(
  initialLocation: '/tasks',
  routes: [
    GoRoute(
      path: '/tasks',
      builder: (context, state) => const TaskListScreen(),
      routes: [
        GoRoute(
          path: 'new',
          builder: (context, state) => const TaskFormScreen(),
        ),
        GoRoute(
          path: ':id',
          builder: (context, state) {
            return TaskDetailScreen(id: state.pathParameters['id']!);
          },
          routes: [
            GoRoute(
              path: 'edit',
              builder: (context, state) {
                return TaskFormScreen(id: state.pathParameters['id']);
              },
            ),
          ],
        ),
      ],
    ),
  ],
);

class TaskListScreen extends StatelessWidget {
  const TaskListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final store = context.watch<TaskStore>();

    return Scaffold(
      appBar: AppBar(title: Text('Tasks (${store.pendingCount} pending)')),
      body: store.tasks.isEmpty
          ? const Center(child: Text('No tasks yet'))
          : ListView.builder(
              itemCount: store.tasks.length,
              itemBuilder: (context, index) {
                final task = store.tasks[index];
                return ListTile(
                  title: Text(task.title),
                  subtitle: Text(task.done ? 'Done' : 'Pending'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => context.push('/tasks/${task.id}'),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.push('/tasks/new'),
        child: const Icon(Icons.add),
      ),
    );
  }
}

class TaskDetailScreen extends StatelessWidget {
  const TaskDetailScreen({super.key, required this.id});

  final String id;

  @override
  Widget build(BuildContext context) {
    final taskId = int.tryParse(id);
    final task = taskId == null
        ? null
        : context.watch<TaskStore>().findById(taskId);

    if (task == null) {
      return const Scaffold(body: Center(child: Text('Task not found')));
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(task.title),
        actions: [
          IconButton(
            tooltip: 'Edit task',
            onPressed: () => context.push('/tasks/${task.id}/edit'),
            icon: const Icon(Icons.edit),
          ),
        ],
      ),
      body: Column(
        children: [
          SwitchListTile(
            title: const Text('Done'),
            value: task.done,
            onChanged: (_) {
              context.read<TaskStore>().toggle(task.id);
            },
          ),
          if (task.dueDate != null)
            ListTile(
              title: const Text('Due date'),
              subtitle: Text(
                '${task.dueDate!.day}/${task.dueDate!.month}/${task.dueDate!.year}',
              ),
            ),
          const Spacer(),
          Padding(
            padding: const EdgeInsets.all(16),
            child: FilledButton.icon(
              onPressed: () async {
                final confirmed = await showDialog<bool>(
                  context: context,
                  builder: (dialogContext) => AlertDialog(
                    title: const Text('Delete task?'),
                    content: const Text(
                      'Are you sure you want to delete this task?',
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(dialogContext, false),
                        child: const Text('Cancel'),
                      ),
                      FilledButton(
                        onPressed: () => Navigator.pop(dialogContext, true),
                        child: const Text('Delete'),
                      ),
                    ],
                  ),
                );
                if (confirmed == true && context.mounted) {
                  context.read<TaskStore>().remove(task.id);
                  context.pop();
                }
              },
              icon: const Icon(Icons.delete),
              label: const Text('Delete'),
            ),
          ),
        ],
      ),
    );
  }
}

class TaskFormScreen extends StatefulWidget {
  const TaskFormScreen({super.key, this.id});

  final String? id;

  @override
  State<TaskFormScreen> createState() => _TaskFormScreenState();
}

class _TaskFormScreenState extends State<TaskFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  DateTime? _dueDate;

  @override
  void initState() {
    super.initState();
    if (widget.id != null) {
      final taskId = int.tryParse(widget.id!);
      final task = taskId == null
          ? null
          : context.read<TaskStore>().findById(taskId);
      if (task != null) {
        _titleController.text = task.title;
        _dueDate = task.dueDate;
      }
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _dueDate ?? DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (picked != null) {
      setState(() => _dueDate = picked);
    }
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;

    final store = context.read<TaskStore>();
    final title = _titleController.text.trim();
    if (widget.id == null) {
      store.add(title, _dueDate);
    } else {
      final taskId = int.tryParse(widget.id!);
      if (taskId != null) {
        store.update(taskId, title, _dueDate);
      }
    }
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.id != null;
    final dateText = _dueDate == null
        ? 'Select due date'
        : '${_dueDate!.day}/${_dueDate!.month}/${_dueDate!.year}';

    return Scaffold(
      appBar: AppBar(title: Text(isEditing ? 'Edit Task' : 'New Task')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _titleController,
              decoration: const InputDecoration(labelText: 'Task title'),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Task title is required';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            OutlinedButton(onPressed: _pickDate, child: Text(dateText)),
            const SizedBox(height: 24),
            FilledButton(onPressed: _save, child: const Text('Save')),
          ],
        ),
      ),
    );
  }
}
