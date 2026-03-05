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
        appBar: AppBar(title: const Text("Widget Tree Activity")),
        body: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              color: Colors.blue,
              child: const Text("Header"),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Icon(Icons.star),
                Icon(Icons.favorite),
                Icon(Icons.thumb_up),
              ],
            ),
            Expanded(
              child: Center(
                child: ElevatedButton(
                  onPressed: () {},
                  child: const Text("Press Me"),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}


/*
MyApp
 └─ MaterialApp
     └─ Scaffold
         ├─ AppBar
         │   └─ Text
         └─ Column
             ├─ Container
             │   └─ Text
             ├─ Row
             │   ├─ Icon
             │   ├─ Icon
             │   └─ Icon
             └─ Expanded
                 └─ Center
                     └─ ElevatedButton
                         └─ Text

*/