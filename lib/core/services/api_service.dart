import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

class ApiService {
  late final Dio _dio;

  // Use 10.0.2.2 for Android Emulator, localhost for iOS/Web, or machine IP for physical device
  // Assuming Android Emulator for now based on typical Flutter workflow
  // static const String _baseUrl = 'http://10.0.2.2:8000/api'; 
  // For Windows loopback targeting localhost often works better if running both on Windows
  static const String _baseUrl = 'http://127.0.0.1:8000/api';

  ApiService() {
    _dio = Dio(BaseOptions(
      baseUrl: _baseUrl,
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
    ));

    if (kDebugMode) {
      _dio.interceptors.add(LogInterceptor(
        requestBody: true,
        responseBody: true,
      ));
    }
  }

  // --- Chatbot ---

  Future<Map<String, dynamic>> chat(String query, {String sessionId = 'default'}) async {
    try {
      final response = await _dio.post('/chatbot/query', data: {
        'query': query,
        'session_id': sessionId,
        'language': 'en', 
      });

      if (response.data['success'] == true) {
        return response.data; // Expected: {response: "...", recommendations: [], context: {}}
      } else {
        throw Exception('API Error: ${response.data}');
      }
    } catch (e) {
      debugPrint('Chat Error: $e');
      rethrow;
    }
  }

  // --- Analytics ---

  Future<Map<String, dynamic>> getLiveAnalytics() async {
    try {
      final response = await _dio.get('/analytics/live');
      if (response.data['success'] == true) {
        return response.data['data']; // Expected: {total_visitors: 123, current_occupancy: 45, ...}
      } else {
        throw Exception('API Error: ${response.data}');
      }
    } catch (e) {
      debugPrint('Live Analytics Error: $e');
      rethrow;
    }
  }

  Future<List<dynamic>> getSectionAnalytics() async {
    try {
      final response = await _dio.get('/analytics/sections');
      if (response.data['success'] == true) {
        return response.data['data']; // Expected: [{section: "...", visitors: 10}, ...]
      } else {
        throw Exception('API Error: ${response.data}');
      }
    } catch (e) {
      debugPrint('Section Analytics Error: $e');
      rethrow;
    }
  }
  
  // Health check
  Future<bool> checkConnection() async {
    try {
      // Accessing root health which might be at http://127.0.0.1:8000/health (not /api/health)
      // Since baseUrl has /api, we might need to adjust or add a redundant /api/health endpoint or just try one of the others
      var response = await _dio.get('/analytics/live'); 
      return response.statusCode == 200;
    } catch (e) {
      return false;
    }
  }
}
