import 'package:callp/core/apis/api_client.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

class UserService {
  Future<Map<String, dynamic>?> getCurrentUser() async {
    try {
      final response = await DioClient.dio.get('/api/auth/me');
      if (response.statusCode == 200) {
        return response.data['data']['user'];
      }
      debugPrint('Failed to fetch user: ${response.statusCode}');
      return null;
    } on DioException catch (e) {
      debugPrint('Error fetching user: ${e.response?.data ?? e.message}');
      return null;
    }
  }
}
