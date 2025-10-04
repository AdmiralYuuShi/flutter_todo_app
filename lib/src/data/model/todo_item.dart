import 'package:equatable/equatable.dart';

class ListOfTodo extends Equatable {
  final List<TodoItem> list;

  const ListOfTodo({required this.list});

  factory ListOfTodo.fromMap(Map<String, dynamic> map) =>
      ListOfTodo(list: map['list'] == null ? [] : List<TodoItem>.from(map['list'].map((x) => TodoItem.fromMap(x))));

  Map<String, dynamic> toMap() => {'list': list.map((e) => e.toMap()).toList()};

  ListOfTodo copyWith({List<TodoItem>? list}) {
    return ListOfTodo(list: list ?? this.list);
  }

  @override
  List<Object?> get props => [list];
}

class TodoItem extends Equatable {
  final String id;
  final String task;
  final bool isDone;
  final bool isUrgent;
  final DateTime? deadline;
  final DateTime createdAt;
  final DateTime updatedAt;

  const TodoItem({
    required this.id,
    required this.task,
    required this.isDone,
    required this.isUrgent,
    required this.createdAt,
    required this.updatedAt,
    required this.deadline,
  });

  factory TodoItem.fromMap(Map<String, dynamic> map) => TodoItem(
    id: map['id'],
    task: map['task'],
    isDone: map['isDone'],
    isUrgent: map['isUrgent'],
    createdAt: DateTime.parse(map['createdAt']),
    updatedAt: DateTime.parse(map['updatedAt']),
    deadline: map['deadline'] == null ? null : DateTime.parse(map['deadline']),
  );

  Map<String, dynamic> toMap() => {
    'id': id,
    'task': task,
    'isDone': isDone,
    'isUrgent': isUrgent,
    'createdAt': createdAt.toIso8601String(),
    'updatedAt': updatedAt.toIso8601String(),
    'deadline': deadline?.toIso8601String(),
  };

  TodoItem copyWith({
    String? id,
    String? task,
    bool? isDone,
    bool? isUrgent,
    DateTime? deadline,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return TodoItem(
      id: id ?? this.id,
      task: task ?? this.task,
      isDone: isDone ?? this.isDone,
      isUrgent: isUrgent ?? this.isUrgent,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deadline: deadline ?? this.deadline,
    );
  }

  @override
  List<Object?> get props => [id, task, isDone, isUrgent, createdAt, updatedAt, deadline];
}
