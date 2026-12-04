import 'package:flutter/services.dart';

/* The keys from their place on the keyboard, not from what they write: on a French keyboard, the
   keys of the digits write "&é"'(" without the shift key */
final Map<PhysicalKeyboardKey, int> _digitsByKey = {
  PhysicalKeyboardKey.digit0: 0,
  PhysicalKeyboardKey.digit1: 1,
  PhysicalKeyboardKey.digit2: 2,
  PhysicalKeyboardKey.digit3: 3,
  PhysicalKeyboardKey.digit4: 4,
  PhysicalKeyboardKey.digit5: 5,
  PhysicalKeyboardKey.digit6: 6,
  PhysicalKeyboardKey.digit7: 7,
  PhysicalKeyboardKey.digit8: 8,
  PhysicalKeyboardKey.digit9: 9,
  PhysicalKeyboardKey.numpad0: 0,
  PhysicalKeyboardKey.numpad1: 1,
  PhysicalKeyboardKey.numpad2: 2,
  PhysicalKeyboardKey.numpad3: 3,
  PhysicalKeyboardKey.numpad4: 4,
  PhysicalKeyboardKey.numpad5: 5,
  PhysicalKeyboardKey.numpad6: 6,
  PhysicalKeyboardKey.numpad7: 7,
  PhysicalKeyboardKey.numpad8: 8,
  PhysicalKeyboardKey.numpad9: 9,
};

/// Finds the digit of a key of the keyboard, or null if it has none.
int? findDigit(PhysicalKeyboardKey key) => _digitsByKey[key];
