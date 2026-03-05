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
        appBar: AppBar(title: const Text('Stack Demo')),
        body: Center(
          child: Stack(
            alignment: Alignment.center,
            children: [
              Container(width: 200, height: 200, color: Colors.grey),
              Positioned(
                top: 20,
                left: 20,
                child: Container(width: 120, height: 120, color: Colors.blue),
              ),
              Positioned(
                bottom: 20,
                right: 20,
                child: Container(width: 80, height: 80, color: Colors.red),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
