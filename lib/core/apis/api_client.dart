import 'package:callp/core/apis/api_endpoints.dart';
import 'package:callp/core/apis/token_storage.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

class DioClient {
  static Dio? _dio;

  static Dio get dio {
    _dio ??= _createDio();
    return _dio!;
  }

  static Dio _createDio() {
    final dio = Dio(
      BaseOptions(
        baseUrl: ApiEndpoints.baseUrl,
        connectTimeout: const Duration(seconds: 20),
        receiveTimeout: const Duration(seconds: 20),
        headers: {'Content-Type': 'application/json'},
      ),
    );
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          try {
            final token = await ShareStorage.getToken();
            if (token != null) {
              options.headers['Authorization'] = 'Bearer $token';
              debugPrint('Token added to request headers');
            } else {
              debugPrint('No token found in storage');
            }
          } catch (e) {
            debugPrint('Error reading token: $e');
          }
          handler.next(options);
        },
        onError: (DioException e, handler) {
          debugPrint('Dio Error: ${e.message}');
          handler.next(e);
        },
        onResponse: (response, handler) {
          debugPrint('API Response: ${response.statusCode}');
          handler.next(response);
        },
      ),
    );
    return dio;
  }
}
