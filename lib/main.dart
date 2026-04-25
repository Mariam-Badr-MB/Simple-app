import 'package:flutter/material.dart';
import 'LoginScreen.dart';

void main() {
  runApp(const ColorExplorerApp());
}

class ColorExplorerApp extends StatelessWidget {
  const ColorExplorerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LoginScreen(),
    );
  }
}
