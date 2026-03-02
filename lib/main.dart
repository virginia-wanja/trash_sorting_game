import 'package:flutter/material.dart';
import 'main_screen.dart';

void main() {
  runApp(const TrashSortingGame());
}

class TrashSortingGame extends StatelessWidget {
  const TrashSortingGame({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Trash Sorting Game',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.green,
        scaffoldBackgroundColor: Colors.green[50],
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: const MainScreen(),
    );
  }
}