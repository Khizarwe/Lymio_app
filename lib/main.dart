import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'config/dependency_injection/injection_container.dart';
import 'config/routes/app_routes.dart';
import 'config/routes/route_generator.dart';
import 'core/services/app_navigator.dart';
import 'core/theme/app_theme.dart';
import 'core/utils/app_strings.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await initializeDependencyInjection();

  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  runApp(const LymioApp());
}

class LymioApp extends StatelessWidget {
  const LymioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppStrings.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.dark,
      // Connects AppNavigator so any service can trigger navigation.
      navigatorKey: sl<AppNavigator>().navigatorKey,
      initialRoute: AppRoutes.splash,
      onGenerateRoute: RouteGenerator.generateRoute,
    );
  }
}
