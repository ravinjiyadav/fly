import 'package:hive/hive.dart';

import 'hive_store.dart';
import 'local_store.dart';

enum BoxName {
  appSettings,
  task,
  member,
  notice,
  tag,token,
}

extension BoxNameX on BoxName {
  LocalStore<T> hiveStore<T>() {
    return HiveStore<T>(boxName: name);
  }

  Future<Box<E>> openBox<E>() {
    if (Hive.isBoxOpen(name)) {
      return Future.value(Hive.box<E>(name));
    }

    return Hive.openBox<E>(name);
  }
}
