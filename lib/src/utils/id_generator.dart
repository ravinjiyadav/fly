import 'package:flutter_udid/flutter_udid.dart';
import 'package:uuid/uuid.dart';

class IdGenerator {
  const IdGenerator._();

  static int id() {
    return DateTime.now().millisecondsSinceEpoch;
  }


  static String v1() {
    return const Uuid().v1();
  }

  static String v4() {
    return const Uuid().v4();
  }

  static Future<String> udid() {
    return FlutterUdid.udid;
  }

  static Future<String> consistentUdid() {
    return FlutterUdid.consistentUdid;
  }
}
