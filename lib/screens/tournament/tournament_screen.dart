import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'package:quiz_royale/config/theme.dart';
import 'package:quiz_royale/providers/game_provider.dart';
import 'package:quiz_royale/models/question.dart';

class TournamentScreen extends StatefulWidget {
  const TournamentScreen({super.key});

  @override
  State<TournamentScreen> createState() => _TournamentScreenState();
}

class _TournamentScreenState extends State<TournamentScreen> {
  int _selectedSize = 16;

  final _sizes = [8, 16, 32, 64];

  void _joinTournament() {
    final game = context.read<GameProvider>();
    final questions = Question.getSampleQuestions();
    game.loadQuestions(questions);
    game.startGame('Tournoi $_selectedSize');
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
              // Header
              Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    IconButton(icon: const Icon(Icons.arrow_back, color: Colors.white70), onPressed: () => context.go('/')),
                    const Spacer(),
                    const Text('🏆 TOURNOI', style: TextStyle(color: QuizRoyaleTheme.royalGold, fontSize: 22, fontWeight: FontWeight.bold, letterSpacing: 1)),
                    const Spacer(),
                    const SizedBox(width: 48),
                  ],
                ),
              ),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 30),
                child: Text('Élimination directe. Le dernier survivant remporte la gloire !', textAlign: TextAlign.center, style: TextStyle(color: Colors.white70, fontSize: 14)),
              ),
              const SizedBox(height: 30),
              // Player count selector
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 24),
                child: Align(alignment: Alignment.centerLeft, child: Text('Nombre de joueurs', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold))),
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: _sizes.map((size) {
                  final isSelected = _selectedSize == size;
                  return GestureDetector(
                    onTap: () => setState(() => _selectedSize = size),
                    child: Container(
                      width: 72,
                      height: 72,
                      margin: const EdgeInsets.symmetric(horizontal: 6),
                      decoration: BoxDecoration(
                        color: isSelected ? QuizRoyaleTheme.royalGold.withValues(alpha: 0.2) : Colors.white.withValues(alpha: 0.05),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: isSelected ? QuizRoyaleTheme.royalGold : Colors.white12, width: isSelected ? 2 : 1),
                      ),
                      child: Center(
                        child: Text('$size', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: isSelected ? QuizRoyaleTheme.royalGold : Colors.white)),
                      ),
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 40),
              // Bracket preview
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 20),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(color: QuizRoyaleTheme.surfaceCard, borderRadius: BorderRadius.circular(16)),
                child: Column(
                  children: [
                    _buildBracketRound('Huitièmes de finale', '$_selectedSize joueurs', Icons.people),
                    const Divider(color: Colors.white12),
                    _buildBracketRound('Quarts de finale', '${_selectedSize ~/ 2} joueurs', Icons.group),
                    const Divider(color: Colors.white12),
                    _buildBracketRound('Demi-finales', '${_selectedSize ~/ 4} joueurs', Icons.group_outlined),
                    const Divider(color: Colors.white12),
                    _buildBracketRound('Finale', '2 joueurs', Icons.stars),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              // Reward info
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 20),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(color: QuizRoyaleTheme.royalGold.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(12), border: Border.all(color: QuizRoyaleTheme.royalGold.withValues(alpha: 0.3))),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.monetization_on, color: QuizRoyaleTheme.royalGold),
                    SizedBox(width: 8),
                    Text('Récompense : 1000 Royals Coins + Titre exclusif', style: TextStyle(color: QuizRoyaleTheme.royalGold, fontSize: 14)),
                  ],
                ),
              ),
              const Spacer(),
              // Join button
              Padding(
                padding: const EdgeInsets.all(20),
                child: SizedBox(
                  width: double.infinity,
                  height: 60,
                  child: ElevatedButton(
                    onPressed: _joinTournament,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: QuizRoyaleTheme.royalGold,
                      foregroundColor: QuizRoyaleTheme.darkBackground,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    ),
                    child: const Text('REJOINDRE LE TOURNOI', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, letterSpacing: 1)),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBracketRound(String name, String info, IconData icon) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(icon, color: QuizRoyaleTheme.royalGold, size: 20),
          const SizedBox(width: 12),
          Text(name, style: const TextStyle(color: Colors.white, fontSize: 15)),
          const Spacer(),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
            decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(8)),
            child: Text(info, style: const TextStyle(color: Colors.white54, fontSize: 12)),
          ),
        ],
      ),
    );
  }
}
