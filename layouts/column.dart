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
        appBar: AppBar(title: const Text('Column Demo')),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(width: 80, height: 250, color: Colors.red),
              Container(width: 120, height: 120, color: Colors.blue),
              Container(width: 60, height: 60, color: Colors.green),
              Container(width: 60, height: 50, color: Colors.blue),
            ],
          ),
        ),
      ),
    );
  }
}

//Expanded(child: Container(height: 50, color: Colors.red)),
