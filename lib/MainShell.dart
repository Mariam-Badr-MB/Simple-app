// Screen 2: Main Shell

import 'package:flutter/material.dart';
import 'GalleryScreen.dart';
import 'SettingsScreen.dart';

class MainShell extends StatefulWidget {
  final String name;
  final String email;
  final String username;

  const MainShell({
    super.key,
    required this.name,
    required this.email,
    required this.username,
  });

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int currentIndex = 0;

  late final List<Widget> screens;

  @override
  void initState() {
    super.initState();

    screens = [
      const GalleryScreen(),
      SettingsScreen(
        name: widget.name,
        email: widget.email,
        username: widget.username,
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.grid_view),
            label: "Gallery",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: "Settings",
          ),
        ],
      ),
    );
  }
}
