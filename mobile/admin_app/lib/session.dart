import 'package:shared_preferences/shared_preferences.dart';

class AdminSession {
  String? token;
  Map<String, dynamic>? user;

  bool get isLoggedIn => token != null && user != null;
  bool get isAdmin => user?['role'] == 'ADMIN';
  bool get isStaff =>
      user?['role'] == 'ADMIN' || user?['role'] == 'MODERATOR';

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    token = prefs.getString('admin_token');
  }

  Future<void> save(String newToken, Map<String, dynamic> newUser) async {
    token = newToken;
    user = newUser;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('admin_token', newToken);
  }

  Future<void> clear() async {
    token = null;
    user = null;
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('admin_token');
  }
}

final AdminSession adminSession = AdminSession();
