import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'controllers/task_controller.dart';
import 'controllers/meeting_controller.dart';
import 'views/theme/app_theme.dart';
import 'views/screens/navigation_shell.dart';

void main() {
  runApp(const EstherFlowApp());
}

class EstherFlowApp extends StatelessWidget {
  const EstherFlowApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => TaskController()),
        ChangeNotifierProvider(create: (_) => MeetingController()),
      ],
      child: Consumer<TaskController>(
        builder: (context, controller, child) {
          return MaterialApp(
            title: 'Lumio',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: controller.themeMode,
            home: const NavigationShell(),
          );
        },
      ),
    );
  }
}
