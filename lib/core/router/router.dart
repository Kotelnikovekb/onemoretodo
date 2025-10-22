import 'package:get/get.dart';

import '../../features/intro/presentation/pages/intro_page.dart';
import '../../features/tasks/presentation/pages/task_list_page.dart';
import 'bindings/bindings.dart';

class ProjectRouter {
  static String MAIN = '/todo';
  static String INTRO = '/';
  static String AUTH = '/auth';
  static String DETAIL = '/todo/:id';
  static List<GetPage> pages = [
    GetPage(name: INTRO, page: () => IntroScreen()),
    GetPage(name: MAIN, page: () => TaskListPage(), binding: TodoListBinding()),
  ];
}
