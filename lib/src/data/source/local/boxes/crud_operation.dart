import '../local_store.dart';

abstract class CrudOperation<T> implements Operations<T> {
  final LocalStore<T> localStore;

  CrudOperation(this.localStore);

  int extractId(T value);

  @override
  List<T> all() {
    return localStore.values().toList();
  }

  @override
  Future<void> clear() {
    return localStore.clear();
  }

  @override
  Future<void> delete(int id) {
    return localStore.delete(id);
  }

  @override
  Future<void> refresh(List<T> values) {
    Map<dynamic, T> entries = {};
    for (int i = 0; i < values.length; i++) {
      entries[extractId(values[i])] = values[i];
    }

    return localStore.putAll(entries);
  }

  @override
  Future<void> save(T value) {
    return localStore.put(extractId(value), value);
  }

  @override
  Future<int> maxId() async {
    final ids = localStore.keys().cast<int>();
    if (ids.isEmpty) {
      return 0;
    }
    return ids.reduce((a, b) => a > b ? a : b);
  }
}

abstract class Operations<T> {
  List<T> all();

  Future<void> save(T value);

  Future<void> delete(int id);

  Future<int> maxId();

  Future<void> refresh(List<T> values);

  Future<void> clear();
}
