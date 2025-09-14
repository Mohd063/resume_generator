// lib/services/api_service.dart
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/resume_model.dart';

class ApiService {
  // Example: https://expressjs-api-resume-random.onrender.com/resume?name=YourName
  static const String baseUrl = 'https://expressjs-api-resume-random.onrender.com';

  Future<ResumeModel> fetchResume(String name) async {
    final uri = Uri.parse('$baseUrl/resume?name=${Uri.encodeComponent(name)}');
    final res = await http.get(uri).timeout(const Duration(seconds: 15));
    if (res.statusCode == 200) {
      final jsonBody = json.decode(res.body);
      // Some APIs wrap result under 'data' or similar; handle common patterns:
      Map<String, dynamic> map;
      if (jsonBody is Map<String, dynamic>) {
        map = jsonBody;
        if (map.containsKey('data') && map['data'] is Map) {
          map = Map<String, dynamic>.from(map['data']);
        }
      } else {
        map = {};
      }
      return ResumeModel.fromJson(map);
    } else {
      throw Exception('Failed to fetch resume: ${res.statusCode}');
    }
  }
}