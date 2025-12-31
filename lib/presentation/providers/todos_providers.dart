import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:uuid/uuid.dart';

import '../../config/config.dart';
import '../../domain/domain.dart';

part 'todos_providers.g.dart';

const uuid = Uuid();

enum FilterType { all, completed, pending }

@riverpod
class TodoCurrentFilter extends _$TodoCurrentFilter {
  @override
  FilterType build() {
    return FilterType.all;
  }

  void setFilter(FilterType filter) {
    state = filter;
  }
}

@riverpod
class TodoList extends _$TodoList {
  @override
  List<Todo> build() {
    return [
      Todo(
        id: uuid.v4(),
        description: RandomGenerator.getRandomName(),
        completedAt: null,
      ),
      Todo(
        id: uuid.v4(),
        description: RandomGenerator.getRandomName(),
        completedAt: DateTime.now(),
      ),
      Todo(
        id: uuid.v4(),
        description: RandomGenerator.getRandomName(),
        completedAt: null,
      ),
    ];
  }

  void addTodo() {
    state = [
      ...state,
      Todo(
        id: uuid.v4(),
        description: RandomGenerator.getRandomName(),
        completedAt: null,
      ),
    ];
  }

  void toggleTodo(String id) {
    state = state.map((todo) {
      if (todo.id == id) {
        return todo.copyWith(completedAt: todo.done ? null : DateTime.now());
      }
      return todo;
    }).toList();
  }
}

@riverpod
List<Todo> filteredTodoList(Ref ref) {
  final filter = ref.watch(todoCurrentFilterProvider);
  final todos = ref.watch(todoListProvider);
  if (filter == FilterType.all) {
    return todos;
  } else if (filter == FilterType.completed) {
    return todos.where((todo) => todo.done).toList();
  } else {
    return todos.where((todo) => !todo.done).toList();
  }
}
