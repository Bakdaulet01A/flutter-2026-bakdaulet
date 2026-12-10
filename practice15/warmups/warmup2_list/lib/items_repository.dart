/// Contract the model depends on; the real one would wrap http.
abstract interface class ItemsRepository {
  Future<List<String>> getAll();
}

const defaultItems = ['Apples', 'Bread', 'Milk'];

/// Fake that fails or returns nothing on demand — for demos and tests.
class FakeItemsRepository implements ItemsRepository {
  FakeItemsRepository({
    this.shouldFail = false,
    this.items = defaultItems,
    this.delay = const Duration(milliseconds: 300),
  });

  bool shouldFail;
  List<String> items;
  final Duration delay;

  @override
  Future<List<String>> getAll() async {
    await Future<void>.delayed(delay);
    if (shouldFail) throw Exception('Network is down');
    return List.unmodifiable(items);
  }
}
