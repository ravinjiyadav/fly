extension KtExtensions<T> on List<T> {
  T? firstWhereOrNull(bool Function(T element) test) {
    final found = indexWhere((element) => test(element));
    if (found != -1) {
      return this[found];
    }

    return null;
  }

  T firstOrLast() {
    if (length == 1) {
      return first;
    }
    return this[length - 1];
  }

  T? firstOrNull({bool Function(T)? predicate}) {
    if (isEmpty) {
      return null;
    }

    if (predicate == null) {
      return this[0];
    }

    for (final element in this) {
      if (predicate(element)) return element;
    }

    return null;
  }

  List<T> mapToType(T Function(int, T) handler) {
    final result = <T>[];
    for (var i = 0; i < length; i++) {
      result.add(handler(i, this[i]));
    }
    return result;
  }
}

extension IntegerExtensions on int? {
  bool isValidId() {
    return this != null && this != -1 && this != 0;
  }
}
