import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'package:quiz_royale/config/theme.dart';
import 'package:quiz_royale/providers/game_provider.dart';
import 'package:quiz_royale/models/question.dart';

class PartyScreen extends StatefulWidget {
  const PartyScreen({super.key});

  @override
  State<PartyScreen> createState() => _PartyScreenState();
}

class _PartyScreenState extends State<PartyScreen> {
  int _playerCount = 8;
  final List<TextEditingController> _nameControllers = [];

  @override
  void initState() {
    super.initState();
    _updateControllers();
  }

  void _updateControllers() {
    while (_nameControllers.length < _playerCount) {
      _nameControllers.add(TextEditingController(text: 'Joueur ${_nameControllers.length + 1}'));
    }
    while (_nameControllers.length > _playerCount) {
      _nameControllers.removeLast().dispose();
    }
  }

  @override
  void dispose() {
    for (final c in _nameControllers) {
      c.dispose();
    }
    super.dispose();
  }

  void _startParty() {
    final game = context.read<GameProvider>();
    final questions = Question.getSampleQuestions();
    game.loadQuestions(questions);
    game.startGame('Party $_playerCount');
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
                    const Text('🎉 PARTY MODE', style: TextStyle(color: QuizRoyaleTheme.royalGold, fontSize: 22, fontWeight: FontWeight.bold, letterSpacing: 1)),
                    const Spacer(),
                    const SizedBox(width: 48),
                  ],
                ),
              ),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 30),
                child: Text('De 4 à 20 joueurs. Parfait pour les soirées entre amis !', textAlign: TextAlign.center, style: TextStyle(color: Colors.white70, fontSize: 14)),
              ),
              const SizedBox(height: 20),
              // Player count slider
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Nombre de joueurs', style: TextStyle(color: Colors.white, fontSize: 16)),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                          decoration: BoxDecoration(color: QuizRoyaleTheme.royalGold.withValues(alpha: 0.2), borderRadius: BorderRadius.circular(12)),
                          child: Text('$_playerCount', style: const TextStyle(color: QuizRoyaleTheme.royalGold, fontSize: 20, fontWeight: FontWeight.bold)),
                        ),
                      ],
                    ),
                    Slider(
                      value: _playerCount.toDouble(),
                      min: 4,
                      max: 20,
                      divisions: 16,
                      activeColor: QuizRoyaleTheme.royalGold,
                      inactiveColor: Colors.white12,
                      onChanged: (v) => setState(() {
                        _playerCount = v.round();
                        _updateControllers();
                      }),
                    ),
                  ],
                ),
              ),
              // Player names (scrollable)
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  itemCount: _playerCount,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                        decoration: BoxDecoration(
                          color: _getPlayerColor(index).withValues(alpha: 0.08),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: _getPlayerColor(index).withValues(alpha: 0.2)),
                        ),
                        child: Row(
                          children: [
                            Text(_getPlayerEmoji(index), style: const TextStyle(fontSize: 24)),
                            const SizedBox(width: 12),
                            Expanded(
                              child: TextField(
                                controller: _nameControllers[index],
                                style: TextStyle(color: _getPlayerColor(index), fontSize: 16),
                                decoration: InputDecoration(
                                  border: InputBorder.none,
                                  hintText: 'Joueur ${index + 1}',
                                  hintStyle: TextStyle(color: _getPlayerColor(index).withValues(alpha: 0.3)),
                                ),
                              ),
                            ),
                          ],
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
                    onPressed: _startParty,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFFF6F00),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    ),
                    child: const Text('🎉 COMMENCER LA FÊTE !', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, letterSpacing: 1)),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Color _getPlayerColor(int index) {
    final colors = [QuizRoyaleTheme.teamRed, QuizRoyaleTheme.teamBlue, Colors.green, Colors.orange, Colors.pink, Colors.cyan, QuizRoyaleTheme.royalPurple, Colors.teal, Colors.amber, Colors.indigo, Colors.lime, Colors.brown, Colors.deepOrange, Colors.blueGrey, Colors.yellow, Colors.deepPurple, Colors.lightBlue, Colors.lightGreen, Colors.pinkAccent, Colors.greenAccent];
    return colors[index % colors.length];
  }

  String _getPlayerEmoji(int index) {
    final emojis = ['🦸', '🧙', '🦄', '🐉', '🦁', '🦅', '🐺', '🦊', '🐻', '🐼', '🐨', '🦖', '🐧', '🦋', '🐙', '🦈', '🐲', '🦭', '🐯', '🦚'];
    return emojis[index % emojis.length];
  }
}
