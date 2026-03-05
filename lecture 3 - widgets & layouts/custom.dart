import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: HomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Custom Widget Demo")),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const Padding(
              padding: EdgeInsets.all(10),
              child: Text(
                "Using Custom Widget (Reusable)",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),

            CustomBox(color: Colors.orange, height: 80, text: "Box 1"),
            CustomBox(color: Colors.purple, height: 80, text: "Box 2"),
            CustomBox(color: Colors.teal, height: 80, text: "Box 3"),
          ],
        ),
      ),
    );
  }
}

Container customBoxContainer(Color color, double height, String text) {
  return Container(
    height: height,
    margin: const EdgeInsets.all(5),
    color: color,
    child: Center(child: Text(text)),
  );
}

class CustomBox extends StatelessWidget {
  final Color color;
  final double height;
  final String text;

  const CustomBox({
    super.key,
    required this.color,
    required this.height,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return customBoxContainer(color, height, text);
  }
}


