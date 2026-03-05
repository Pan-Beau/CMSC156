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
        appBar: AppBar(title: const Text('Spacer Demo')),
        body: Center(
          child: Row(
            children: [
              Container(width: 60, height: 60, color: Colors.red),
              const Spacer(),
              Container(width: 60, height: 60, color: Colors.blue),
              const Spacer(flex: 2),
              Container(width: 60, height: 60, color: Colors.green),
            ],
          ),
        ),
      ),
    );
  }
}
