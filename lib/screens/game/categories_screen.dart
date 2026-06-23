import 'dart:math';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'package:quiz_royale/providers/game_provider.dart';
import 'package:quiz_royale/config/theme.dart';
import 'package:quiz_royale/models/question.dart';

class CategoriesScreen extends StatefulWidget {
  const CategoriesScreen({super.key});

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> with TickerProviderStateMixin {
  String? _selectedCategory;
  Question? _currentQuestion;
  String? _selectedAnswer;
  bool _showResult = false;
  bool? _isCorrect;
  int _questionIndex = 0;
  int _categoryScore = 0;
  bool _roundComplete = false;
  late AnimationController _slideController;
  late Animation<Offset> _slideAnimation;

  final _categories = [
    {'name': 'Culture générale', 'icon': '🌍', 'color': const Color(0xFF4CAF50)},
    {'name': 'Histoire', 'icon': '📜', 'color': const Color(0xFFFF9800)},
    {'name': 'Sciences', 'icon': '🔬', 'color': const Color(0xFF2196F3)},
    {'name': 'Géographie', 'icon': '🗺️', 'color': const Color(0xFF9C27B0)},
    {'name': 'Sport', 'icon': '⚽', 'color': const Color(0xFFE53935)},
    {'name': 'Cinéma', 'icon': '🎬', 'color': const Color(0xFF795548)},
    {'name': 'Musique', 'icon': '🎵', 'color': const Color(0xFFE91E63)},
    {'name': 'Technologie', 'icon': '💻', 'color': const Color(0xFF00BCD4)},
    {'name': 'Afrique', 'icon': '🌍', 'color': const Color(0xFFFF5722)},
    {'name': 'Jeux vidéo', 'icon': '🎮', 'color': const Color(0xFF673AB7)},
  ];

  @override
  void initState() {
    super.initState();
    _slideController = AnimationController(vsync: this, duration: const Duration(milliseconds: 400));
    _slideAnimation = Tween<Offset>(begin: const Offset(1, 0), end: Offset.zero).animate(CurvedAnimation(parent: _slideController, curve: Curves.easeOutCubic));
  }

  @override
  void dispose() {
    _slideController.dispose();
    super.dispose();
  }

  void _selectCategory(String category) {
    setState(() {
      _selectedCategory = category;
      _questionIndex = 0;
      _categoryScore = 0;
      _roundComplete = false;
    });
    _loadCategoryQuestion();
    _slideController.forward(from: 0);
  }

  void _loadCategoryQuestion() {
    final game = context.read<GameProvider>();
    final allQuestions = Question.getSampleQuestions();
    final catQuestions = allQuestions.where((q) => q.category == _selectedCategory).toList();
    if (catQuestions.isEmpty) {
      setState(() => _roundComplete = true);
      return;
    }
    final random = Random();
    final q = catQuestions[random.nextInt(catQuestions.length)];
    setState(() => _currentQuestion = q);
    game.setCurrentQuestion(q);
    game.startTimer(q.timeLimit);
  }

  void _submitAnswer(String answer) {
    if (_showResult || _currentQuestion == null) return;
    final game = context.read<GameProvider>();
    setState(() {
      _selectedAnswer = answer;
      _showResult = true;
      _isCorrect = answer == _currentQuestion!.correctAnswer;
      if (_isCorrect!) {
        _categoryScore += _currentQuestion!.points;
        game.submitAnswer(true);
      } else {
        game.submitAnswer(false);
      }
    });
    game.cancelTimer();

    Future.delayed(const Duration(seconds: 2), () {
      if (!mounted) return;
      setState(() {
        _questionIndex++;
        _selectedAnswer = null;
        _showResult = false;
        _isCorrect = null;
      });
      _slideController.forward(from: 0);
      if (_questionIndex >= 3) {
        setState(() => _roundComplete = true);
      } else {
        _loadCategoryQuestion();
      }
    });
  }

  void _continueToNextRound() {
    final game = context.read<GameProvider>();
    game.nextRound();
    _routeToCurrentRound(game);
  }

  void _routeToCurrentRound(GameProvider game) {
    if (game.state == GameState.finished) {
      context.go('/finale');
      return;
    }
    switch (game.currentRound) {
      case GameRound.flashQuiz:
      case GameRound.trueOrFalse:
      case GameRound.multipleChoice:
        context.go('/quiz');
      case GameRound.duel:
        context.go('/duel');
      case GameRound.memory:
        context.go('/memory');
      case GameRound.categories:
        context.go('/categories');
      case GameRound.surprise:
        context.go('/surprise');
      case GameRound.finale:
        context.go('/finale');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: QuizRoyaleTheme.gradientBackground,
        child: SafeArea(
          child: _roundComplete ? _buildResultScreen() : _selectedCategory == null ? _buildSelectionScreen() : _buildQuizScreen(),
        ),
      ),
    );
  }

  Widget _buildSelectionScreen() {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              IconButton(icon: const Icon(Icons.arrow_back, color: Colors.white70), onPressed: () => context.go('/')),
              const Spacer(),
              const Text('MANCHE CATÉGORIES', style: TextStyle(color: QuizRoyaleTheme.royalGold, fontSize: 18, fontWeight: FontWeight.bold, letterSpacing: 1)),
              const Spacer(),
              Consumer<GameProvider>(builder: (context, game, _) => Text('${game.score}', style: const TextStyle(color: Colors.white, fontSize: 18))),
            ],
          ),
        ),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 24),
          child: Text('Choisissez votre thème !', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
        ),
        const SizedBox(height: 8),
        const Text('3 questions sur le thème sélectionné', style: TextStyle(color: Colors.white54, fontSize: 14)),
        const SizedBox(height: 20),
        Expanded(
          child: GridView.builder(
            padding: const EdgeInsets.all(16),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, crossAxisSpacing: 12, mainAxisSpacing: 12, childAspectRatio: 1.3),
            itemCount: _categories.length,
            itemBuilder: (context, index) {
              final cat = _categories[index];
              return GestureDetector(
                onTap: () => _selectCategory(cat['name'] as String),
                child: Container(
                  decoration: BoxDecoration(
                    color: (cat['color'] as Color).withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: (cat['color'] as Color).withValues(alpha: 0.4), width: 2),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(cat['icon'] as String, style: const TextStyle(fontSize: 36)),
                      const SizedBox(height: 8),
                      Text(cat['name'] as String, style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildQuizScreen() {
    if (_currentQuestion == null) return const Center(child: CircularProgressIndicator(color: QuizRoyaleTheme.royalGold));
    final game = context.watch<GameProvider>();
    final question = _currentQuestion!;
    final isTrueFalse = question.type == 'true_false';

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const SizedBox(width: 48),
              Text('Question ${_questionIndex + 1}/3', style: const TextStyle(color: QuizRoyaleTheme.royalGold, fontSize: 16, fontWeight: FontWeight.bold)),
              Row(
                children: [
                  const Icon(Icons.stars, color: QuizRoyaleTheme.royalGold, size: 22),
                  const SizedBox(width: 4),
                  Text('${game.score + _categoryScore}', style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                ],
              ),
            ],
          ),
        ),
        _buildTimer(game),
        const SizedBox(height: 20),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
          decoration: BoxDecoration(color: QuizRoyaleTheme.royalPurple.withValues(alpha: 0.3), borderRadius: BorderRadius.circular(20), border: Border.all(color: QuizRoyaleTheme.royalGold, width: 1)),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(_getCategoryEmoji(question.category), style: const TextStyle(fontSize: 16)),
              const SizedBox(width: 6),
              Text(question.category.toUpperCase(), style: const TextStyle(color: QuizRoyaleTheme.royalGold, fontSize: 13, letterSpacing: 1)),
            ],
          ),
        ),
        const SizedBox(height: 20),
        Expanded(
          child: SlideTransition(
            position: _slideAnimation,
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  Text(question.questionText, textAlign: TextAlign.center, style: const TextStyle(fontSize: 20, color: Colors.white, height: 1.4)),
                  const SizedBox(height: 30),
                  if (isTrueFalse)
                    Row(children: [
                      Expanded(child: _buildAnswerButton('VRAI', Colors.green, question)),
                      const SizedBox(width: 16),
                      Expanded(child: _buildAnswerButton('FAUX', Colors.red, question)),
                    ])
                  else
                    Column(children: question.allAnswers.map((a) => Padding(padding: const EdgeInsets.only(bottom: 10), child: _buildAnswerButton(a, QuizRoyaleTheme.royalPurple, question))).toList()),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTimer(GameProvider game) {
    final totalTime = _currentQuestion?.timeLimit ?? 10;
    final progress = game.timeRemaining / totalTime;
    final isUrgent = game.timeRemaining <= 3;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30),
      child: Column(
        children: [
          Container(
            width: 60, height: 60,
            decoration: BoxDecoration(shape: BoxShape.circle, color: isUrgent ? Colors.red.withValues(alpha: 0.2) : QuizRoyaleTheme.royalPurple.withValues(alpha: 0.2), border: Border.all(color: isUrgent ? Colors.red : QuizRoyaleTheme.royalGold, width: 3)),
            child: Center(child: Text('${game.timeRemaining}', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: isUrgent ? Colors.red : QuizRoyaleTheme.royalGold))),
          ),
          const SizedBox(height: 6),
          ClipRRect(borderRadius: BorderRadius.circular(4), child: LinearProgressIndicator(value: progress, backgroundColor: Colors.white12, valueColor: AlwaysStoppedAnimation<Color>(isUrgent ? Colors.red : QuizRoyaleTheme.royalGold), minHeight: 4)),
        ],
      ),
    );
  }

  Widget _buildAnswerButton(String text, Color color, Question question) {
    final isSelected = _selectedAnswer == text;
    Color bgColor = color.withValues(alpha: 0.2);
    if (_showResult && isSelected) bgColor = _isCorrect! ? Colors.green.withValues(alpha: 0.3) : Colors.red.withValues(alpha: 0.3);
    return GestureDetector(
      onTap: () => _submitAnswer(text),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: double.infinity, height: 65,
        decoration: BoxDecoration(color: bgColor, borderRadius: BorderRadius.circular(12), border: Border.all(color: _showResult && isSelected ? (_isCorrect! ? Colors.green : Colors.red) : color.withValues(alpha: 0.5), width: 2)),
        child: Center(child: Text(text, textAlign: TextAlign.center, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: _showResult && isSelected ? (_isCorrect! ? Colors.greenAccent : Colors.redAccent) : Colors.white))),
      ),
    );
  }

  Widget _buildResultScreen() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text('MANCHE CATÉGORIES TERMINÉE', style: TextStyle(color: QuizRoyaleTheme.royalGold, fontSize: 22, fontWeight: FontWeight.bold, letterSpacing: 1)),
          const SizedBox(height: 30),
          Text(_getResultEmoji(), style: const TextStyle(fontSize: 64)),
          const SizedBox(height: 20),
          Text('$_categoryScore points gagnés', style: const TextStyle(fontSize: 36, fontWeight: FontWeight.bold, color: Colors.white)),
          const SizedBox(height: 8),
          Text('Catégorie: $_selectedCategory', style: const TextStyle(color: Colors.white54, fontSize: 16)),
          const SizedBox(height: 40),
          SizedBox(
            width: 220, height: 56,
            child: ElevatedButton(
              onPressed: _continueToNextRound,
              style: ElevatedButton.styleFrom(backgroundColor: QuizRoyaleTheme.royalGold, foregroundColor: QuizRoyaleTheme.darkBackground, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))),
              child: const Text('CONTINUER', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ),
          ),
        ],
      ),
    );
  }

  String _getCategoryEmoji(String cat) {
    for (final c in _categories) {
      if (c['name'] == cat) return c['icon'] as String;
    }
    return '📚';
  }

  String _getResultEmoji() {
    if (_categoryScore >= 40) return '🏆';
    if (_categoryScore >= 20) return '⭐';
    if (_categoryScore > 0) return '👍';
    return '💪';
  }
}
