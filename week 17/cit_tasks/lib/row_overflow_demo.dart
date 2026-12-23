import 'package:flutter/material.dart';

class RowOverflowDemo extends StatefulWidget {
  const RowOverflowDemo({super.key});

  @override
  State<RowOverflowDemo> createState() => _RowOverflowDemoState();
}

class _RowOverflowDemoState extends State<RowOverflowDemo> {
  bool _fixed = false;

  @override
  Widget build(BuildContext context) {
    const longSentence =
        'This is a very long sentence that demonstrates how Flutter handles '
        'text inside a Row on a narrow phone screen.';

    return Scaffold(
      appBar: AppBar(title: const Text('Row Overflow Exercise')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              _fixed ? 'Fixed with Expanded' : 'Before: unwrapped Row',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                const Icon(Icons.warning_amber),
                const SizedBox(width: 8),
                if (_fixed)
                  const Expanded(child: Text(longSentence))
                else
                  const Text(longSentence),
              ],
            ),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: () => setState(() => _fixed = !_fixed),
              child: Text(_fixed ? 'Show overflow' : 'Fix with Expanded'),
            ),
          ],
        ),
      ),
    );
  }
}
