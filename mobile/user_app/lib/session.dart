import 'package:shared_preferences/shared_preferences.dart';

import 'models.dart';

class SessionStore {
  String? token;
  UserProfile? user;

  bool get isLoggedIn => token != null && user != null;

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    token = prefs.getString('token');
  }

  Future<void> save(String newToken, UserProfile newUser) async {
    token = newToken;
    user = newUser;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('token', newToken);
  }

  Future<void> clear() async {
    token = null;
    user = null;
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('token');
  }
}

final SessionStore session = SessionStore();
