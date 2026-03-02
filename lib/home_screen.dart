import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'game_screen.dart';
import 'options_screen.dart';
import 'level_complete.dart';
import 'tutorial_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  HomeScreenState createState() => HomeScreenState();
}

class HomeScreenState extends State<HomeScreen> {
  int highestScore = 0;
  int lastScore = 0;
  List<String> completedModes = [];
  String currentDifficulty = "Normal";
  List<String> scoreHistory = [];

  @override
  void initState() {
    super.initState();
    _loadStats();
  }

  Future<void> _loadStats() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      highestScore = prefs.getInt('highestScore') ?? 0;
      lastScore = prefs.getInt('lastScore') ?? 0;
      completedModes = prefs.getStringList('completedModes') ?? [];
      currentDifficulty = prefs.getString('difficulty') ?? "Normal";
      scoreHistory = prefs.getStringList('scoreHistory') ?? [];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.greenAccent, Colors.lightBlueAccent],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text(
                  "🌍 Welcome to Trash Dash!",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 20),

                // ✅ Stats Card
                Card(
                  elevation: 6,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      children: [
                        Text("Highest Score: $highestScore",
                            style: const TextStyle(
                                fontSize: 20, fontWeight: FontWeight.bold)),
                        Text("Last Score: $lastScore",
                            style: const TextStyle(fontSize: 18)),
                        Text(
                          "Completed Modes: ${completedModes.isEmpty ? "None yet" : completedModes.join(", ")}",
                          style: const TextStyle(fontSize: 16),
                        ),
                        Text("Current Difficulty: $currentDifficulty",
                            style: const TextStyle(
                                fontSize: 18, color: Colors.blue)),
                        Text(
                          "Score History: ${scoreHistory.isEmpty ? "No scores yet" : scoreHistory.join(", ")}",
                          style: const TextStyle(fontSize: 16),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 30),

                // ✅ Start Game Button
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size(double.infinity, 50),
                    backgroundColor: Colors.green,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 5,
                  ),
                  child: const Text("▶ Start Game",
                      style: TextStyle(fontSize: 18)),
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (_) => GameScreen(difficulty: currentDifficulty),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 20),
                // ✅ Tutorial Button
ElevatedButton.icon(
  style: ElevatedButton.styleFrom(
    minimumSize: const Size(double.infinity, 50),
    backgroundColor: Colors.orange.shade700,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(12),
    ),
  ),
  icon: const Icon(Icons.school),
  label: const Text("Tutorial", style: TextStyle(fontSize: 18)),
  onPressed: () {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const TutorialScreen()),
    );
  },
),
                // ✅ Options Button
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size(double.infinity, 50),
                    backgroundColor: Colors.blue,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 5,
                  ),
                  icon: const Icon(Icons.settings),
                  label: const Text("Options", style: TextStyle(fontSize: 18)),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const OptionsScreen()),
                    );
                  },
                ),
                const SizedBox(height: 20),

                // ✅ Clear History Button
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size(double.infinity, 50),
                    backgroundColor: Colors.red,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 5,
                  ),
                  icon: const Icon(Icons.delete),
                  label: const Text("Clear History",
                      style: TextStyle(fontSize: 18)),
                  onPressed: () async {
                    SharedPreferences prefs =
                        await SharedPreferences.getInstance();
                    await prefs.remove('scoreHistory');
                    await prefs.remove('highestScore');
                    await prefs.remove('lastScore');
                    await prefs.remove('completedModes');
                    setState(() {
                      highestScore = 0;
                      lastScore = 0;
                      completedModes = [];
                      scoreHistory = [];
                    });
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