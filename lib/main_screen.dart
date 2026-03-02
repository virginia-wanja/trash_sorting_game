import 'package:flutter/material.dart';
import 'home_screen.dart';
import 'game_screen.dart';
import 'options_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({Key? key}) : super(key: key);

  @override
  MainScreenState createState() => MainScreenState();
}

class MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  // ✅ Screens for navigation
  final List<Widget> _screens = [
    const HomeScreen(),
    const GameScreen(difficulty: "Normal"), // default difficulty
    const OptionsScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        selectedItemColor: Colors.green,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.play_arrow),
            label: "Game",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: "Options",
          ),
        ],
      ),
    );
  }
}