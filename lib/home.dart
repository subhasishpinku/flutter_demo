import 'package:demo/keyboardDemoScreen.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 5,
      child: Scaffold(
        appBar: AppBar(
          bottom: TabBar(
            tabs: [
              Tab(icon: Icon(Icons.home), text: 'Home'),
              Tab(icon: Icon(Icons.business), text: 'Business'),
              Tab(icon: Icon(Icons.school), text: 'School'),
            ],
          ),
          title: const Text('Home Screen'),
        ),
        body: TabBarView(
          children: [
            KeyboardDemoScreen(),
            Center(child: Text('Welcome to the Business Page!')),
            Center(child: Text('Welcome to the School Page!')),
          ],
        ),
      ),
    );
  }
}
