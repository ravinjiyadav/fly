import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

// Simple class wrapping HapticFeedback
class AppHaptics {
  // note: system sounds are pretty buggy on Android: https://github.com/flutter/flutter/issues/57531
  static bool debugSound = kDebugMode && enableDebugLogs;
  static bool debugLog = kDebugMode && enableDebugLogs;
  static bool enableDebugLogs = false;

  static void buttonPress() {
    // Android/Fuchsia expect haptics on all button presses, iOS does not.
    if (!kIsWeb && Platform.isAndroid) {
      lightImpact();
    }
  }

  static void lightImpact() {
    _debug('lightImpact');
    if (!kIsWeb) {
      HapticFeedback.lightImpact();
    }
  }

  static void mediumImpact() {
    _debug('mediumImpact');
    if (!kIsWeb) {
      HapticFeedback.mediumImpact();
    }
  }

  static void heavyImpact() {
    _debug('heavyImpact');
    if (!kIsWeb) {
      HapticFeedback.heavyImpact();
    }
  }

  static void selectionClick() {
    _debug('selectionClick');
    if (!kIsWeb) {
      HapticFeedback.selectionClick();
    }
  }

  static void vibrate() {
    _debug('vibrate');
    if (!kIsWeb) {
      HapticFeedback.vibrate();
    }
  }

  static void _debug(String label) {
    if (debugLog) debugPrint('Haptic.$label');
    if (debugSound) {
      SystemSound.play(SystemSoundType.alert); // only plays on desktop
      SystemSound.play(SystemSoundType.click); // only plays on mobile
    }
  }
}
