import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'package:quiz_royale/providers/game_provider.dart';
import 'package:quiz_royale/config/theme.dart';
import 'package:quiz_royale/models/question.dart';
import 'package:quiz_royale/services/audio_service.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> with TickerProviderStateMixin {
  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;
  String? _selectedAnswer;
  bool _showResult = false;
  bool? _isCorrect;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    )..repeat(reverse: true);
    _pulseAnimation = Tween<double>(begin: 0.95, end: 1.05).animate(_pulseController);
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  void _submitAnswer(String answer, Question question, GameProvider game) {
    if (_showResult) return;
    setState(() {
      _selectedAnswer = answer;
      _showResult = true;
      _isCorrect = answer == question.correctAnswer;
    });
    game.cancelTimer();
    game.submitAnswer(_isCorrect!);
    if (_isCorrect!) { AudioService().playCorrect(); } else { AudioService().playWrong(); }

    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        setState(() {
          _selectedAnswer = null;
          _showResult = false;
          _isCorrect = null;
        });
        game.nextRound();
        _routeToCurrentRound(game);
      }
    });
  }

  void _routeToCurrentRound(GameProvider game) {
    if (game.state == GameState.finished) {
      context.go('/finale');
      return;
    }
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

  @override
  Widget build(BuildContext context) {
    return Consumer<GameProvider>(
      builder: (context, game, _) {
        final question = game.currentQuestion;
        if (question == null) {
          return Scaffold(
            body: Container(
              decoration: QuizRoyaleTheme.gradientBackground,
              child: const Center(child: CircularProgressIndicator(color: QuizRoyaleTheme.royalGold)),
            ),
          );
        }

        final isTrueFalse = question.type == 'true_false';

        return Scaffold(
          body: Container(
            decoration: QuizRoyaleTheme.gradientBackground,
            child: SafeArea(
              child: Column(
                children: [
                  _buildTopBar(game, question),
                  _buildTimer(game),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                            decoration: BoxDecoration(
                              color: QuizRoyaleTheme.royalPurple.withValues(alpha: 0.3),
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(color: QuizRoyaleTheme.royalGold, width: 1),
                            ),
                            child: Text(question.category.toUpperCase(), style: const TextStyle(color: QuizRoyaleTheme.royalGold, fontSize: 13, letterSpacing: 1)),
                          ),
                          const SizedBox(height: 20),
                          Text(
                            question.questionText,
                            textAlign: TextAlign.center,
                            style: const TextStyle(fontSize: 20, color: Colors.white, height: 1.4),
                          ),
                          const SizedBox(height: 30),
                          if (isTrueFalse)
                            _buildTrueFalseButtons(question, game)
                          else
                            _buildMultipleChoiceButtons(question, game),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildTopBar(GameProvider game, Question question) {
    final roundNames = {GameRound.flashQuiz: 'FLASH QUIZ', GameRound.trueOrFalse: 'VRAI OU FAUX', GameRound.multipleChoice: 'CHOIX MULTIPLE'};
    final roundName = roundNames[game.currentRound] ?? 'QUIZ';

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.white70),
            onPressed: () { game.cancelTimer(); context.go('/'); },
          ),
          Text(roundName, style: const TextStyle(color: QuizRoyaleTheme.royalGold, fontSize: 18, fontWeight: FontWeight.bold, letterSpacing: 1)),
          Row(
            children: [
              const Icon(Icons.stars, color: QuizRoyaleTheme.royalGold, size: 22),
              const SizedBox(width: 4),
              Text('${game.score}', style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(width: 12),
              if (game.combo > 1)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(color: Colors.orange, borderRadius: BorderRadius.circular(12)),
                  child: Text('x${game.combo}', style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold)),
                ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTimer(GameProvider game) {
    final totalTime = game.currentQuestion?.timeLimit ?? 10;
    final progress = game.timeRemaining / totalTime;
    final isUrgent = game.timeRemaining <= 3;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30),
      child: Column(
        children: [
          AnimatedBuilder(
            animation: _pulseAnimation,
            builder: (context, child) => Transform.scale(
              scale: isUrgent ? _pulseAnimation.value : 1.0,
              child: Container(
                width: 70,
                height: 70,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isUrgent ? Colors.red.withValues(alpha: 0.2) : QuizRoyaleTheme.royalPurple.withValues(alpha: 0.2),
                  border: Border.all(color: isUrgent ? Colors.red : QuizRoyaleTheme.royalGold, width: 3),
                ),
                child: Center(
                  child: Text(
                    '${game.timeRemaining}',
                    style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: isUrgent ? Colors.red : QuizRoyaleTheme.royalGold),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: progress,
              backgroundColor: Colors.white12,
              valueColor: AlwaysStoppedAnimation<Color>(isUrgent ? Colors.red : QuizRoyaleTheme.royalGold),
              minHeight: 4,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTrueFalseButtons(Question question, GameProvider game) {
    return Row(
      children: [
        Expanded(child: _buildAnswerButton('VRAI', Colors.green, question, game)),
        const SizedBox(width: 16),
        Expanded(child: _buildAnswerButton('FAUX', Colors.red, question, game)),
      ],
    );
  }

  Widget _buildMultipleChoiceButtons(Question question, GameProvider game) {
    final answers = question.allAnswers;
    return Column(
      children: [
        Row(
          children: [
            Expanded(child: _buildAnswerButton(answers[0], QuizRoyaleTheme.teamBlue, question, game)),
            const SizedBox(width: 12),
            Expanded(child: _buildAnswerButton(answers[1], QuizRoyaleTheme.royalPurple, question, game)),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(child: _buildAnswerButton(answers[2], Colors.orange, question, game)),
            const SizedBox(width: 12),
            Expanded(child: _buildAnswerButton(answers[3], QuizRoyaleTheme.teamRed, question, game)),
          ],
        ),
      ],
    );
  }

  Widget _buildAnswerButton(String text, Color color, Question question, GameProvider game) {
    final isSelected = _selectedAnswer == text;
    Color bgColor = color.withValues(alpha: 0.2);
    if (_showResult && isSelected) {
      bgColor = _isCorrect! ? Colors.green.withValues(alpha: 0.3) : Colors.red.withValues(alpha: 0.3);
    }

    return GestureDetector(
      onTap: () => _submitAnswer(text, question, game),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: double.infinity,
        height: 70,
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: _showResult && isSelected
                ? (_isCorrect! ? Colors.green : Colors.red)
                : color.withValues(alpha: 0.5),
            width: 2,
          ),
        ),
        child: Center(
          child: Text(
            text,
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: _showResult && isSelected ? (_isCorrect! ? Colors.greenAccent : Colors.redAccent) : Colors.white),
          ),
        ),
      ),
    );
  }
}
