import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text("Without Custom Widget")),
        body: Center(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Container(
                width: 80,
                height: 80,
                color: Colors.red,
                child: const Center(child: Text("Box 1")),
              ),
              Container(
                width: 100,
                height: 60,
                color: Colors.blue,
                child: const Center(child: Text("Box 2")),
              ),
              Container(
                width: 70,
                height: 100,
                color: Colors.green,
                child: const Center(child: Text("Box 3")),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
