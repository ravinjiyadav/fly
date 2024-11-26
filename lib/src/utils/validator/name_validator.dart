library name_validator;

class NameValidator {
  final int minLength;
  final int maxLength;
  final String fieldName;

  NameValidator({
    this.minLength = 2,
    this.maxLength = 255,
    required this.fieldName,
  });

  String? validate(String? value) {
    if (value == null || value.isEmpty) {
      return '$fieldName is required';
    }

    if (value.length < minLength) {
      return '$fieldName must be at least $minLength characters long';
    }

    if (value.length > maxLength) {
      return '$fieldName cannot be more than $maxLength characters long';
    }

    return null; // The name is valid
  }
}
