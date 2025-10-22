import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/widgets/gradient_dots_background.dart';
import '../../../../core/widgets/paginated_list_view.dart';
import '../controllers/task_list_x_controller.dart';
import '../widgets/add_task_sheet.dart';
import '../widgets/task_tile.dart';

class TaskListPage extends GetView<TaskListXController> {
  const TaskListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Get.bottomSheet(
            const AddTaskSheet(),
            backgroundColor: Theme.of(context).cardColor,
            isScrollControlled: true
          );
        },
        child: Icon(Icons.add),
      ),
      body: SoftBlobsBackdrop(
        child: controller.obx((state) {
          if (state == null) {
            return Container(child: Text('error'));
          }
          return Container(
            child: Stack(
              children: [
                PaginatedListView(
                  itemBuilder: (BuildContext context, int index) {
                    final item = state.items[index];
                    return TaskTile(
                      todo: item,
                      onCompleted: (v) {
                        controller.updateTask(
                          item.copyWith(completed: v ?? false),
                        );
                      },
                    );
                  },
                  onRefresh: controller.fetchFirst,
                  onLoadMore: () => controller.fetch(),
                  itemCount: state.items.length,
                  separatorBuilder: (BuildContext context, int index) =>
                      SizedBox(height: 10),
                  hasMore: state.canLoadMore,
                ),

                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  height: 70,
                  child: IgnorePointer(
                    ignoring: true,
                    child: ClipRect(
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.transparent,
                              Colors.black.withOpacity(0.15),
                              Colors.black.withOpacity(0.4),
                            ],
                            stops: [0.0, 0.4, 1.0],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }
}
