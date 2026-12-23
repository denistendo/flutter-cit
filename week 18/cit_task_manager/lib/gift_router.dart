import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

final GoRouter giftRouter = GoRouter(
  initialLocation: '/gifts',
  routes: [
    GoRoute(
      path: '/gifts',
      builder: (context, state) => const GiftListScreen(),
      routes: [
        GoRoute(
          path: 'new',
          builder: (context, state) => const NewGiftScreen(),
        ),
        GoRoute(
          path: ':id',
          builder: (context, state) {
            final id = state.pathParameters['id']!;
            return GiftDetailScreen(id: id);
          },
        ),
      ],
    ),
    GoRoute(
      path: '/settings',
      builder: (context, state) => const SettingsScreen(),
    ),
  ],
);

class GiftListScreen extends StatelessWidget {
  const GiftListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Church Gifts'),
        actions: [
          IconButton(
            tooltip: 'Settings',
            onPressed: () => context.go('/settings'),
            icon: const Icon(Icons.settings),
          ),
        ],
      ),
      body: ListView(
        children: [
          ListTile(
            title: const Text('Sunday Offering'),
            subtitle: const Text('UGX 50,000'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.push('/gifts/1'),
          ),
          ListTile(
            title: const Text('Building Fund'),
            subtitle: const Text('UGX 125,000'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.push('/gifts/2'),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        tooltip: 'New gift',
        onPressed: () => context.push('/gifts/new'),
        child: const Icon(Icons.add),
      ),
    );
  }
}

class NewGiftScreen extends StatelessWidget {
  const NewGiftScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('New Gift')),
      body: Center(
        child: FilledButton(
          onPressed: () => context.go('/gifts'),
          child: const Text('Save and return home'),
        ),
      ),
    );
  }
}

class GiftDetailScreen extends StatelessWidget {
  const GiftDetailScreen({super.key, required this.id});

  final String id;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Gift $id')),
      body: Center(
        child: FilledButton(
          onPressed: () => context.go('/gifts'),
          child: const Text('Return home'),
        ),
      ),
    );
  }
}

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: Center(
        child: FilledButton(
          onPressed: () => context.go('/gifts'),
          child: const Text('Return home'),
        ),
      ),
    );
  }
}
