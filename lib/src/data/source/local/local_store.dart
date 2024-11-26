abstract class LocalStore<E> {
  Future<void> putString(String key, String value);

  Future<void> putInt(String key, int value);

  Future<void> putDouble(String key, double value);

  Future<void> putBoolean(String key, {bool value = false});

  Future<void> put(dynamic key, E value);

  Future<void> putAll(Map<dynamic, E> entries);

  Future<int> add(E value);

  Future<Iterable<int>> addAll(List<E> values);

  dynamic get(dynamic key, {dynamic defaultValue});

  String? getString(String key, {String? defaultValue});

  bool getBoolean(String key, {bool defaultValue = false});

  int? getInt(String key, {int? defaultValue});

  double? getDouble(String key, {double? defaultValue});

  Future<void> remove(String key);

  Future<void> delete(dynamic id);

  Future<void> deleteAt(int position);

  bool contains(String key);

  bool containKey(String key);

  int storeSize();

  Iterable<dynamic> keys();

  Iterable<E> values();

  Future<void> clear();
}
