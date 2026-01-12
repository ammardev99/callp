import 'package:callp/core/apis/api_client.dart';
import 'package:callp/core/apis/api_endpoints.dart';

class TodoService {
  Future<void> createTodo({
    required String title,
    required String description,
    required String status,
  }) async {
    await DioClient.dio.post(
      ApiEndpoints.todos,
      data: {'title': title, 'description': description, 'status': status},
    );
  }

  Future<void> updateStatus({
    required String todoId,
    required String status,
  }) async {
    await DioClient.dio.put(
      '${ApiEndpoints.todos}/$todoId/status',
      data: {'status': status},
    );
  }
}
