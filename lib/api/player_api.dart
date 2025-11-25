// lib/api/player_api.dart
import 'dart:convert';
import 'package:http/http.dart' as http;

class PlayerApi {
  // If using Windows desktop or Chrome: localhost works.
  // If using Android emulator: use http://10.0.2.2:8080
  static const String _baseUrl = 'http://localhost:8080';

  static Future<Map<String, dynamic>?> _post(String path) async {
    final uri = Uri.parse('$_baseUrl$path');
    try {
      final res = await http.post(uri);
      if (res.statusCode >= 200 && res.statusCode < 300) {
        if (res.body.isEmpty) return null;
        return json.decode(res.body) as Map<String, dynamic>;
      } else {
        print('Error calling $path: ${res.statusCode} ${res.body}');
      }
    } catch (e) {
      print('Exception calling $path: $e');
    }
    return null;
  }

  static Future<void> play()  async => _post('/play');
  static Future<void> pause() async => _post('/pause');
  static Future<void> resume()async => _post('/resume');
  static Future<void> next()  async => _post('/next');
  static Future<void> prev()  async => _post('/prev');
  static Future<void> stop()  async => _post('/stop');
}
