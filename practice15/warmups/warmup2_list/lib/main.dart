import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'items_model.dart';
import 'items_repository.dart';

void main() {
  final repository = FakeItemsRepository();
  runApp(
    ChangeNotifierProvider(
      create: (_) => ItemsModel(repository)..load(),
      child: MaterialApp(home: ItemsScreen(repository: repository)),
    ),
  );
}

class ItemsScreen extends StatelessWidget {
  const ItemsScreen({super.key, this.repository});

  /// Only used by the demo switch in the app bar.
  final FakeItemsRepository? repository;

  @override
  Widget build(BuildContext context) {
    final state = context.watch<ItemsModel>().state;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Items'),
        actions: [
          if (repository != null)
            IconButton(
              tooltip: 'Toggle empty list',
              icon: Icon(repository!.items.isEmpty ? Icons.inbox : Icons.list),
              onPressed: () {
                repository!.items = repository!.items.isEmpty ? defaultItems : const [];
                context.read<ItemsModel>().load();
              },
            ),
          if (repository != null)
            IconButton(
              tooltip: 'Toggle failure',
              icon: Icon(repository!.shouldFail ? Icons.cloud_off : Icons.cloud),
              onPressed: () {
                repository!.shouldFail = !repository!.shouldFail;
                context.read<ItemsModel>().load();
              },
            ),
        ],
      ),
      body: switch (state) {
        ItemsLoading() => const Center(child: CircularProgressIndicator()),
        ItemsError(:final message) => Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('Error: $message'),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: () => context.read<ItemsModel>().load(),
                  child: const Text('Retry'),
                ),
              ],
            ),
          ),
        ItemsEmpty() => const Center(child: Text('Nothing here yet')),
        ItemsData(:final items) => ListView.builder(
            itemCount: items.length,
            itemBuilder: (_, i) => ListTile(title: Text(items[i])),
          ),
      },
    );
  }
}
