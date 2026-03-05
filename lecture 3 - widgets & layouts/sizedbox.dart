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
        appBar: AppBar(title: const Text('SizedBox Demo')),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(width: 100, height: 100, color: Colors.red),
              const SizedBox(height: 30),
              SizedBox(
                width: 150,
                height: 150,
                child: Container(color: Colors.blue),
              ),
              const SizedBox(height: 30),
              Container(width: 80, height: 80, color: Colors.green),
            ],
          ),
        ),
      ),
    );
  }
}
