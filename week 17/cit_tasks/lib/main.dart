import 'package:flutter/material.dart';
import 'task_list_screen.dart';

void main() {
  runApp(const CitTasksApp());
}

class CitTasksApp extends StatelessWidget {
  const CitTasksApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Deniss Task List',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
      ),
      home: const TaskListScreen(),
    );
  }
}

class OfferingCounter extends StatefulWidget {
  const OfferingCounter({super.key});

  @override
  State<OfferingCounter> createState() => _OfferingCounterState();
}

class _OfferingCounterState extends State<OfferingCounter> {
  int _count = 0;

  void _addNote() {
    setState(() {
      _count++;
    });
  }

  void _removeNote() {
    setState(() {
      if (_count > 0) {
        _count--;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final int total = _count * 1000;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text(
              '$_count notes',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  tooltip: 'Remove one note',
                  onPressed: _removeNote,
                  icon: const Icon(Icons.remove),
                ),
                IconButton(
                  tooltip: 'Add one note',
                  onPressed: _addNote,
                  icon: const Icon(Icons.add),
                ),
              ],
            ),
            Text(
              'Total: UGX ${total.toString().replaceAllMapped(RegExp(r'(\d)(?=(\d{3})+$)'), (match) => '${match[1]},')}',
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ],
        ),
      ),
    );
  }
}

class ProfileCard extends StatelessWidget {
  const ProfileCard({
    super.key,
    required this.name,
    required this.track,
    required this.city,
  });

  final String name;
  final String track;
  final String city;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: const Icon(Icons.person),
        title: Text(name),
        subtitle: Text('$track - $city'),
      ),
    );
  }
}
