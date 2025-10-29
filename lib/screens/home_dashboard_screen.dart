import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/task_provider.dart';
import '../models/task.dart';
import 'list_explore_screen.dart';
import 'search_screen.dart';
import 'profile_screen.dart';

class HomeDashboardScreen extends StatefulWidget {
  const HomeDashboardScreen({super.key});

  @override
  State<HomeDashboardScreen> createState() => _HomeDashboardScreenState();
}

class _HomeDashboardScreenState extends State<HomeDashboardScreen> {
  int _selectedIndex = 0;

  static final List<Widget> _screens = [
    const DashboardContent(),
    const ListExploreScreen(),
    const SearchScreen(),
    const ProfileScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() => _selectedIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: const [
            Icon(Icons.checklist, color: Colors.white),
            SizedBox(width: 8),
            Text('Smart To-Do List'),
          ],
        ),
        actions: [
          IconButton(icon: const Icon(Icons.settings), onPressed: () => Navigator.pushNamed(context, '/settings')),
          IconButton(icon: const Icon(Icons.help), onPressed: () => Navigator.pushNamed(context, '/help')),
        ],
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.blue.shade50, Colors.purple.shade50],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: _screens[_selectedIndex],
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home, color: Colors.blue), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.list, color: Colors.green), label: 'Tasks'),
          BottomNavigationBarItem(icon: Icon(Icons.search, color: Colors.orange), label: 'Search'),
          BottomNavigationBarItem(icon: Icon(Icons.person, color: Colors.purple), label: 'Profile'),
        ],
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        selectedItemColor: Colors.blue.shade700,
        unselectedItemColor: Colors.grey,
        backgroundColor: Colors.white,
        elevation: 8,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.pushNamed(context, '/create'),
        tooltip: 'Add Task',
        child: const Icon(Icons.add),
      ),
    );
  }
}

class DashboardContent extends StatelessWidget {
  const DashboardContent({super.key});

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

  @override
  Widget build(BuildContext context) {
    final tasks = Provider.of<TaskProvider>(context).tasks;

    if (tasks.isEmpty) {
      return const Center(child: Text('No tasks yet.'));
    }

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: ListView.builder(
        itemCount: tasks.length,
        itemBuilder: (context, index) {
          final task = tasks[index];
          return Card(
            margin: const EdgeInsets.symmetric(vertical: 8),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: getCategoryColor(task.category),
                child: Icon(task.isCompleted ? Icons.check : Icons.task, color: Colors.white),
              ),
              title: Text(task.title),
              subtitle: task.description.isNotEmpty ? Text(task.description) : null,
              trailing: Checkbox(
                value: task.isCompleted,
                onChanged: (_) => Provider.of<TaskProvider>(context, listen: false).toggleComplete(task.id),
              ),
            ),
          );
        },
      ),
    );
  }
}