import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_todo/src/data/model/todo_item.dart';

import '../blocs/todo_cubit.dart';

class TaskFormDialog {
  static Future<void> show(BuildContext context, {TodoItem? item, required Function(TodoItem) onSave}) {
    return showModalBottomSheet(
      context: context,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
      builder: (context) {
        return Container(
          padding: EdgeInsets.all(16),
          constraints: BoxConstraints(maxHeight: 600),
          child: TaskFormWidget(dialogContext: context, item: item, onSave: onSave),
        );
      },
    );
  }
}

class TaskFormWidget extends StatefulWidget {
  final Function(TodoItem) onSave;
  final BuildContext dialogContext;
  final TodoItem? item;

  const TaskFormWidget({super.key, required this.dialogContext, this.item, required this.onSave});

  @override
  State<TaskFormWidget> createState() => _TaskFormWidgetState();
}

class _TaskFormWidgetState extends State<TaskFormWidget> {
  TextEditingController taskTextController = TextEditingController();

  @override
  void initState() {
    if (widget.item != null) {
      taskTextController.text = widget.item!.task;
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        children: [
          Text('Do Something : '),
          SizedBox(height: 16),
          TextField(controller: taskTextController, maxLines: 4),
          SizedBox(height: 16),
          ElevatedButton(
            onPressed: () {
              DateTime now = DateTime.now();
              widget.onSave(
                widget.item?.copyWith(task: taskTextController.text, updatedAt: now) ??
                    TodoItem(
                      id: now.millisecondsSinceEpoch.toString(),
                      task: taskTextController.text,
                      isDone: false,
                      isUrgent: false,
                      createdAt: now,
                      updatedAt: now,
                      deadline: null,
                    ),
              );
              Navigator.of(context).pop();
            },
            child: Text('Save'),
          ),
        ],
      ),
    );
  }
}
