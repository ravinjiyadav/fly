extension StringExtensions on String {
  /// Returns the first 1 or 2 characters of the string.
  /// If the string is empty, it returns an empty string.
  /// If the string has only 1 character, it returns that character.
  String initials([int count = 2]) {
    if (isEmpty) return '';
    return substring(0, length < count ? length : count);
  }
}
