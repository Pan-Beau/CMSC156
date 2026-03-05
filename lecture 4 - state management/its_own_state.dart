import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: Scaffold(body: Center(child: ToggleButton())),
    );
  }
}

// This widget manages its own state
class ToggleButton extends StatefulWidget {
  const ToggleButton({super.key});

  @override
  State<ToggleButton> createState() => _ToggleButtonState();
}

class _ToggleButtonState extends State<ToggleButton> {
  // Ephemeral state lives here
  bool isOn = false;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () {
        // Update state inside the widget
        setState(() {
          isOn = !isOn;
        });
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: isOn ? Colors.green : Colors.red,
      ),
      child: Text(isOn ? "ON" : "OFF", style: const TextStyle(fontSize: 24)),
    );
  }
}
