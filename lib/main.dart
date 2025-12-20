import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Center(
          child: Text('oreparameter'),
        ),
        bottomNavigationBar: BottomNavigationBar(
          items: [
            BottomNavigationBarItem(icon: Icon(Icons.auto_graph), label: "graph"),
            BottomNavigationBarItem(icon: Icon(Icons.auto_awesome), label: "setting")
          ],
        ),
      ),
    );
  }
}
