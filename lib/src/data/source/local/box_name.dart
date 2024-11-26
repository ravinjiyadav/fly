import 'package:hive/hive.dart';

import 'hive_store.dart';
import 'local_store.dart';

enum BoxName {
  task,member,notice,tag,
}

extension BoxNameX on BoxName {
  LocalStore<T> hiveStore<T>() {
    return HiveStore<T>(boxName: name);
  }

  Future<Box<E>> openBox<E>() {
    return Hive.openBox(name);
  }
}
