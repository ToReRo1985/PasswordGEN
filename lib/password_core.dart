import 'dart:math';

class PasswordCore {
  static const String _upper = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ';
  static const String _lower = 'abcdefghijklmnopqrstuvwxyz';
  static const String _digits = '0123456789';
  static const String _specials = '!@#\$%^&*()-_=+[]{}|;:\',.<>?/';

  static String generate({
    required int length,
    required bool useUpper,
    required bool useLower,
    required bool useDigits,
    required bool useSpecials,
  }) {
    StringBuffer pool = StringBuffer();

    if (useUpper) pool.write(_upper);
    if (useLower) pool.write(_lower);
    if (useDigits) pool.write(_digits);
    if (useSpecials) pool.write(_specials);

    if (pool.isEmpty) return '';

    final random = Random.secure();
    final poolString = pool.toString();

    String result = '';
    for (int i = 0; i < length; i++) {
      int index = random.nextInt(poolString.length);
      result += poolString[index];
    }

    return result;
  }

  static String evaluateStrength(String password) {
    int length = password.length;

    bool hasUpper = false;
    bool hasLower = false;
    bool hasDigit = false;
    bool hasSpecial = false;

    for (int i = 0; i < password.length; i++) {
      String char = password[i];
      if (char.toUpperCase() != char.toLowerCase()) {
        if (char == char.toUpperCase()) {
          hasUpper = true;
        }
        if (char == char.toLowerCase()) {
          hasLower = true;
        }
      } else if (int.tryParse(char) != null) {
        hasDigit = true;
      } else if (_specials.contains(char)) {
        hasSpecial = true;
      }
    }

    int score = 0;
    if (length >= 8) score++;
    if (length >= 12) score++;
    if (length >= 16) score++;
    if (hasUpper) score++;
    if (hasLower) score++;
    if (hasDigit) score++;
    if (hasSpecial) score++;

    if (score <= 2) return "Слабый";
    if (score <= 4) return "Средний";
    if (score <= 6) return "Хороший";
    return "Сильный";
  }
}