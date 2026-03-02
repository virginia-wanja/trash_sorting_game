import 'package:flutter/material.dart';
import 'home_screen.dart';
import 'game_screen.dart';

class TutorialScreen extends StatelessWidget {
  const TutorialScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("How to Play"),
        backgroundColor: Colors.green,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.lightGreenAccent, Colors.tealAccent],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Welcome to Trash Sorting Game!",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),

              const Text(
                "🗑️ Your goal is to sort items into the correct bins:\n\n"
                "• Organic: food waste, vegetable scraps, grass clippings, etc.\n"
                "• Plastic: bottles, bags, packaging, etc.\n"
                "• Inorganic: glass, ceramics, paper, metals, etc.\n"
                "• Dangerous: batteries, chemicals, syringes, electronics.\n",
                style: TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 20),

              const Text(
                "⏱️ You have limited time each round.\n"
                "✔️ Correct answers increase your score.\n"
                "❌ Wrong answers give no points.\n"
                "🏆 Try to finish all rounds with the highest score!",
                style: TextStyle(fontSize: 16),
              ),
              const Spacer(),

              // ✅ Start Game Button
              Center(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size(double.infinity, 50),
                    backgroundColor: Colors.green.shade700,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const GameScreen(difficulty: "Normal"),
                      ),
                    );
                  },
                  child: const Text(
                    "Start Game",
                    style: TextStyle(fontSize: 18),
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // ✅ Back to Home Button
              Center(
                child: TextButton(
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (_) => const HomeScreen()),
                    );
                  },
                  child: const Text(
                    "Back to Home",
                    style: TextStyle(fontSize: 16, color: Colors.black),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}