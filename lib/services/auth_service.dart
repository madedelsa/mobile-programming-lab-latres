import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  static const String _keyUsername = 'username';
  static const String _keyPassword = 'password';
  static const String _keyIsLoggedIn = 'is_logged_in';

  /// Register: simpan username & password ke SharedPreferences
  static Future<bool> register(String username, String password) async {
    if (username.isEmpty || password.isEmpty) return false;
    final prefs = await SharedPreferences.getInstance();
    // Cek apakah username sudah terdaftar
    final existingUser = prefs.getString(_keyUsername);
    if (existingUser != null && existingUser == username) {
      return false; // Username sudah digunakan
    }
    await prefs.setString(_keyUsername, username);
    await prefs.setString(_keyPassword, password);
    return true;
  }

  /// Login: verifikasi username & password
  static Future<bool> login(String username, String password) async {
    if (username.isEmpty || password.isEmpty) return false;
    final prefs = await SharedPreferences.getInstance();
    final savedUsername = prefs.getString(_keyUsername);
    final savedPassword = prefs.getString(_keyPassword);

    if (savedUsername == username && savedPassword == password) {
      await prefs.setBool(_keyIsLoggedIn, true);
      return true;
    }
    return false;
  }

  /// Ambil username yang sedang login
  static Future<String> getUsername() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyUsername) ?? '';
  }

  /// Cek status login
  static Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_keyIsLoggedIn) ?? false;
  }

  /// Logout
  static Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keyIsLoggedIn, false);
  }
}
