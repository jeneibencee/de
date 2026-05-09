import 'package:dio/dio.dart';
import '../models/models.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ApiService {
  final Dio _dio = Dio(BaseOptions(
    // Localhost on Windows web/desktop or Android emulator
    baseUrl: kIsWeb ? 'http://127.0.0.1:3000/api' : 'http://10.0.2.2:3000/api',
    connectTimeout: const Duration(seconds: 5),
    receiveTimeout: const Duration(seconds: 3),
  ));

  ApiService() {
    _dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) async {
        final prefs = await SharedPreferences.getInstance();
        final token = prefs.getString('auth_token');
        if (token != null) {
          options.headers['Authorization'] = 'Bearer $token';
        }
        return handler.next(options);
      },
    ));
  }

  // --- Auth ---
  Future<Map<String, dynamic>> login(String email, String password) async {
    try {
      final response = await _dio.post('/auth/login', data: {
        'email': email,
        'password': password,
      });
      return response.data;
    } catch (e) {
      if (e is DioException && e.response != null) {
        throw Exception(e.response?.data['error'] ?? 'Login failed');
      }
      throw Exception('Login failed: $e');
    }
  }

  Future<Map<String, dynamic>> register(String username, String email, String password) async {
    try {
      final response = await _dio.post('/auth/register', data: {
        'username': username,
        'email': email,
        'password': password,
      });
      return response.data;
    } catch (e) {
      if (e is DioException && e.response != null) {
        throw Exception(e.response?.data['error'] ?? 'Registration failed');
      }
      throw Exception('Registration failed: $e');
    }
  }

  // --- Routes ---
  Future<List<RouteModel>> getRoutes() async {
    try {
      final response = await _dio.get('/routes');
      final data = response.data as List;
      return data.map((json) => RouteModel.fromJson(json)).toList();
    } catch (e) {
      throw Exception('Failed to load routes: $e');
    }
  }

  Future<void> createRoute({required String routeNumber, required String type, required String description}) async {
    try {
      await _dio.post('/routes', data: {
        'routeNumber': routeNumber,
        'type': type,
        'description': description,
      });
    } catch (e) {
      throw Exception('Failed to create route: $e');
    }
  }

  Future<void> deleteRoute(int id) async {
    try {
      await _dio.delete('/routes/$id');
    } catch (e) {
      throw Exception('Failed to delete route: $e');
    }
  }

  // --- Reviews ---
  Future<List<Review>> getReviews(int routeId) async {
    try {
      final response = await _dio.get('/reviews', queryParameters: {'routeId': routeId});
      final data = response.data as List;
      return data.map((json) => Review.fromJson(json)).toList();
    } catch (e) {
      throw Exception('Failed to load reviews: $e');
    }
  }

  Future<void> createReview({required int routeId, required int rating, required String comment}) async {
    try {
      await _dio.post('/reviews', data: {
        'route_id': routeId,
        'rating': rating,
        'comment': comment,
        'user_id': 1 // Dummy user ID for demonstration
      });
    } catch (e) {
      throw Exception('Failed to create review: $e');
    }
  }

  Future<void> updateReview({required int id, required int rating, required String comment}) async {
    try {
      await _dio.put('/reviews/$id', data: {
        'rating': rating,
        'comment': comment,
      });
    } catch (e) {
      throw Exception('Failed to update review: $e');
    }
  }

  Future<void> deleteReview(int id) async {
    try {
      await _dio.delete('/reviews/$id');
    } catch (e) {
      throw Exception('Failed to delete review: $e');
    }
  }
}
