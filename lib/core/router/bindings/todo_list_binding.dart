import 'package:get/get.dart';

import '../../../features/tasks/data/datasources/todo_datasource.dart';
import '../../../features/tasks/presentation/controllers/task_list_x_controller.dart';

class TodoListBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<TaskListXController>(
      () => TaskListXController(dataSource: TodoDataSource()),
    );
  }
}
