import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  static const LOGGED_IN_USER = "LOGGED_IN_USER";

  static Future<void> login(String identity) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(LOGGED_IN_USER, identity);
  }

  static Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(LOGGED_IN_USER);
  }

  static Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.containsKey(LOGGED_IN_USER);
  }

  static Future<String?> getLoggedInUser() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(LOGGED_IN_USER);
  }
}