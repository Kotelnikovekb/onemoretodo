import 'package:flutter/material.dart';

import '../../domain/todo_model/todo_model.dart';

class TaskTile extends StatelessWidget {
  final TodoModel todo;
  final ValueChanged<bool?> onCompleted;

  const TaskTile({super.key, required this.todo, required this.onCompleted});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 8,
              offset: Offset(0, 4),
            ),
          ],
          color: Colors.white,
          borderRadius: BorderRadius.all(Radius.circular(15)),
        ),
        padding: EdgeInsets.all(16),
        child: Row(
          children: [
            Checkbox(value: todo.completed, onChanged: onCompleted),
            Expanded(child: Text(todo.todo)),
          ],
        ),
      ),
    );
  }
}
