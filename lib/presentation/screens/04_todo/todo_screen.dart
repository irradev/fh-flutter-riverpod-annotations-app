import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../providers/todos_providers.dart';

class TodoScreen extends StatelessWidget {
  const TodoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('State Provider + Providers')),
      body: const _TodoView(),
      floatingActionButton: const _FloatButton(),
    );
  }
}

class _FloatButton extends ConsumerWidget {
  const _FloatButton();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return FloatingActionButton(
      child: const Icon(Icons.add),
      onPressed: () {
        ref.read(todoListProvider.notifier).addTodo();
      },
    );
  }
}

class _TodoView extends StatelessWidget {
  const _TodoView();

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        ListTile(
          title: Text('Listado de invitados'),
          subtitle: Text('Estas son las personas a invitar a la fiesta'),
        ),

        _FilterButtons(),
        SizedBox(height: 5),

        /// Listado de personas a invitar
        _TodoList(),
      ],
    );
  }
}

class _TodoList extends ConsumerWidget {
  const _TodoList();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final todos = ref.watch(filteredTodoListProvider);
    return Expanded(
      child: ListView.builder(
        itemCount: todos.length,
        itemBuilder: (context, index) {
          final todo = todos[index];
          return SwitchListTile(
            title: Text(todo.description),
            value: todo.done,
            onChanged: (value) {
              ref.read(todoListProvider.notifier).toggleTodo(todo.id);
            },
          );
        },
      ),
    );
  }
}

class _FilterButtons extends ConsumerWidget {
  const _FilterButtons();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final filter = ref.watch(todoCurrentFilterProvider);
    return SegmentedButton(
      segments: const [
        ButtonSegment(value: FilterType.all, icon: Text('Todos')),
        ButtonSegment(value: FilterType.completed, icon: Text('Invitados')),
        ButtonSegment(value: FilterType.pending, icon: Text('No invitados')),
      ],
      selected: <FilterType>{filter},
      onSelectionChanged: (value) {
        ref.read(todoCurrentFilterProvider.notifier).setFilter(value.first);
      },
    );
  }
}
