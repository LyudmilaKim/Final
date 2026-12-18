import 'package:flutter/material.dart';

import '../screens/cart_screen.dart';
import '../screens/details_screen.dart';
import '../screens/home_screen.dart';
import '../screens/settings_screen.dart';

class AppRoutes {
  const AppRoutes._();

  static const String home = '/';
  static const String details = '/details';
  static const String cart = '/cart';
  static const String settings = '/settings';

  static Route<dynamic> onGenerateRoute(RouteSettings routeSettings) {
    switch (routeSettings.name) {
      case details:
        final args = routeSettings.arguments;
        final id = args is int ? args : -1;
        return MaterialPageRoute(
          builder: (_) => DetailsScreen(dessertId: id),
          settings: routeSettings,
        );
      case cart:
        return MaterialPageRoute(
          builder: (_) => const CartScreen(),
          settings: routeSettings,
        );
      case settings:
        return MaterialPageRoute(
          builder: (_) => const SettingsScreen(),
          settings: routeSettings,
        );
      case home:
      default:
        return MaterialPageRoute(
          builder: (_) => const HomeScreen(),
          settings: routeSettings,
        );
    }
  }
}