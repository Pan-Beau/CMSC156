import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: Scaffold(body: Center(child: ParentWidget())),
    );
  }
}

// Parent widget manages the counter
class ParentWidget extends StatefulWidget {
  const ParentWidget({super.key});

  @override
  State<ParentWidget> createState() => _ParentWidgetState();
}

class _ParentWidgetState extends State<ParentWidget> {
  int counter = 0; // Parent manage the state of child

  void incrementCounter() {
    setState(() {
      counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text("Parent Counter: $counter", style: const TextStyle(fontSize: 24)),
        const SizedBox(height: 20),

        // Child manages its own toggle state
        const ToggleButtonChild(),

        const SizedBox(height: 20),
        ElevatedButton(
          onPressed: incrementCounter,
          child: const Text("Increment Parent Counter"),
        ),
      ],
    );
  }
}

// Child widget manages its own state
class ToggleButtonChild extends StatefulWidget {
  const ToggleButtonChild({super.key});

  @override
  State<ToggleButtonChild> createState() => _ToggleButtonChildState();
}

class _ToggleButtonChildState extends State<ToggleButtonChild> {
  bool isOn = false; // State inside child

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () {
        setState(() {
          isOn = !isOn;
        });
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: isOn ? Colors.green : Colors.red,
      ),
      child: Text(
        isOn ? "Child ON" : "Child OFF",
        style: const TextStyle(fontSize: 20),
      ),
    );
  }
}
