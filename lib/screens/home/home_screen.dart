import 'package:flutter/material.dart';
import 'package:nav_screens/util/route_helper.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Home")),
      body: Column(
        children: [
          ElevatedButton(
            onPressed: () {
              Navigator.pushNamed(context, RouteHelper.profile, arguments: "Mox");
            },
            child: Text("Profile"),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pushNamed(
                context,
                RouteHelper.settings,
                arguments: {"name": "Mohajjalin", "age": 26},
              );
            },
            child: Text("Settings"),
          ),
        ],
      ),
    );
  }
}
