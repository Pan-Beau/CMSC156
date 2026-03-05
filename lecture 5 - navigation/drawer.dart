import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: ResponsiveScreen());
  }
}

class ResponsiveScreen extends StatelessWidget {
  const ResponsiveScreen({super.key});

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    bool isSmallScreen = screenWidth < 600;

    return Scaffold(
      appBar: AppBar(title: const Text("Responsive Drawer")),

      // Drawer only appears if small screen
      drawer: isSmallScreen
          ? Drawer(
              child: ListView(
                children: const [
                  DrawerHeader(child: Text("Menu")),
                  ListTile(title: Text("Home")),
                  ListTile(title: Text("Profile")),
                ],
              ),
            )
          : null,

      body: Row(
        children: [
          // Permanent sidebar for large screens
          if (!isSmallScreen)
            Container(
              width: 250,
              color: Colors.grey.shade200,
              child: ListView(
                children: const [
                  ListTile(title: Text("Home")),
                  ListTile(title: Text("Profile")),
                ],
              ),
            ),

          // Main content
          const Expanded(child: Center(child: Text("Main Content Area"))),
        ],
      ),
    );
  }
}
