import 'package:flutter/material.dart';

void main() {
  runApp(MyWidget());
}

class MyWidget extends StatefulWidget {
  const MyWidget({super.key});

  @override
  State<MyWidget> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<MyWidget> {
  bool showHello = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        if (showHello) Text("Hello"),

        ElevatedButton(
          onPressed: () {
            setState(() {
              showHello = true;
            });
          },
          child: Text("Press"),
        ),
      ],
    );
  }
}

//button.onClick {
//   label.text = "Hello"
//}
