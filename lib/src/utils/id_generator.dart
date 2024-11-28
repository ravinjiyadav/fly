class IdGenerator {
  const IdGenerator._();

  static int id() {
    return DateTime.now().millisecondsSinceEpoch;
  }
}
