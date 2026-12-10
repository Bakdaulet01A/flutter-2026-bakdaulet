import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

/// Shared state: one count, owned above MaterialApp so every route sees it.
class CounterModel extends ChangeNotifier {
  int _count = 0;
  int get count => _count;

  void increment() {
    _count++;
    notifyListeners();
  }

  void decrement() {
    _count--;
    notifyListeners();
  }
}

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => CounterModel(),
      child: const CounterApp(),
    ),
  );
}

class CounterApp extends StatelessWidget {
  const CounterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: HomeScreen());
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // watch in build: rebuild when the count changes.
    final count = context.watch<CounterModel>().count;
    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Count: $count', key: const Key('homeCount')),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const DetailScreen()),
              ),
              child: const Text('Open second screen'),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        // read in onPressed: no rebuild subscription from a callback.
        onPressed: () => context.read<CounterModel>().increment(),
        child: const Icon(Icons.add),
      ),
    );
  }
}

class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final count = context.watch<CounterModel>().count;
    return Scaffold(
      appBar: AppBar(title: const Text('Second screen')),
      body: Center(child: Text('Same count: $count', key: const Key('detailCount'))),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.read<CounterModel>().decrement(),
        child: const Icon(Icons.remove),
      ),
    );
  }
}
