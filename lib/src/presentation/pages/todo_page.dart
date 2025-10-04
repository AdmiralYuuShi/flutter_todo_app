import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_todo/src/data/model/todo_item.dart';

import '../blocs/todo_cubit.dart';
import '../widgets/task_form_widget.dart';

class TodoPage extends StatefulWidget {
  const TodoPage({super.key, required this.title});

  final String title;

  @override
  State<TodoPage> createState() => _TodoPageState();
}

class _TodoPageState extends State<TodoPage> {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TodoCubit, ListOfTodo>(
      builder: (context, state) {
        print('STATE : ${state.list.length}');

        List<TodoItem> items = state.list.toList();

        items.sort((a, b) => a.createdAt.compareTo(b.createdAt));

        return Scaffold(
          appBar: AppBar(backgroundColor: Theme.of(context).colorScheme.inversePrimary, title: Text(widget.title)),
          body: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                Expanded(
                  child: ListView.separated(
                    itemCount: items.length,
                    physics: BouncingScrollPhysics(),
                    separatorBuilder: (context, index) => Divider(),
                    itemBuilder: (context, index) {
                      return ListTile(
                        leading: Checkbox(
                          value: items[index].isDone,
                          onChanged: (val) {
                            context.read<TodoCubit>().update(items[index].id, items[index].copyWith(isDone: val));
                          },
                        ),
                        title: Text(items[index].task),
                        subtitle: Text('Created At: ${items[index].createdAt}'),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              onPressed: () async {
                                await TaskFormDialog.show(
                                  context,
                                  item: items[index],
                                  onSave: (val) {
                                    context.read<TodoCubit>().update(val.id, val);
                                  },
                                );
                              },
                              icon: Icon(Icons.edit, color: Colors.blue),
                            ),
                            IconButton(
                              onPressed: () {
                                context.read<TodoCubit>().delete(items[index].id);
                              },
                              icon: Icon(Icons.delete, color: Colors.red),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
          floatingActionButton: FloatingActionButton(
            onPressed: () async {
              await TaskFormDialog.show(
                context,
                onSave: (val) {
                  context.read<TodoCubit>().update(val.id, val);
                },
              );
            },
            tooltip: 'Increment',
            child: const Icon(Icons.add),
          ),
        );
      },
    );
  }
}
