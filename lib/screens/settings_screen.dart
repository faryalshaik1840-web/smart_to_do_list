import 'package:flutter/material.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  // Sample settings
  bool isDarkMode = false;
  bool notificationsEnabled = true;
  String selectedLanguage = 'English';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
        leading: IconButton(
          icon: const Icon(Icons.settings), // Icon to indicate settings
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            const Text(
              'App Settings',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            SwitchListTile(
              title: const Text('Dark Mode'),
              subtitle: const Text('Toggle between light and dark theme'),
              value: isDarkMode,
              onChanged: (bool value) {
                setState(() {
                  isDarkMode = value;
                });
                // Optional: Implement theme change logic
              },
            ),
            const Divider(),
            SwitchListTile(
              title: const Text('Notifications'),
              subtitle: const Text('Enable or disable task reminders'),
              value: notificationsEnabled,
              onChanged: (bool value) {
                setState(() {
                  notificationsEnabled = value;
                });
                // Optional: Implement notification toggle logic
              },
            ),
            const Divider(),
            ListTile(
              title: const Text('Language'),
              subtitle: Text('Current: $selectedLanguage'),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                // Optional: Navigate to language selection screen
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Language selection here')),
                );
              },
            ),
            const Divider(),
            ListTile(
              title: const Text('About'),
              subtitle: const Text('App version and info'),
              trailing: const Icon(Icons.info),
              onTap: () {
                // Optional: Show about dialog
                showAboutDialog(
                  context: context,
                  applicationName: 'Smart To-Do List',
                  applicationVersion: '1.0.0',
                  applicationLegalese: '© 2023 Your Company',
                );
              },
            ),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: () {
                // Optional: Reset settings or other action
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Settings reset functionality here')),
                );
              },
              child: const Text('Reset to Defaults'),
            ),
          ],
        ),
      ),
    );
  }
}