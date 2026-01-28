import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'game/lingo_leap_game.dart';
import 'screens/learning_card.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  await Hive.openBox('settings');
  
  runApp(const LingoLeapApp());
}

class LingoLeapApp extends StatefulWidget {
  const LingoLeapApp({super.key});

  @override
  State<LingoLeapApp> createState() => _LingoLeapAppState();
}

class _LingoLeapAppState extends State<LingoLeapApp> {
  late LingoLeapGame _game;
  int _tier = 1;
  bool _fixedGaps = true;
  bool _showMenu = true;

  @override
  void initState() {
    super.initState();
    _game = LingoLeapGame();
  }

  void _startGame() {
    setState(() {
      _game.selectedTier = _tier;
      _game.fixedGaps = _fixedGaps;
      _showMenu = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        primarySwatch: Colors.orange,
      ),
      home: Scaffold(
        body: Stack(
          children: [
            if (!_showMenu)
              GameWidget(
                game: _game,
                overlayBuilderMap: {
                  'LearningCard': (context, LingoLeapGame game) => LearningCard(game: game),
                },
              ),
            if (_showMenu)
              Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.blue, Colors.purple],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        "LingoLeap: Urban Flyer",
                        style: TextStyle(
                          fontSize: 40,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 50),
                      
                      // Tier Selector
                      const Text("Select Tier:"),
                      DropdownButton<int>(
                        value: _tier,
                        items: [1, 2, 3, 4, 5].map((t) {
                          return DropdownMenuItem(value: t, child: Text("Tier $t"));
                        }).toList(),
                        onChanged: (val) => setState(() => _tier = val!),
                      ),
                      
                      const SizedBox(height: 20),
                      
                      // Physics Toggle
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text("Fixed Gaps"),
                          Switch(
                            value: !_fixedGaps,
                            onChanged: (val) => setState(() => _fixedGaps = !val),
                          ),
                          const Text("Variable Gaps"),
                        ],
                      ),
                      
                      const SizedBox(height: 50),
                      
                      ElevatedButton(
                        onPressed: _startGame,
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 20),
                          textStyle: const TextStyle(fontSize: 20),
                        ),
                        child: const Text("START GAME"),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
