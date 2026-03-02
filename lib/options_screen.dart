import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'home_screen.dart';

class OptionsScreen extends StatefulWidget {
  const OptionsScreen({Key? key}) : super(key: key);

  @override
  OptionsScreenState createState() => OptionsScreenState();
}

class OptionsScreenState extends State<OptionsScreen> {
  bool soundEnabled = true;
  String selectedDifficulty = "Normal";

  @override
  void initState() {
    super.initState();
    _loadOptions();
  }

  Future<void> _loadOptions() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      soundEnabled = prefs.getBool('soundEnabled') ?? true;
      selectedDifficulty = prefs.getString('difficulty') ?? "Normal";
    });
  }

  Future<void> _saveOptions() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setBool('soundEnabled', soundEnabled);
    await prefs.setString('difficulty', selectedDifficulty);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Options")),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Game Settings",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),

            // ✅ Sound toggle
            SwitchListTile(
              title: const Text("Sound Effects"),
              value: soundEnabled,
              onChanged: (value) {
                setState(() => soundEnabled = value);
                _saveOptions();
              },
            ),
            const SizedBox(height: 20),

            // ✅ Difficulty selector
            const Text("Default Difficulty",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
            DropdownButton<String>(
              value: selectedDifficulty,
              items: const [
                DropdownMenuItem(value: "Easy", child: Text("Easy")),
                DropdownMenuItem(value: "Normal", child: Text("Normal")),
                DropdownMenuItem(value: "Hard", child: Text("Hard")),
              ],
              onChanged: (value) {
                setState(() => selectedDifficulty = value!);
                _saveOptions();
              },
            ),
            const SizedBox(height: 40),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
                backgroundColor: Colors.green,
              ),
              child: const Text("Back to Home"),
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const HomeScreen()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}