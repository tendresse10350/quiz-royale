import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:quiz_royale/config/theme.dart';
import 'package:quiz_royale/screens/solo/category_select_screen.dart';

class SoloScreen extends StatefulWidget {
  const SoloScreen({super.key});

  @override
  State<SoloScreen> createState() => _SoloScreenState();
}

class _SoloScreenState extends State<SoloScreen> {
  String _selectedDifficulty = 'Moyen';

  final _difficulties = [
    {'name': 'Facile', 'desc': 'IA débutante', 'time': '3s', 'accuracy': '40%', 'color': Colors.green, 'icon': '🌱'},
    {'name': 'Moyen', 'desc': 'IA standard', 'time': '2.5s', 'accuracy': '65%', 'color': Colors.orange, 'icon': '⚔️'},
    {'name': 'Difficile', 'desc': 'IA avancée', 'time': '2s', 'accuracy': '85%', 'color': Colors.red, 'icon': '🔥'},
    {'name': 'Expert', 'desc': 'IA légendaire', 'time': '1.5s', 'accuracy': '95%', 'color': QuizRoyaleTheme.royalPurple, 'icon': '💀'},
  ];

  void _startGame() {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => CategorySelectScreen(difficulty: _selectedDifficulty)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: QuizRoyaleTheme.gradientBackground,
        child: SafeArea(
          child: Column(
            children: [
              // Header
              Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    IconButton(icon: const Icon(Icons.arrow_back, color: Colors.white70), onPressed: () => context.go('/')),
                    const Spacer(),
                    const Text('🎯 MODE SOLO', style: TextStyle(color: QuizRoyaleTheme.royalGold, fontSize: 22, fontWeight: FontWeight.bold, letterSpacing: 1)),
                    const Spacer(),
                    const SizedBox(width: 48),
                  ],
                ),
              ),
              // Description
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 30),
                child: Text('Affrontez l\'intelligence artificielle et devenez le champion !', textAlign: TextAlign.center, style: TextStyle(color: Colors.white70, fontSize: 14)),
              ),
              const SizedBox(height: 30),
              // Difficulty selector
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 24),
                child: Align(alignment: Alignment.centerLeft, child: Text('Choisissez votre difficulté', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold))),
              ),
              const SizedBox(height: 16),
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  itemCount: _difficulties.length,
                  itemBuilder: (context, index) {
                    final d = _difficulties[index];
                    final isSelected = _selectedDifficulty == d['name'];
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: GestureDetector(
                        onTap: () => setState(() => _selectedDifficulty = d['name'] as String),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: isSelected ? (d['color'] as Color).withValues(alpha: 0.15) : Colors.white.withValues(alpha: 0.05),
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: isSelected ? (d['color'] as Color) : Colors.white12, width: isSelected ? 2 : 1),
                          ),
                          child: Row(
                            children: [
                              Text(d['icon'] as String, style: const TextStyle(fontSize: 32)),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(d['name'] as String, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: isSelected ? (d['color'] as Color) : Colors.white)),
                                    Text(d['desc'] as String, style: const TextStyle(color: Colors.white54, fontSize: 13)),
                                  ],
                                ),
                              ),
                              Column(
                                children: [
                                  Text('Tps: ${d['time']}', style: const TextStyle(color: Colors.white54, fontSize: 11)),
                                  Text('Préc: ${d['accuracy']}', style: const TextStyle(color: Colors.white54, fontSize: 11)),
                                ],
                              ),
                              if (isSelected) const Padding(
                                padding: EdgeInsets.only(left: 8),
                                child: Icon(Icons.check_circle, color: Colors.green, size: 24),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
              // Start button
              Padding(
                padding: const EdgeInsets.all(20),
                child: SizedBox(
                  width: double.infinity,
                  height: 60,
                  child: ElevatedButton(
                    onPressed: _startGame,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: QuizRoyaleTheme.royalGold,
                      foregroundColor: QuizRoyaleTheme.darkBackground,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                      elevation: 5,
                    ),
                    child: const Text('COMMENCER LA PARTIE', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, letterSpacing: 1)),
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
