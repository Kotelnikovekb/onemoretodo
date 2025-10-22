import '../../../../core/network/http_client.dart';
import '../../domain/todo_model/todo_model.dart';
import '../../domain/todo_pagination_model.dart';

class TodoDataSource {
  final _http = HttpClient.instance;

  Future<TodoPaginationModel<TodoModel>> fetchTasks({
    int? limit = 30,
    int? skip = 10,
  }) async {
    final res = await _http.get(
      '/todos',
      queryParameters: {'limit': limit, 'skip': skip},
    );
    return TodoPaginationModel.fromJson(
      res.data,
      (json) => TodoModel.fromJson(json),
    );
  }

  Future<TodoModel> createTodo(String text) async {
    final res = await _http.post(
      '/todos/add',
      data: {'todo': text, 'completed': false, 'userId': 5},
    );
    return TodoModel.fromJson(res.data);
  }

  Future<TodoModel> updateTodo(TodoModel todo) async {
    final res = await _http.put('/todos/${todo.id}', data: {
      ...todo.toJson()..remove('id')
    });
    return TodoModel.fromJson(res.data);
  }
}
