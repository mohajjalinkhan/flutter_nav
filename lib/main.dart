import 'package:flutter/material.dart';
import 'package:nav_screens/util/route_helper.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: RouteHelper.home,
      routes: RouteHelper.myRoutes(),
      onGenerateRoute: (RouteSettings settings) =>
          RouteHelper.myGenerateRoute(settings),
    );
  }
}
