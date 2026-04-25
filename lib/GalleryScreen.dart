// Screen 3: Color Gallery

import 'package:flutter/material.dart';
import 'DetailScreen.dart';

class GalleryScreen extends StatefulWidget {
  const GalleryScreen({super.key});

  @override
  State<GalleryScreen> createState() => _GalleryScreenState();
}

class _GalleryScreenState extends State<GalleryScreen> {
  final searchController = TextEditingController();

  final Map<String, Color> colorMap = {
    "red": Colors.red,
    "blue": Colors.blue,
    "green": Colors.green,
    "orange": Colors.orange,
    "purple": Colors.purple,
    "yellow": Colors.yellow,
    "teal": Colors.teal,
    "pink": Colors.pink,
    "black": Colors.black,
    "white": Colors.white,
  };

  void goToColor() {
    String input = searchController.text.trim().toLowerCase();

    if (input.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Enter a color name")),
      );
      return;
    }

    if (!colorMap.containsKey(input)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Color not found")),
      );
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => DetailScreen(
          color: colorMap[input]!,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(10),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: searchController,
                      decoration: const InputDecoration(
                        labelText: "Search Color",
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  ElevatedButton(
                    onPressed: goToColor,
                    child: const Text("Search"),
                  ),
                ],
              ),
            ),
            Expanded(
              child: GridView.builder(
                itemCount: colorMap.values.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                ),
                itemBuilder: (context, index) {
                  final color = colorMap.values.elementAt(index);

                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => DetailScreen(color: color),
                        ),
                      );
                    },
                    child: Container(
                      margin: const EdgeInsets.all(8),
                      color: color,
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
