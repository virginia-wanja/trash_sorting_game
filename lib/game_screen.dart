import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'bin_widget.dart';
import 'trash_item.dart';
import 'home_screen.dart';
import 'level_complete.dart';

class GameScreen extends StatefulWidget {
  final String difficulty;

  const GameScreen({Key? key, required this.difficulty}) : super(key: key);

  @override
  GameScreenState createState() => GameScreenState();
}

class GameScreenState extends State<GameScreen> {
  int score = 0;
  int round = 1;
  int maxRounds = 10;
  int timeLimit = 60;
  int remainingTime = 0;
  String feedback = "";

  bool itemVisible = true;
  final Random _random = Random();

  late TrashItem currentItem;
  Timer? _timer;

final Map<String, String> itemImages = {
  // ✅ Organic
  "Apple Core": "assets/images/Apple_core.png",
  "Banana Peel": "assets/images/banana_peel.png",
  "Coffee Grounds": "assets/images/Coffee_grounds.png",
  "Eggshells": "assets/images/Eggshells.png",
  "Grass Clippings": "assets/images/Grass_clippings.png",
  "Food Waste": "assets/images/food_waste.png",
  "Orange Peel": "assets/images/orange_peel.png",
  "Tea Bags": "assets/images/tea_bags.png",

  // ✅ Plastic
  "Disposable Cutlery": "assets/images/Disposable_cutlery.png",
  "Food Packaging Wrap": "assets/images/Food_packaging_wrap.png",
  "Milk Jug": "assets/images/Milk_jug.png",
  "Plastic Bottle": "assets/images/plastic_bottle.png",
  "Plastic Bag": "assets/images/plastic_bag.png",
  "Shampoo Bottle": "assets/images/shampoo_bottle.png",
  "Soda Can Ring": "assets/images/soda_can_ring.png",

  // ✅ Inorganic
  "Aluminium Foil": "assets/images/aluminium_foil.png",
  "Broken Ceramic": "assets/images/broken_ceramic.png",
  "Cardboard Box": "assets/images/cardboard_box.png",
  "Ceramic Plate": "assets/images/ceramic_plate.png",
  "Foil Wrap": "assets/images/Foil_wrap.png",
  "Glass Jar": "assets/images/glass_jar.png",
  "Light Bulb": "assets/images/Light_bulb.png",
  "Metal Spoon": "assets/images/Metal_spoon.png",
  "Steel Food Tin": "assets/images/Steel_food_tin.png",
  "Paper": "assets/images/paper.png",
  "Nails": "assets/images/nails.png",
  "Fluorescent Tube": "assets/images/Fluorescent_tube.png",

  // ✅ Dangerous / Hazardous
  "Battery": "assets/images/battery.png",
  "Cleaning Chemical Bottle": "assets/images/Cleaning_chemical_bottle.png",
  "E-Waste": "assets/images/E_waste.png",
  "Electronics": "assets/images/Electronics.png",
  "Expired Chemicals": "assets/images/expired_chemicals.png",
  "Medicine Waste": "assets/images/medicine_waste.png",
  "Pesticide Container": "assets/images/pesticide_container.png",
  "Motor Oil Bottle": "assets/images/motor_oil_bottle.png",
  "Paint Can": "assets/images/paint_can.png",
  "Syringe": "assets/images/syringe.png",
};
  @override
  void initState() {
    super.initState();
    _setDifficulty(widget.difficulty);
    _startRound();
  }

  void _setDifficulty(String difficulty) {
    if (difficulty == "Easy") {
      timeLimit = 90;
      maxRounds = 5;
    } else if (difficulty == "Hard") {
      timeLimit = 30;
      maxRounds = 15;
    } else {
      timeLimit = 60;
      maxRounds = 10;
    }
  }

  void _startRound() {
    remainingTime = timeLimit;
    feedback = "";

    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        if (remainingTime > 0) {
          remainingTime--;
        } else {
          _endRound();
        }
      });
    });

    // Pick random item
    String itemName =
        itemImages.keys.elementAt(_random.nextInt(itemImages.length));

    currentItem =
        TrashItem(name: itemName, category: _getCategory(itemName));
  }

 String _getCategory(String itemName) {
  // ✅ Organic items
  if (itemName.contains("Apple") ||
      itemName.contains("Banana") ||
      itemName.contains("Coffee") ||
      itemName.contains("Eggshell") ||
      itemName.contains("Grass") ||
      itemName.contains("Food") ||
      itemName.contains("Vegetable") ||
      itemName.contains("Orange") ||
      itemName.contains("Tea")) {
    return "Organic";

  // ✅ Plastic items
  } else if (itemName.contains("Plastic") ||
      itemName.contains("Jug") ||
      itemName.contains("Cup") ||
      itemName.contains("Shampoo") ||
      itemName.contains("Ring") ||
      itemName.contains("Wrap") ||
      itemName.contains("Cutlery") ||
      itemName.contains("Bag")) {
    return "Plastic";

  // ✅ Inorganic items
  } else if (itemName.contains("Glass") ||
      itemName.contains("Ceramic") ||
      itemName.contains("Cardboard") ||
      itemName.contains("Foil") ||
      itemName.contains("Metal") ||
      itemName.contains("Tin") ||
      itemName.contains("Paper") ||
      itemName.contains("Nails") ||
      itemName.contains("Light Bulb") ||
      itemName.contains("Fluorescent")) {
    return "Inorganic";

  // ✅ Dangerous / Hazardous items
  } else if (itemName.contains("Battery") ||
      itemName.contains("Chemical") ||
      itemName.contains("Medicine") ||
      itemName.contains("Pesticide") ||
      itemName.contains("Electronics") ||
      itemName.contains("E-Waste") ||
      itemName.contains("Motor Oil") ||
      itemName.contains("Paint") ||
      itemName.contains("Syringe")) {
    return "Dangerous";

  // ✅ Default fallback
  } else {
    return "Unknown";
  }
}
  void _checkAnswer(String selectedCategory) {
    if (selectedCategory == currentItem.category) {
      setState(() {
        score++;
        feedback = "✅ Correct!";
      });
    } else {
      setState(() {
        feedback = "❌ Wrong!";
      });
    }

    Future.delayed(const Duration(seconds: 1), () {
      if (round < maxRounds) {
        setState(() {
          round++;
        });
        _startRound();
      } else {
        _endGame();
      }
    });
  }

  void _endRound() {
    _timer?.cancel();
    if (round < maxRounds) {
      setState(() {
        round++;
      });
      _startRound();
    } else {
      _endGame();
    }
  }

  void _endGame() {
    _timer?.cancel();
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => LevelCompleteScreen(
          score: score,
          maxRounds: maxRounds,
          difficulty: widget.difficulty,
        ),
      ),
    );
  }

  void _quitGame() {
    _timer?.cancel();
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const HomeScreen()),
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(   // ✅ FIXED
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.lightGreenAccent, Colors.tealAccent],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Chip(
                      label: Text("Round $round of $maxRounds"),
                      backgroundColor: Colors.blue.shade100,
                    ),
                    Text(
                      "Time Left: $remainingTime s",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color:
                            remainingTime < 10 ? Colors.red : Colors.green,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),

                // ✅ Show Item Image
                Image.asset(
                  itemImages[currentItem.name]!,
                  height: 150,
                ),

                const SizedBox(height: 20),
                const Text(
                  "Where should this go?",
                  style: TextStyle(
                      fontSize: 22, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 20),

                Expanded(
                  child: GridView.count(
                    crossAxisCount: 2,
                    mainAxisSpacing: 20,
                    crossAxisSpacing: 20,
                    children: [
                      BinWidget(
                        category: "Organic",
                        color: Colors.green,
                        onTap: () => _checkAnswer("Organic"),
                      ),
                      BinWidget(
                        category: "Plastic",
                        color: Colors.blue,
                        onTap: () => _checkAnswer("Plastic"),
                      ),
                      BinWidget(
                        category: "Inorganic",
                        color: Colors.orange,
                        onTap: () => _checkAnswer("Inorganic"),
                      ),
                      BinWidget(
                        category: "Dangerous",
                        color: Colors.red,
                        onTap: () => _checkAnswer("Dangerous"),
                      ),
                    ],
                  ),
                ),

                if (feedback.isNotEmpty)
                  Text(
                    feedback,
                    style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold),
                  ),

                const SizedBox(height: 20),

                ElevatedButton.icon(
                  icon: const Icon(Icons.exit_to_app),
                  label: const Text("Quit Game"),
                  onPressed: _quitGame,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}