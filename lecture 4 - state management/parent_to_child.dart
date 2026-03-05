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

// Parent widget manages the state
class ParentWidget extends StatefulWidget {
  const ParentWidget({super.key});

  @override
  State<ParentWidget> createState() => _ParentWidgetState();
}

class _ParentWidgetState extends State<ParentWidget> {
  bool isOn = false; // Parent holds the state

  void toggle() {
    setState(() {
      isOn = !isOn; // Update state in parent
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          "Parent-managed toggle: ${isOn ? "ON" : "OFF"}",
          style: const TextStyle(fontSize: 20),
        ),
        const SizedBox(height: 20),
        // Pass state and callback to child
        ToggleButtonChild(isOn: isOn, onToggle: toggle),
      ],
    );
  }
}

// Child widget is stateless
class ToggleButtonChild extends StatelessWidget {
  final bool isOn;
  final VoidCallback onToggle;

  const ToggleButtonChild({
    super.key,
    required this.isOn,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onToggle, // Child calls parent's function
      style: ElevatedButton.styleFrom(
        backgroundColor: isOn ? Colors.green : Colors.red,
      ),
      child: Text(isOn ? "ON" : "OFF", style: const TextStyle(fontSize: 24)),
    );
  }
}
