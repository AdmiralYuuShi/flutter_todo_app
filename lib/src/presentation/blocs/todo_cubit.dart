import 'package:hydrated_bloc/hydrated_bloc.dart';

import '../../data/model/todo_item.dart';

class TodoCubit extends HydratedCubit<ListOfTodo> {
  TodoCubit() : super(ListOfTodo(list: []));

  void create(TodoItem item) => emit(state.copyWith(list: [...state.list, item]));
  void update(String id, TodoItem item) => emit(state.copyWith(list: [...state.list.where((e) => e.id != id), item]));
  void delete(String id) => emit(state.copyWith(list: state.list.where((e) => e.id != id).toList()));

  @override
  ListOfTodo fromJson(Map<String, dynamic> json) {
    return ListOfTodo.fromMap(json);
  }

  @override
  Map<String, dynamic> toJson(ListOfTodo state) {
    print('ToJson ${state.list.length}');
    return state.toMap();
  }
}
