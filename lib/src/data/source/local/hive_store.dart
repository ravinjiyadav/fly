// ignore_for_file: inference_failure_on_function_invocation

import 'package:hive/hive.dart';

import 'local_store.dart';

class HiveStore<E> implements LocalStore<E> {
  HiveStore({required this.boxName, this.isLazy = false});

  final String boxName;
  final bool isLazy;

  @override
  Future<void> clear() async {
    return Hive.boxExists(boxName).then((exists) async {
      if (exists) {
        await Hive.box<E>(boxName).clear();
      }
    });
  }

  @override
  dynamic get(dynamic key, {dynamic defaultValue}) {
    if (isLazy) {
      return Hive.lazyBox(boxName).get(key, defaultValue: defaultValue);
    } else {
      return Hive.box(boxName).get(key, defaultValue: defaultValue);
    }
  }

  @override
  bool getBoolean(String key, {bool defaultValue = false}) {
    return Hive.box(boxName).get(key, defaultValue: defaultValue) as bool;
  }

  @override
  double? getDouble(String key, {double? defaultValue}) {
    return Hive.box(boxName).get(key, defaultValue: defaultValue) as double?;
  }

  @override
  int? getInt(String key, {int? defaultValue}) {
    return Hive.box(boxName).get(key, defaultValue: defaultValue) as int?;
  }

  @override
  String? getString(String key, {String? defaultValue}) {
    return Hive.box(boxName).get(key, defaultValue: defaultValue) as String?;
  }

  @override
  Future<void> put(dynamic key, E value) {
    return Hive.box<E>(boxName).put(key, value);
  }

  @override
  Future<void> putBoolean(String key, {bool value = false}) {
    return Hive.box(boxName).put(key, value);
  }

  @override
  Future<void> putDouble(String key, double value) {
    return Hive.box(boxName).put(key, value);
  }

  @override
  Future<void> putInt(String key, int value) {
    return Hive.box(boxName).put(key, value);
  }

  @override
  Future<void> putString(String key, String value) {
    return Hive.box(boxName).put(key, value);
  }

  @override
  Future<void> remove(String key) {
    return Hive.box<E>(boxName).delete(key);
  }

  @override
  Future<void> delete(dynamic id) {
    return Hive.box<E>(boxName).delete(id);
  }

  @override
  bool containKey(String key) {
    return Hive.box<E>(boxName).containsKey(key);
  }

  @override
  bool contains(String key) {
    return Hive.box<E>(boxName).values.contains(key);
  }

  @override
  Future<void> deleteAt(int position) {
    return Hive.box<E>(boxName).deleteAt(position);
  }

  @override
  int storeSize() {
    return Hive.box<E>(boxName).length;
  }

  @override
  Iterable<dynamic> keys() {
    return Hive.box<E>(boxName).keys;
  }

  @override
  Iterable<E> values() {
    return Hive.box<E>(boxName).values;
  }

  @override
  Future<int> add(dynamic value) {
    return Hive.box<E>(boxName).add(value);
  }

  @override
  Future<Iterable<int>> addAll(List<E> values) {
    return Hive.box<E>(boxName).addAll(values);
  }

  @override
  Future<void> putAll(Map<dynamic, E> entries) {
    return Hive.box<E>(boxName).putAll(entries);
  }
}
