import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'package:quiz_royale/providers/game_provider.dart';
import 'package:quiz_royale/config/theme.dart';

enum MemoryPhase { memorization, recall, result }

class MemoryScreen extends StatefulWidget {
  const MemoryScreen({super.key});

  @override
  State<MemoryScreen> createState() => _MemoryScreenState();
}

class _MemoryScreenState extends State<MemoryScreen> with TickerProviderStateMixin {
  MemoryPhase _phase = MemoryPhase.memorization;
  int _currentItemIndex = 0;
  List<String> _memoryItems = [];
  List<String> _distractors = [];
  final List<String> _selectedItems = [];
  late AnimationController _itemAnimController;
  late Animation<double> _itemAnimation;
  int _correctCount = 0;

  @override
  void initState() {
    super.initState();
    _itemAnimController = AnimationController(vsync: this, duration: const Duration(milliseconds: 500));
    _itemAnimation = CurvedAnimation(parent: _itemAnimController, curve: Curves.easeOutBack);
    _prepareMemoryItems();
  }

  void _routeToCurrentRound(GameProvider game) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      switch (game.currentRound) {
        case GameRound.flashQuiz: case GameRound.trueOrFalse: case GameRound.multipleChoice:
          context.go('/quiz');
        case GameRound.duel: context.go('/duel');
        case GameRound.memory: context.go('/memory');
        case GameRound.categories: context.go('/categories');
        case GameRound.surprise: context.go('/surprise');
        case GameRound.finale: context.go('/finale');
      }
    });
  }

  void _prepareMemoryItems() {
    _memoryItems = ['🍎 Pomme', '🚗 Voiture', '🌍 Terre', '🎵 Musique', '⭐ Étoile', '💎 Diamant', '👑 Couronne'];
    _distractors = ['🐶 Chien', '🏠 Maison', '📚 Livre', '✈️ Avion', '🌺 Fleur', '🍕 Pizza', '🎸 Guitare'];
    _startMemorization();
  }

  void _startMemorization() {
    _currentItemIndex = 0;
    _showCurrentItem();
  }

  void _showCurrentItem() {
    if (_currentItemIndex >= _memoryItems.length) {
      Future.delayed(const Duration(seconds: 1), () {
        if (mounted) setState(() => _phase = MemoryPhase.recall);
      });
      return;
    }
    _itemAnimController.forward(from: 0);
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        setState(() => _currentItemIndex++);
        _showCurrentItem();
      }
    });
  }

  void _selectItem(String item) {
    if (_selectedItems.contains(item)) return;
    setState(() => _selectedItems.add(item));
  }

  void _validateAnswers() {
    _correctCount = 0;
    for (int i = 0; i < _selectedItems.length && i < _memoryItems.length; i++) {
      if (_selectedItems[i] == _memoryItems[i]) _correctCount++;
    }
    setState(() => _phase = MemoryPhase.result);
    final game = context.read<GameProvider>();
    for (int i = 0; i < _correctCount; i++) {
      game.submitAnswer(true);
    }
  }

  @override
  void dispose() {
    _itemAnimController.dispose();
    super.dispose();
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
                    IconButton(icon: const Icon(Icons.arrow_back, color: Colors.white70), onPressed: () => context.go('/')),
                    const Spacer(),
                    const Text('MANCHE MÉMOIRE', style: TextStyle(color: QuizRoyaleTheme.royalGold, fontSize: 18, fontWeight: FontWeight.bold, letterSpacing: 1)),
                    const Spacer(),
                    Consumer<GameProvider>(
                      builder: (context, game, _) => Text('${game.score}', style: const TextStyle(color: Colors.white, fontSize: 18)),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: _phase == MemoryPhase.memorization
                    ? _buildMemorizationPhase()
                    : _phase == MemoryPhase.recall
                        ? _buildRecallPhase()
                        : _buildResultPhase(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMemorizationPhase() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text('PHASE DE MÉMORISATION', style: TextStyle(fontSize: 16, color: Colors.white70, letterSpacing: 2)),
        const SizedBox(height: 8),
        Text('Regardez attentivement...', style: TextStyle(fontSize: 14, color: Colors.white38)),
        const SizedBox(height: 40),
        if (_currentItemIndex < _memoryItems.length)
          ScaleTransition(
            scale: _itemAnimation,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 30),
              decoration: BoxDecoration(
                color: QuizRoyaleTheme.surfaceCard,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: QuizRoyaleTheme.royalGold.withValues(alpha: 0.3)),
              ),
              child: Text(
                _memoryItems[_currentItemIndex],
                style: const TextStyle(fontSize: 36, fontWeight: FontWeight.bold, color: Colors.white),
              ),
            ),
          )
        else
          const Text('Préparez-vous...', style: TextStyle(fontSize: 24, color: Colors.white70)),
        const SizedBox(height: 40),
        Text('${_currentItemIndex + 1} / ${_memoryItems.length}', style: const TextStyle(color: Colors.white38)),
      ],
    );
  }

  Widget _buildRecallPhase() {
    final allItems = [..._memoryItems, ..._distractors]..shuffle();
    return Column(
      children: [
        const Text('Sélectionnez les items dans le bon ordre !', style: TextStyle(color: Colors.white70, fontSize: 16)),
        const SizedBox(height: 12),
        Text('${_selectedItems.length} / ${_memoryItems.length} sélectionnés', style: TextStyle(color: Colors.white38)),
        const SizedBox(height: 12),
        Expanded(
          child: GridView.builder(
            padding: const EdgeInsets.all(16),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3, crossAxisSpacing: 10, mainAxisSpacing: 10, childAspectRatio: 1.3),
            itemCount: allItems.length,
            itemBuilder: (context, index) {
              final isSelected = _selectedItems.contains(allItems[index]);
              return GestureDetector(
                onTap: isSelected ? null : () => _selectItem(allItems[index]),
                child: Container(
                  decoration: BoxDecoration(
                    color: isSelected ? Colors.green.withValues(alpha: 0.2) : QuizRoyaleTheme.surfaceCard,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: isSelected ? Colors.green : Colors.white24, width: isSelected ? 2 : 1),
                  ),
                  child: Center(child: Text(allItems[index], style: TextStyle(fontSize: 16, color: isSelected ? Colors.greenAccent : Colors.white))),
                ),
              );
            },
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(16),
          child: SizedBox(
            width: double.infinity,
            height: 56,
            child: ElevatedButton(
              onPressed: _selectedItems.length == _memoryItems.length ? _validateAnswers : null,
              style: ElevatedButton.styleFrom(backgroundColor: QuizRoyaleTheme.royalGold, foregroundColor: QuizRoyaleTheme.darkBackground, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))),
              child: const Text('VALIDER', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildResultPhase() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(_correctCount == _memoryItems.length ? '🌟 PARFAIT !' : 'RÉSULTATS', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: _correctCount == _memoryItems.length ? QuizRoyaleTheme.royalGold : Colors.white)),
          const SizedBox(height: 30),
          Text('$_correctCount / ${_memoryItems.length} correctes', style: const TextStyle(fontSize: 48, fontWeight: FontWeight.bold, color: Colors.white)),
          const SizedBox(height: 10),
          Text('Points gagnés : ${_correctCount * 25}', style: const TextStyle(fontSize: 20, color: QuizRoyaleTheme.royalGold)),
          const SizedBox(height: 40),
          SizedBox(
            width: 200,
            height: 56,
            child: ElevatedButton(
              onPressed: () {
                final game = context.read<GameProvider>();
                game.nextRound();
                if (game.state == GameState.finished) {
                  context.go('/finale');
                } else {
                  _routeToCurrentRound(game);
                }
              },
              style: ElevatedButton.styleFrom(backgroundColor: QuizRoyaleTheme.royalGold, foregroundColor: QuizRoyaleTheme.darkBackground, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))),
              child: const Text('CONTINUER', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ),
          ),
        ],
      ),
    );
  }
}
