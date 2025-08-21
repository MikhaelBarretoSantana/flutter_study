import 'package:flutter/material.dart';
import 'package:localstorage/localstorage.dart';
import 'package:provider/provider.dart';
import 'package:time_tracker/providers/time_entry_provider.dart';
import 'package:time_tracker/screens/add_time_entry_screen.dart';
import 'package:time_tracker/screens/project_task_management_screen.dart';
import 'package:time_tracker/screens/task_management_screen.dart';

import "../providers/project_task_provider.dart";
import 'screens/home_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initLocalStorage();

  runApp(MyApp(localStorage: localStorage));
}

class MyApp extends StatelessWidget {
  final LocalStorage localStorage;

  const MyApp({Key? key, required this.localStorage}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => ProjectTaskProvider(localStorage),
        ),
        ChangeNotifierProvider(
          create: (context) => TimeEntryProvider(
            localStorage,
            Provider.of<ProjectTaskProvider>(context, listen: false),
          ),
        ),
      ],
      child: MaterialApp(
        title: 'Expense Tracker',
        debugShowCheckedModeBanner: false,
        initialRoute: '/',
        routes: {
          '/': (context) => HomeScreen(), // Main entry point, HomeScreen
          '/project_management': (context) =>
              ProjectManagementScreen(), // Route for managing projects
          '/task_management': (context) =>
              TaskManagementScreen(), // Route for managing tasks
        },
        // Removed 'home:' since 'initialRoute' is used to define the home route
      ),
    );
  }
}
