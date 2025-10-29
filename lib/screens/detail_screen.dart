import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/task_provider.dart';
import '../models/task.dart';

class DetailScreen extends StatelessWidget {
  Color getCategoryColor(TaskCategory category) {
    switch (category) {
      case TaskCategory.work:
        return Colors.blue.shade400;
      case TaskCategory.personal:
        return Colors.green.shade400;
      case TaskCategory.other:
        return Colors.orange.shade400;
    }
  }

  IconData getCategoryIcon(TaskCategory category) {
    switch (category) {
      case TaskCategory.work:
        return Icons.work;
      case TaskCategory.personal:
        return Icons.person;
      case TaskCategory.other:
        return Icons.star;
    }
  }

  @override
  Widget build(BuildContext context) {
    final taskId = ModalRoute.of(context)!.settings.arguments as String;
    final task = Provider.of<TaskProvider>(context).tasks.firstWhere((t) => t.id == taskId);

    return Scaffold(
      appBar: AppBar(
        title: Text('Task Details'),
        actions: [
          IconButton(
            icon: Icon(Icons.view_in_ar, color: Colors.white),
            onPressed: () => Navigator.pushNamed(context, '/ar_preview', arguments: {'title': task.title}),
          ),
          IconButton(
            icon: Icon(Icons.edit, color: Colors.white),
            onPressed: () => Navigator.pushNamed(context, '/create', arguments: task), // Pass task for editing
          ),
          IconButton(
            icon: Icon(Icons.delete, color: Colors.white),
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: Text('Delete Task'),
                  content: Text('Are you sure you want to delete this task?'),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: Text('Cancel'),
                    ),
                    TextButton(
                      onPressed: () {
                        Provider.of<TaskProvider>(context, listen: false).deleteTask(task.id);
                        Navigator.pop(context); // Close dialog
                        Navigator.pop(context); // Go back to previous screen
                      },
                      child: Text('Delete', style: TextStyle(color: Colors.red)),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.white, Colors.blue.shade50],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Card(
            elevation: 8,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: Padding(
              padding: EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(getCategoryIcon(task.category), color: getCategoryColor(task.category), size: 32),
                      SizedBox(width: 16),
                      Expanded(
                        child: Text(
                          task.title,
                          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.blue.shade800),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 16),
                  Text(
                    'Description:',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: Colors.grey.shade700),
                  ),
                  SizedBox(height: 8),
                  Text(
                    task.description.isNotEmpty ? task.description : 'No description provided.',
                    style: TextStyle(fontSize: 16, color: Colors.black87),
                  ),
                  SizedBox(height: 16),
                  if (task.reminderTime != null) ...[
                    Text(
                      'Reminder:',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: Colors.grey.shade700),
                    ),
                    SizedBox(height: 8),
                    Text(
                      '${task.reminderTime!.toLocal()}',
                      style: TextStyle(fontSize: 16, color: Colors.purple.shade700),
                    ),
                  ] else ...[
                    Text(
                      'No reminder set.',
                      style: TextStyle(fontSize: 16, color: Colors.grey.shade500),
                    ),
                  ],
                  SizedBox(height: 16),
                  Text(
                    'Category: ${task.category.toString().split('.').last.toUpperCase()}',
                    style: TextStyle(fontSize: 16, color: getCategoryColor(task.category), fontWeight: FontWeight.w600),
                  ),
                  SizedBox(height: 16),
                  Row(
                    children: [
                      Icon(
                        task.isCompleted ? Icons.check_circle : Icons.radio_button_unchecked,
                        color: task.isCompleted ? Colors.green : Colors.grey,
                      ),
                      SizedBox(width: 8),
                      Text(
                        task.isCompleted ? 'Completed' : 'Pending',
                        style: TextStyle(fontSize: 16, color: task.isCompleted ? Colors.green : Colors.grey),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}