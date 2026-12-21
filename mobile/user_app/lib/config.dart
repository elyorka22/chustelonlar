import 'package:shared_preferences/shared_preferences.dart';

const String appName = "Chust E'lon";
const double mapLat = 41.0033;
const double mapLng = 71.2370;

bool demoMode = true;
String currentApiBaseUrl = '';

String defaultApiBaseUrl() {
  const fromEnv = String.fromEnvironment('API_BASE_URL');
  return fromEnv;
}

String apiBaseUrl() {
  return currentApiBaseUrl;
}

Future<void> loadApiConfig() async {
  const fromEnv = String.fromEnvironment('API_BASE_URL');
  if (fromEnv.isNotEmpty) {
    demoMode = false;
    currentApiBaseUrl = fromEnv;
    return;
  }

  final prefs = await SharedPreferences.getInstance();
  final saved = prefs.getString('api_base_url');
  if (saved != null && saved.trim().isNotEmpty) {
    demoMode = false;
    currentApiBaseUrl = saved.trim();
    return;
  }

  demoMode = true;
  currentApiBaseUrl = '';
}

Future<void> saveApiBaseUrl(String url) async {
  final cleaned = url.trim().replaceAll(RegExp(r'/$'), '');
  final prefs = await SharedPreferences.getInstance();
  if (cleaned.isEmpty) {
    demoMode = true;
    currentApiBaseUrl = '';
    await prefs.remove('api_base_url');
    return;
  }
  demoMode = false;
  currentApiBaseUrl = cleaned;
  await prefs.setString('api_base_url', cleaned);
}
