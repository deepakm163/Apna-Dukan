import 'package:flutter/material.dart';
import '../../features/home/dashboard_screen.dart';
import '../../features/home/categories/categories_screen.dart';

class AppRouter {
  static const String home = '/';
  static const String categories = '/home/categories';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case home:
        return MaterialPageRoute(
          builder: (_) => const DashboardScreen(),
          settings: settings,
        );
      case categories:
        return MaterialPageRoute(
          builder: (_) => const CategoriesScreen(),
          settings: settings,
        );
      default:
        return MaterialPageRoute(
          builder: (_) => const DashboardScreen(),
          settings: settings,
        );
    }
  }
}

