library phone_validator;

import 'dart:core';

/// The PhoneValidator entry point
///
/// To use the PhoneValidator class, call PhoneValidator.validate
class PhoneValidator {
  static const String _validFirstDigit = "6789";
  static const int _phoneLength = 10;

  /// Checks if the character is a digit.
  static bool _isDigit(String c) {
    return c.codeUnitAt(0) >= 48 && c.codeUnitAt(0) <= 57;
  }

  /// Validates if the provided phone number is a valid Indian phone number.
  ///
  /// A valid Indian phone number:
  /// - Has exactly 10 digits.
  /// - Starts with a digit between 6 and 9.
  ///
  /// The phone number can also be empty if it is not required.
  static String? validate(String phoneNumber) {
    // Allow empty phone numbers
    if (phoneNumber.isEmpty) {
      return null;
    }

    // Check if the first digit is valid (6, 7, 8, or 9)
    if (!_validFirstDigit.contains(phoneNumber[0])) {
      return 'Phone number must start with 6, 7, 8, or 9';
    }

    // Check if the phone number has exactly 10 digits
    if (phoneNumber.length != _phoneLength) {
      return 'Phone number must be exactly $_phoneLength digits long';
    }

    // Check if all characters in the phone number are digits
    for (int i = 0; i < phoneNumber.length; i++) {
      if (!_isDigit(phoneNumber[i])) {
        return 'Phone number can only contain digits';
      }
    }

    return null; // The phone number is valid
  }
}
