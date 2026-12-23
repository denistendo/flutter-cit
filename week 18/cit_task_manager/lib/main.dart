import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'task_flow.dart';
import 'task_store.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => TaskStore(),
      child: const CitTaskManagerApp(),
    ),
  );
}

class CitTaskManagerApp extends StatelessWidget {
  const CitTaskManagerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'CiT Task Manager',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
      ),
      routerConfig: taskRouter,
    );
  }
}
