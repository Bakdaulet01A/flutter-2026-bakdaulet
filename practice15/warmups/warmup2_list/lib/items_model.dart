import 'package:flutter/foundation.dart';

import 'items_repository.dart';

/// The four states the screen can be in.
sealed class ItemsState {
  const ItemsState();
}

class ItemsLoading extends ItemsState {
  const ItemsLoading();
}

class ItemsError extends ItemsState {
  const ItemsError(this.message);
  final String message;
}

class ItemsEmpty extends ItemsState {
  const ItemsEmpty();
}

class ItemsData extends ItemsState {
  const ItemsData(this.items);
  final List<String> items;
}

/// Mounted-free: the model knows nothing about widgets or BuildContext,
/// so an async gap can never touch a disposed State.
class ItemsModel extends ChangeNotifier {
  ItemsModel(this._repository);

  final ItemsRepository _repository;

  ItemsState _state = const ItemsLoading();
  ItemsState get state => _state;

  bool _disposed = false;

  Future<void> load() async {
    _set(const ItemsLoading());
    try {
      final items = await _repository.getAll();
      _set(items.isEmpty ? const ItemsEmpty() : ItemsData(items));
    } catch (e) {
      _set(ItemsError(e.toString()));
    }
  }

  void _set(ItemsState next) {
    if (_disposed) return;
    _state = next;
    notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}
