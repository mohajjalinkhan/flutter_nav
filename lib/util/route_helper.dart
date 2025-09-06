import 'package:flutter/material.dart';
import '../screens/home/home_screen.dart';
import '../screens/profile/profile_screen.dart';
import '../screens/settings/settings_screen.dart';

class RouteHelper {
  static const String home = "/";
  static const String profile = "/profile";
  static const String settings = "/settings";

  static myRoutes() => {home: (context) => HomeScreen()};

  static myGenerateRoute(RouteSettings setting) {
    switch (setting.name) {
      case profile:
        {
          String name = setting.arguments as String;
          return MaterialPageRoute(
            builder: (context) => ProfileScreen(text: name),
          );
        }
      case settings:
        {
          Map<String, dynamic> mp = setting.arguments as Map<String, dynamic>;
          return MaterialPageRoute(
            builder: (context) =>
                SettingsScreen(name: mp["name"], age: mp["age"]),
          );
        }
    }
  }
}
