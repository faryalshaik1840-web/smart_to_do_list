import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/task_provider.dart';
import '../models/task.dart';

class ListExploreScreen extends StatefulWidget {
  const ListExploreScreen({super.key});

  @override
  State<ListExploreScreen> createState() => _ListExploreScreenState();
}

class _ListExploreScreenState extends State<ListExploreScreen> {
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<TaskProvider>(context);
    final List<Task> tasks = provider.tasks;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Your Tasks'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: tasks.isEmpty
            ? const Center(child: Text('No tasks yet. Add one with the + button.'))
            : ListView.builder(
                itemCount: tasks.length,
                itemBuilder: (context, index) {
                  final task = tasks[index];
                  return Card(
                    margin: const EdgeInsets.symmetric(vertical: 8.0),
                    child: ListTile(
                      leading: Checkbox(
                        value: task.isCompleted,
                        onChanged: (_) => provider.toggleComplete(task.id),
                      ),
                      title: Text(
                        task.title,
                        style: TextStyle(
                          decoration: task.isCompleted ? TextDecoration.lineThrough : TextDecoration.none,
                        ),
                      ),
                      subtitle: task.description.isNotEmpty ? Text(task.description) : null,
                      trailing: IconButton(
                        icon: const Icon(Icons.delete),
                        onPressed: () => provider.deleteTask(task.id),
                      ),
                      onTap: () => Navigator.pushNamed(context, '/detail', arguments: task.id),
                    ),
                  );
                },
              ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.pushNamed(context, '/create'),
        child: const Icon(Icons.add),
      ),
    );
  }
}