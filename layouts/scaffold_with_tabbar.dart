import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: DefaultTabController(
        // Needed for TabBar & TabBarView
        length: 3, // Number of tabs
        child: Scaffold(
          appBar: AppBar(
            title: const Text('Scaffold Demo'),
            bottom: const TabBar(
              tabs: [
                Tab(icon: Icon(Icons.home), text: "Home"),
                Tab(icon: Icon(Icons.star), text: "Favorites"),
                Tab(icon: Icon(Icons.settings), text: "Settings"),
              ],
            ),
          ),

          body: const TabBarView(
            children: [
              Center(child: Text('Home Tab Content')),
              Center(child: Text('Favorites Tab Content')),
              Center(child: Text('Settings Tab Content')),
            ],
          ),

          floatingActionButton: FloatingActionButton(
            onPressed: () {
              debugPrint('FAB clicked!');
            },
            child: const Icon(Icons.add),
          ),

          bottomNavigationBar: BottomNavigationBar(
            items: const [
              BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
              BottomNavigationBarItem(
                icon: Icon(Icons.search),
                label: 'Search',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.person),
                label: 'Profile',
              ),
            ],
          ),

          drawer: Drawer(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                const DrawerHeader(
                  decoration: BoxDecoration(color: Colors.blue),
                  child: Text(
                    'Drawer Header',
                    style: TextStyle(color: Colors.white, fontSize: 24),
                  ),
                ),
                ListTile(
                  leading: const Icon(Icons.message),
                  title: const Text('Messages'),
                  onTap: () {
                    debugPrint('Messages clicked');
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.settings),
                  title: const Text('Settings'),
                  onTap: () {
                    debugPrint('Settings clicked');
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
