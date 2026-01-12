
import 'package:callp/core/apis/api_client.dart';
import 'package:callp/core/apis/api_endpoints.dart';
import 'package:callp/core/apis/token_storage.dart';

class AuthService {


  Future<void> register({
    required String name,
    required String email,
    required String password,
  }) async {
    final response = await 
    DioClient.dio.post( ApiEndpoints.register,
      data: {
        'name': name, 
        'email': email, 
        'password': password},
    );
    // Save token after successful register
    final token = response.data['data']['token'] as String?;
    if (token != null) {
      await ShareStorage.saveToken(token);
    }
  }

  Future<void> login({required String email, required String password}) async {
    final response = await 
    DioClient.dio.post( ApiEndpoints.login,
      data: {'email': email, 'password': password},
    );

    // FIX: Correct token path
    final token = response.data['data']['token'] as String?;
    if (token != null) {
      await ShareStorage.saveToken(token);
    } else {
      throw Exception('Token not found in response');
    }
  }
}
