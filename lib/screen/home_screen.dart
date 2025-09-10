import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/todo_providers.dart';
import '../widget/todo_item.dart';
import 'add_task_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final todos = context.watch<TodoProvider>().todos; 

    return Scaffold(
      appBar: AppBar(title: const Text('Mini To-do')),
      body: todos.isEmpty
          ? const Center(child: Text("Belum ada tugas"))
          : ListView.builder(
              itemCount: todos.length,
              itemBuilder: (ctx, i) => TodoItem(todo: todos[i]),
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddTaskScreen()),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
