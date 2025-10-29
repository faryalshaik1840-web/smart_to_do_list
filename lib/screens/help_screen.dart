import 'package:flutter/material.dart';

class HelpScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Help & FAQ'),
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
          child: ListView(
            children: [
              Card(
                elevation: 6,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.help_outline, color: Colors.blue.shade700, size: 32),
                          SizedBox(width: 16),
                          Text(
                            'Smart To-Do List Help',
                            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.blue.shade800),
                          ),
                        ],
                      ),
                      SizedBox(height: 16),
                      Text(
                        'Welcome to Smart To-Do List! Here\'s how to get started:',
                        style: TextStyle(fontSize: 16, color: Colors.black87),
                      ),
                      SizedBox(height: 16),
                      _buildFAQItem(
                        icon: Icons.login,
                        question: 'How do I log in?',
                        answer: 'Enter a valid email and password on the login screen. For demo purposes, any email with "@" and a non-empty password works.',
                      ),
                      _buildFAQItem(
                        icon: Icons.add,
                        question: 'How do I add a new task?',
                        answer: 'Tap the "+" button on the home screen to create a task. Fill in the title, description, category, and optional reminder.',
                      ),
                      _buildFAQItem(
                        icon: Icons.checklist,
                        question: 'What are sample tasks?',
                        answer: '12 preloaded tasks appear after login. You can edit, delete, or mark them as completed.',
                      ),
                      _buildFAQItem(
                        icon: Icons.notifications,
                        question: 'How do reminders work?',
                        answer: 'Set a reminder time when creating a task. The app will notify you at the specified time (requires device permissions).',
                      ),
                      _buildFAQItem(
                        icon: Icons.category,
                        question: 'What are categories?',
                        answer: 'Tasks can be categorized as Work (blue), Personal (green), or Other (orange) for better organization.',
                      ),
                      _buildFAQItem(
                        icon: Icons.search,
                        question: 'How do I search tasks?',
                        answer: 'Use the search tab in the bottom navigation to filter tasks by title.',
                      ),
                      _buildFAQItem(
                        icon: Icons.settings,
                        question: 'Where are settings?',
                        answer: 'Tap the settings icon in the app bar for app preferences (placeholder for now).',
                      ),
                      SizedBox(height: 16),
                      Text(
                        'For more help, contact support or check the app updates.',
                        style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFAQItem({required IconData icon, required String question, required String answer}) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: Colors.blue.shade600, size: 24),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  question,
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.black87),
                ),
                SizedBox(height: 4),
                Text(
                  answer,
                  style: TextStyle(fontSize: 14, color: Colors.grey.shade700),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}