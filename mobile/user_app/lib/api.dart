import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';

import 'config.dart';
import 'demo_data.dart';
import 'errors.dart';
import 'models.dart';
import 'session.dart';

export 'errors.dart';

Map<String, String> _headers({bool json = true}) {
  final headers = <String, String>{};
  if (json) {
    headers['Content-Type'] = 'application/json';
  }
  if (session.token != null) {
    headers['Authorization'] = 'Bearer ${session.token}';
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

Future<void> restoreSession() async {
  await session.load();
  if (session.token == null) {
    return;
  }
  try {
    final data = await apiGet('/api/auth/me') as Map<String, dynamic>;
    session.user = UserProfile.fromJson(data['user'] as Map<String, dynamic>);
  } catch (_) {
    await session.clear();
  }
}

Future<UserProfile> login(String email, String password) async {
  final data = await apiPost('/api/auth/login', {
    'email': email,
    'password': password,
  }) as Map<String, dynamic>;
  final user = UserProfile.fromJson(data['user'] as Map<String, dynamic>);
  await session.save(data['token'] as String, user);
  return user;
}

Future<UserProfile> register(String name, String email, String password) async {
  final data = await apiPost('/api/auth/register', {
    'name': name,
    'email': email,
    'password': password,
  }) as Map<String, dynamic>;
  final user = UserProfile.fromJson(data['user'] as Map<String, dynamic>);
  await session.save(data['token'] as String, user);
  return user;
}

Future<List<CategoryItem>> fetchCategories() async {
  final data = await apiGet('/api/categories') as List<dynamic>;
  return data
      .map((item) => CategoryItem.fromJson(item as Map<String, dynamic>))
      .toList();
}

Future<List<AdItem>> fetchAds({
  String search = '',
  String category = '',
  String district = '',
  String sort = 'newest',
}) async {
  final query = <String, String>{
    'limit': '40',
    'sort': sort,
  };
  if (search.isNotEmpty) query['search'] = search;
  if (category.isNotEmpty) query['category'] = category;
  if (district.isNotEmpty) query['district'] = district;
  if (demoMode) {
    final data = demoGet(
      Uri(path: '/api/ads', queryParameters: query).toString(),
    ) as Map<String, dynamic>;
    final list = data['data'] as List<dynamic>;
    return list
        .map((item) => AdItem.fromJson(item as Map<String, dynamic>))
        .toList();
  }
  final uri = Uri.parse('${apiBaseUrl()}/api/ads').replace(queryParameters: query);
  final response = await http.get(uri, headers: _headers());
  final data = _decode(response) as Map<String, dynamic>;
  final list = data['data'] as List<dynamic>;
  return list.map((item) => AdItem.fromJson(item as Map<String, dynamic>)).toList();
}

Future<Map<String, dynamic>> fetchAdDetail(String id) async {
  return await apiGet('/api/ads/$id') as Map<String, dynamic>;
}

Future<List<Map<String, dynamic>>> fetchAdMap() async {
  final data = await apiGet('/api/ads/map') as List<dynamic>;
  return data.cast<Map<String, dynamic>>();
}

Future<List<ChegirmaItem>> fetchChegirmalar({String category = ''}) async {
  final path = category.isEmpty
      ? '/api/chegirmalar'
      : '/api/chegirmalar?category=$category';
  final data = await apiGet(path) as List<dynamic>;
  return data
      .map((item) => ChegirmaItem.fromJson(item as Map<String, dynamic>))
      .toList();
}

Future<ChegirmaItem> fetchChegirma(String id) async {
  final data = await apiGet('/api/chegirmalar/$id') as Map<String, dynamic>;
  return ChegirmaItem.fromJson(data);
}

Future<List<Map<String, dynamic>>> uploadImages(List<XFile> files) async {
  if (demoMode) return demoUploadImages(files.length);
  final request = http.MultipartRequest(
    'POST',
    Uri.parse('${apiBaseUrl()}/api/upload'),
  );
  if (session.token != null) {
    request.headers['Authorization'] = 'Bearer ${session.token}';
  }
  for (final file in files) {
    final bytes = await file.readAsBytes();
    request.files.add(
      http.MultipartFile.fromBytes('images', bytes, filename: file.name),
    );
  }
  final streamed = await request.send();
  final response = await http.Response.fromStream(streamed);
  final data = _decode(response) as Map<String, dynamic>;
  final images = data['images'] as List<dynamic>;
  return images.cast<Map<String, dynamic>>();
}
