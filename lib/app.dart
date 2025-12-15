import 'package:flutter/material.dart';
import 'package:msorted/landing.dart';
import 'package:msorted/utils/constants/routes.dart';
import 'package:msorted/utils/theme/theme.dart';

class App extends StatefulWidget {
  const App({super.key});

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      onGenerateRoute: genRoutes,
      navigatorKey: navigatorKey,
      themeMode: ThemeMode.system,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      home: LandingScreen(),
    );
  }
}
