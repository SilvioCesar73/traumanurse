import 'dart:convert';
import 'dart:math';
import 'package:crypto/crypto.dart';

class AuthService {
  static const int _saltLength = 16;
  static const String version = 'sha256-salted-v1';

  static Map<String, dynamic> createPasswordRecord(String password) {
    final salt = _generateSalt();
    return {
      'version': version,
      'salt': salt,
      'passwordHash': _hashPassword(password, salt),
    };
  }

  static bool verifyPassword(String password, Object? storedRecord) {
    if (storedRecord is! Map) return false;
    final salt = storedRecord['salt']?.toString();
    final passwordHash = storedRecord['passwordHash']?.toString();
    if (salt == null || passwordHash == null) return false;
    return _hashPassword(password, salt) == passwordHash;
  }

  static bool isLegacyPlainTextRecord(Object? storedRecord) {
    return storedRecord is String;
  }

  static bool legacyPasswordMatches(String password, Object? storedRecord) {
    return storedRecord is String && storedRecord == password;
  }

  static String _generateSalt() {
    final random = Random.secure();
    final values = List<int>.generate(_saltLength, (_) => random.nextInt(256));
    return base64UrlEncode(values);
  }

  static String _hashPassword(String password, String salt) {
    final bytes = utf8.encode('$salt:$password');
    return sha256.convert(bytes).toString();
  }
}
