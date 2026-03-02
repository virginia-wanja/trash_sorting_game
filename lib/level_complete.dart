import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'home_screen.dart';
import 'game_screen.dart';

class LevelCompleteScreen extends StatelessWidget {
  final int score;
  final int maxRounds;
  final String difficulty;

  const LevelCompleteScreen({
    Key? key,
    required this.score,
    required this.maxRounds,
    required this.difficulty,
  }) : super(key: key);

  // ✅ Save score data before returning to HomeScreen
  Future<void> _saveScoreData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    // Save last score
    await prefs.setInt('lastScore', score);

    // Save highest score
    int highest = prefs.getInt('highestScore') ?? 0;
    if (score > highest) {
      await prefs.setInt('highestScore', score);
    }

    // Save score history
    List<String> history = prefs.getStringList('scoreHistory') ?? [];
    history.add(score.toString());
    await prefs.setStringList('scoreHistory', history);

    // Save completed modes
    List<String> modes = prefs.getStringList('completedModes') ?? [];
    if (!modes.contains(difficulty)) {
      modes.add(difficulty);
    }
    await prefs.setStringList('completedModes', modes);

    // Save difficulty
    await prefs.setString('difficulty', difficulty);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.lightBlueAccent, Colors.greenAccent],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const Spacer(),

                const Icon(Icons.emoji_events, size: 100, color: Colors.amber),
                const SizedBox(height: 20),

                const Text(
                  "🎉 Level Complete!",
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 20),

                Card(
                  elevation: 6,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      children: [
                        Text("Your Score: $score",
                            style: const TextStyle(
                                fontSize: 24, fontWeight: FontWeight.bold)),
                        Text("Out of $maxRounds rounds",
                            style: const TextStyle(fontSize: 20)),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 40),

                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size(double.infinity, 50),
                    backgroundColor: Colors.green,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                    elevation: 5,
                  ),
                  icon: const Icon(Icons.refresh),
                  label: const Text("Play Again", style: TextStyle(fontSize: 18)),
                  onPressed: () async {
                    await _saveScoreData();
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (_) => GameScreen(difficulty: difficulty),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 20),

                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size(double.infinity, 50),
                    backgroundColor: Colors.blue,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                    elevation: 5,
                  ),
                  icon: const Icon(Icons.home),
                  label: const Text("Back to Home", style: TextStyle(fontSize: 18)),
                  onPressed: () async {
                    await _saveScoreData();
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (_) => const HomeScreen()),
                    );
                  },
                ),

                const Spacer(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
