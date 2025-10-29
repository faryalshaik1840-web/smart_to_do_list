import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'providers/task_provider.dart';
import 'screens/login_signup_screen.dart';
import 'screens/home_dashboard_screen.dart';
import 'screens/list_explore_screen.dart';
import 'screens/detail_screen.dart';
import 'screens/create_action_screen.dart';
import 'screens/search_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/settings_screen.dart';
import 'screens/help_screen.dart';
import 'services/notification_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
 await NotificationService.init();

  runApp(
    ChangeNotifierProvider(
      create: (_) => TaskProvider()..loadTasks(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        initialRoute: '/login',
        routes: {
          '/login': (context) => const LoginSignupScreen(),
          '/home': (context) => HomeDashboardScreen(),
          '/list': (context) => ListExploreScreen(),
          '/detail': (context) => DetailScreen(),
          '/create': (context) => CreateActionScreen(),
          '/search': (context) => SearchScreen(),
          '/profile': (context) => ProfileScreen(),
          '/settings': (context) => SettingsScreen(),
          '/help': (context) => HelpScreen(),
        },
      ),
    ),
  );
}
