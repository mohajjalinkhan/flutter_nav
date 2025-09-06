import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  final String text;
  const ProfileScreen({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Profile")),
      body: Text(text),
    );
  }
}
