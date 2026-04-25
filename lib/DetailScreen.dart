// Screen 4: Detail Screen

import 'package:flutter/material.dart';

class DetailScreen extends StatelessWidget {
  final Color color;

  const DetailScreen({super.key, required this.color});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: color,
      body: Center(
        child: ElevatedButton(
          onPressed: () => Navigator.pop(context),
          child: const Text("Back"),
        ),
      ),
    );
  }
}
