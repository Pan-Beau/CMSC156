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
        appBar: AppBar(title: const Text('ListView Demo')),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Container(
              height: 100,
              color: Colors.red,
              child: const Center(
                child: Text('Item 1', style: TextStyle(color: Colors.white)),
              ),
            ),
            const SizedBox(height: 10),
            Container(
              height: 100,
              color: Colors.blue,
              child: const Center(
                child: Text('Item 2', style: TextStyle(color: Colors.white)),
              ),
            ),
            const SizedBox(height: 10),
            Container(
              height: 100,
              color: Colors.green,
              child: const Center(
                child: Text('Item 3', style: TextStyle(color: Colors.white)),
              ),
            ),
            const SizedBox(height: 10),
            Container(
              height: 100,
              color: Colors.orange,
              child: const Center(
                child: Text('Item 4', style: TextStyle(color: Colors.white)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
