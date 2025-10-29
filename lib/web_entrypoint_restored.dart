// Original web entrypoint restored for your reference.
// If you want this reintroduced as the active web entrypoint, let me know.

// Web entrypoint: directly provide a top-level `main` that launches the app.
// This avoids indirection/import-prefix issues that the generated web entrypoint
// sometimes can't resolve.
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'providers/task_provider.dart';
import 'screens/splash_screen.dart';
import 'screens/login_signup_screen.dart';
import 'screens/home_dashboard_screen.dart';
import 'screens/list_explore_screen.dart';
import 'screens/detail_screen.dart';
import 'screens/create_action_screen.dart';
import 'screens/search_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/settings_screen.dart';
import 'screens/help_screen.dart';

void main() {
	WidgetsFlutterBinding.ensureInitialized();
	runApp(
		ChangeNotifierProvider(
			create: (_) => TaskProvider()..loadTasks(),
			child: MaterialApp(
				title: 'Smart To-Do with AR',
				debugShowCheckedModeBanner: false,
				theme: ThemeData(
					primarySwatch: Colors.blue,
					appBarTheme: const AppBarTheme(
						backgroundColor: Colors.blue,
						foregroundColor: Colors.white,
					),
				),
				initialRoute: '/',
				routes: {
					'/': (_) => SplashScreen(),
					'/login': (_) => LoginSignupScreen(),
					'/home': (_) => HomeDashboardScreen(),
					'/list': (_) => ListExploreScreen(),
					'/detail': (_) => DetailScreen(),
					'/create': (_) => CreateActionScreen(),
					'/search': (_) => SearchScreen(),
					'/profile': (_) => ProfileScreen(),
					'/settings': (_) => SettingsScreen(),
					'/help': (_) => HelpScreen(),
				},
			),
		),
	);
}
