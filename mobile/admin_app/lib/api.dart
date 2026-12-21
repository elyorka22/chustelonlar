import 'dart:convert';

import 'package:http/http.dart' as http;

import 'config.dart';
import 'demo_data.dart';
import 'errors.dart';
import 'session.dart';

export 'errors.dart';

Map<String, String> _headers() {
  final headers = {'Content-Type': 'application/json'};
  if (adminSession.token != null) {
    headers['Authorization'] = 'Bearer ${adminSession.token}';
  }
  return headers;
}

dynamic _decode(http.Response response) {
  final body = response.body.isEmpty ? {} : jsonDecode(response.body);
  if (response.statusCode >= 400) {
    final message = body is Map && body['error'] != null
        ? body['error'].toString()
        : 'Xatolik yuz berdi';
    throw ApiException(message);
  }
  return body;
}

Future<dynamic> apiGet(String path) async {
  if (demoMode) return demoGet(path);
  final response = await http.get(
    Uri.parse('${apiBaseUrl()}$path'),
    headers: _headers(),
  );
  return _decode(response);
}

Future<dynamic> apiPost(String path, [Map<String, dynamic>? body]) async {
  if (demoMode) return demoPost(path, body);
  final response = await http.post(
    Uri.parse('${apiBaseUrl()}$path'),
    headers: _headers(),
    body: jsonEncode(body ?? {}),
  );
  return _decode(response);
}

Future<dynamic> apiPatch(String path, Map<String, dynamic> body) async {
  if (demoMode) return demoPatch(path, body);
  final response = await http.patch(
    Uri.parse('${apiBaseUrl()}$path'),
    headers: _headers(),
    body: jsonEncode(body),
  );
  return _decode(response);
}

Future<dynamic> apiDelete(String path) async {
  if (demoMode) return demoDelete(path);
  final response = await http.delete(
    Uri.parse('${apiBaseUrl()}$path'),
    headers: _headers(),
  );
  return _decode(response);
}

Future<void> restoreAdminSession() async {
  await adminSession.load();
  if (demoMode) {
    await adminSession.save('demo-admin', demoAdminUser);
    return;
  }
  if (adminSession.token == null) return;
  try {
    final data = await apiGet('/api/auth/me') as Map<String, dynamic>;
    adminSession.user = data['user'] as Map<String, dynamic>;
    if (!adminSession.isStaff) {
      await adminSession.clear();
    }
  } catch (_) {
    await adminSession.clear();
  }
}

Future<void> adminLogin(String email, String password) async {
  final data = await apiPost('/api/auth/login', {
    'email': email,
    'password': password,
  }) as Map<String, dynamic>;
  final user = data['user'] as Map<String, dynamic>;
  if (user['role'] != 'ADMIN' && user['role'] != 'MODERATOR') {
    throw ApiException('Faqat admin yoki moderator kira oladi');
  }
  await adminSession.save(data['token'] as String, user);
}
