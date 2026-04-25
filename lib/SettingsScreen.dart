// Screen 5: Settings of the screens

import 'package:flutter/material.dart';
import 'LoginScreen.dart';

class SettingsScreen extends StatelessWidget {
  final String name;
  final String email;
  final String username;

  const SettingsScreen({
    super.key,
    required this.name,
    required this.email,
    required this.username,
  });

  @override
  Widget build(BuildContext context) {
    final List<String> info = [
      "Name: $name",
      "Email: $email",
      "Username: $username",
    ];

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const Padding(
              padding: EdgeInsets.all(20),
              child: Text(
                "Welcome Developer ",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: info.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    title: Text(info[index]),
                  );
                },
              ),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (_) => const LoginScreen()),
                  (route) => false,
                );
              },
              child: const Text("Logout"),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
