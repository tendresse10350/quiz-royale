import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'package:quiz_royale/config/theme.dart';
import 'package:quiz_royale/providers/game_provider.dart';
import 'package:quiz_royale/models/question.dart';
import 'package:quiz_royale/services/audio_service.dart';

class CategorySelectScreen extends StatelessWidget {
  final String difficulty;
  const CategorySelectScreen({super.key, required this.difficulty});

  static const _categories = [
    {'name': 'Culture générale', 'icon': '🌍', 'color': Color(0xFF4CAF50), 'desc': 'Histoire, sciences, arts...'},
    {'name': 'Sport', 'icon': '⚽', 'color': Color(0xFFE53935), 'desc': 'Football, tennis, JO...'},
    {'name': 'Géographie', 'icon': '🗺️', 'color': Color(0xFF2196F3), 'desc': 'Pays, capitales, fleuves...'},
    {'name': 'Sciences', 'icon': '🔬', 'color': Color(0xFF9C27B0), 'desc': 'Physique, chimie, biologie...'},
    {'name': 'Histoire', 'icon': '📜', 'color': Color(0xFFFF9800), 'desc': 'Antiquité, guerres, révolutions...'},
    {'name': 'Mathématiques', 'icon': '📐', 'color': Color(0xFF00BCD4), 'desc': 'Calculs, géométrie, nombres...'},
    {'name': 'Français', 'icon': '📖', 'color': Color(0xFFE91E63), 'desc': 'Grammaire, orthographe, littérature...'},
    {'name': 'Technologie', 'icon': '💻', 'color': Color(0xFF673AB7), 'desc': 'Internet, logiciels, inventions...'},
    {'name': 'Cinéma', 'icon': '🎬', 'color': Color(0xFF795548), 'desc': 'Films, réalisateurs, acteurs...'},
    {'name': 'Musique', 'icon': '🎵', 'color': Color(0xFFFF5722), 'desc': 'Artistes, instruments, genres...'},
    {'name': 'Jeux vidéo', 'icon': '🎮', 'color': Color(0xFF3F51B5), 'desc': 'Consoles, jeux, personnages...'},
    {'name': 'Afrique', 'icon': '🌍', 'color': Color(0xFFFF6F00), 'desc': 'Géographie, culture, histoire...'},
    {'name': 'Environnement', 'icon': '🌿', 'color': Color(0xFF2E7D32), 'desc': 'Nature, climat, écologie...'},
  ];

  GameRound _typeToRound(String type) {
    switch (type) {
      case 'flash': return GameRound.flashQuiz;
      case 'true_false': return GameRound.trueOrFalse;
      case 'multiple': return GameRound.multipleChoice;
      case 'duel': return GameRound.duel;
      case 'memory': return GameRound.memory;
      case 'categories': return GameRound.categories;
      case 'surprise': return GameRound.surprise;
      default: return GameRound.flashQuiz;
    }
  }

  void _startGame(BuildContext context, String category) {
    final game = context.read<GameProvider>();
    final questions = Question.getRandomForGame(8, category, difficulty);
    if (questions.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Pas assez de questions pour cette catégorie'), backgroundColor: Colors.red),
      );
      return;
    }
    game.loadQuestions(questions);
    final roundOrder = questions.map((q) => _typeToRound(q.type)).toList();
    game.startGame(difficulty, roundOrder: roundOrder);
    AudioService().playTap();
    context.go('/quiz');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: QuizRoyaleTheme.gradientBackground,
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    IconButton(icon: const Icon(Icons.arrow_back, color: Colors.white70), onPressed: () => context.go('/solo')),
                    const Spacer(),
                    const Text('CHOISISSEZ UN THÈME', style: TextStyle(color: QuizRoyaleTheme.royalGold, fontSize: 18, fontWeight: FontWeight.bold, letterSpacing: 1)),
                    const Spacer(),
                    const SizedBox(width: 48),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
                margin: const EdgeInsets.symmetric(horizontal: 20),
                decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.08), borderRadius: BorderRadius.circular(12)),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.auto_awesome, color: QuizRoyaleTheme.royalGold, size: 18),
                    const SizedBox(width: 8),
                    Text('Niveau : $difficulty', style: const TextStyle(color: QuizRoyaleTheme.royalGold, fontSize: 14, fontWeight: FontWeight.bold)),
                    const SizedBox(width: 16),
                    const Text('8 questions', style: TextStyle(color: Colors.white54, fontSize: 14)),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Expanded(
                child: GridView.builder(
                  padding: const EdgeInsets.all(16),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2, crossAxisSpacing: 12, mainAxisSpacing: 12, childAspectRatio: 1.1,
                  ),
                  itemCount: _categories.length,
                  itemBuilder: (context, index) {
                    final cat = _categories[index];
                    final available = Question.getRandomForGame(1, cat['name'] as String, difficulty).length;
                    return GestureDetector(
                      onTap: available > 0 ? () => _startGame(context, cat['name'] as String) : null,
                      child: Container(
                        decoration: BoxDecoration(
                          color: (cat['color'] as Color).withValues(alpha: available > 0 ? 0.15 : 0.05),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: available > 0 ? (cat['color'] as Color).withValues(alpha: 0.4) : Colors.white12, width: 2),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(cat['icon'] as String, style: const TextStyle(fontSize: 36)),
                            const SizedBox(height: 6),
                            Text(cat['name'] as String, style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold)),
                            const SizedBox(height: 4),
                            Text(cat['desc'] as String, style: const TextStyle(color: Colors.white38, fontSize: 10), textAlign: TextAlign.center),
                            if (available == 0)
                              const Text('Indisponible', style: TextStyle(color: Colors.redAccent, fontSize: 10)),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
