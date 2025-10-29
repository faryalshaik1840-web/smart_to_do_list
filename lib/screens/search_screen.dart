import 'package:flutter/material.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  // Sample tasks data
  final List<Map<String, dynamic>> allTasks = [
    {
      'title': 'Complete project proposal',
      'description': 'Draft and finalize the Q1 project proposal.',
      'isCompleted': false,
    },
    {
      'title': 'Buy groceries',
      'description': 'Pick up milk, bread, and vegetables.',
      'isCompleted': true,
    },
    {
      'title': 'Schedule team meeting',
      'description': 'Set up a meeting for next week with the team.',
      'isCompleted': false,
    },
    {
      'title': 'Exercise',
      'description': 'Go for a 30-minute run in the park.',
      'isCompleted': false,
    },
    {
      'title': 'Read a book',
      'description': 'Finish reading "Flutter in Action".',
      'isCompleted': true,
    },
  ];

  List<Map<String, dynamic>> filteredTasks = [];
  TextEditingController searchController = TextEditingController();
  final FocusNode _searchFocusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    filteredTasks = allTasks; // Initially show all tasks
    searchController.addListener(_filterTasks);
  }

  void _filterTasks() {
    String query = searchController.text.toLowerCase();
    setState(() {
      filteredTasks = allTasks.where((task) {
        return task['title'].toLowerCase().contains(query) ||
               task['description'].toLowerCase().contains(query);
      }).toList();
    });
  }

  @override
  void dispose() {
    searchController.dispose();
    _searchFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Search Tasks'),
        leading: IconButton(
          icon: const Icon(Icons.search), // Icon to indicate search
          onPressed: () {
            // Focus the search field when tapped
            _searchFocusNode.requestFocus();
          },
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              focusNode: _searchFocusNode,
              controller: searchController,
              decoration: const InputDecoration(
                labelText: 'Search tasks...',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.search),
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: filteredTasks.isEmpty
                  ? const Center(child: Text('No tasks found.'))
                  : ListView.builder(
                      itemCount: filteredTasks.length,
                      itemBuilder: (context, index) {
                        final task = filteredTasks[index];
                        return Card(
                          margin: const EdgeInsets.symmetric(vertical: 8.0),
                          child: ListTile(
                            leading: Checkbox(
                              value: task['isCompleted'],
                              onChanged: (bool? value) {
                                setState(() {
                                  task['isCompleted'] = value ?? false;
                                });
                              },
                            ),
                            title: Text(
                              task['title'],
                              style: TextStyle(
                                decoration: task['isCompleted']
                                    ? TextDecoration.lineThrough
                                    : TextDecoration.none,
                              ),
                            ),
                            subtitle: Text(task['description']),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}