import 'package:onemoretodo/core/sugar/pagination_x_controller.dart';

import '../../data/datasources/todo_datasource.dart';
import '../../domain/todo_model/todo_model.dart';
import '../../domain/todo_pagination_model.dart';

class TaskListXController
    extends
        PaginationControllerWithModel<
          TodoModel,
          TodoPaginationModel<TodoModel>
        > {
  final TodoDataSource dataSource;

  TaskListXController({required this.dataSource});

  @override
  Future<TodoPaginationModel<TodoModel>> fetchApi({
    required int page,
    required int limit,
    Map<String, dynamic>? queryParams,
  }) async {
    print('start $page $limit');
    final res = await dataSource.fetchTasks(
      limit: limit,
      skip: (page - 1) * limit,
    );
    print('${res.items.length}');

    return res;
  }

  Future updateTask(TodoModel todo) async {
    try {
      final res = await dataSource.updateTodo(todo);
      updateItemBy<int>(res.id, (t) => t.id, res);
    } catch (e, s) {
      print(e);
    }
  }

  Future createTask({required String text}) async {
    try {
      final res = await dataSource.createTodo(text);
      insertItem(res);
    } catch (e, s) {}
  }
}
