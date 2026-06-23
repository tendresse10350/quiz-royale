import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'package:quiz_royale/providers/game_provider.dart';
import 'package:quiz_royale/config/theme.dart';

class DuelScreen extends StatefulWidget {
  const DuelScreen({super.key});

  @override
  State<DuelScreen> createState() => _DuelScreenState();
}

class _DuelScreenState extends State<DuelScreen> with SingleTickerProviderStateMixin {
  DuelPhase _phase = DuelPhase.reading;
  bool _buzzed = false;
  bool _showAnswers = false;
  String? _selectedAnswer;
  bool _showResult = false;
  bool? _isCorrect;
  late AnimationController _buzzController;
  late Animation<double> _buzzAnimation;

  @override
  void initState() {
    super.initState();
    _buzzController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    _buzzAnimation = Tween<double>(begin: 1.0, end: 1.15).animate(
      CurvedAnimation(parent: _buzzController, curve: Curves.elasticInOut),
    );
    _startReadingPhase();
  }

  void _startReadingPhase() {
    _phase = DuelPhase.reading;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final game = context.read<GameProvider>();
      game.startTimer(10);
    });
    Future.delayed(const Duration(seconds: 4), () {
      if (!mounted) return;
      setState(() => _phase = DuelPhase.buzzer);
    });
  }

  @override
  void dispose() {
    _buzzController.dispose();
    super.dispose();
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

  void _buzz() {
    if (_buzzed || _phase != DuelPhase.buzzer) return;
    setState(() {
      _buzzed = true;
      _showAnswers = false;
    });
    _buzzController.forward().then((_) => _buzzController.reverse());
    Future.delayed(const Duration(milliseconds: 500), () {
      if (!mounted) return;
      setState(() => _showAnswers = true);
    });
  }

  void _submitAnswer(String answer, String correctAnswer, GameProvider game) {
    if (_showResult) return;
    setState(() {
      _selectedAnswer = answer;
      _showResult = true;
      _isCorrect = answer == correctAnswer;
    });
    game.submitAnswer(_isCorrect!);
    game.stopTimer();
    Future.delayed(const Duration(seconds: 2), () {
      if (!mounted) return;
      game.nextRound();
      if (game.state == GameState.finished) {
        context.go('/finale');
      } else {
        _routeToCurrentRound(game);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<GameProvider>(
      builder: (context, game, _) {
        final question = game.currentQuestion;
        return Scaffold(
          body: Container(
            decoration: QuizRoyaleTheme.gradientBackground,
            child: SafeArea(
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          children: [
                            const Text('🔴', style: TextStyle(fontSize: 30)),
                            const Text('ROUGE', style: TextStyle(color: QuizRoyaleTheme.teamRed, fontWeight: FontWeight.bold)),
                            Text('${game.teamRed?.score ?? 0} pts', style: const TextStyle(color: Colors.white70)),
                          ],
                        ),
                        const Column(
                          children: [
                            SizedBox(height: 4),
                            Text('DUEL', style: TextStyle(color: QuizRoyaleTheme.royalGold, fontSize: 22, fontWeight: FontWeight.bold, letterSpacing: 2)),
                          ],
                        ),
                        Column(
                          children: [
                            const Text('🔵', style: TextStyle(fontSize: 30)),
                            const Text('BLEU', style: TextStyle(color: QuizRoyaleTheme.teamBlue, fontWeight: FontWeight.bold)),
                            Text('${game.teamBlue?.score ?? 0} pts', style: const TextStyle(color: Colors.white70)),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const Divider(color: Colors.white24),
                  Expanded(
                    child: Center(
                      child: question == null
                          ? const Text('Pas de question', style: TextStyle(color: Colors.white70))
                          : _phase == DuelPhase.reading
                              ? _buildReadingPhase(question)
                              : _phase == DuelPhase.buzzer && !_buzzed
                                  ? _buildReadingPhase(question)
                                  : _showAnswers
                                      ? _buildAnswers(question, game)
                                      : _buildBuzzer(),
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

  Widget _buildReadingPhase(dynamic question) {
    final game = context.read<GameProvider>();
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            question.category?.toUpperCase() ?? '',
            style: const TextStyle(color: QuizRoyaleTheme.royalGold, fontSize: 13, letterSpacing: 2),
          ),
          const SizedBox(height: 24),
          Text(
            question.questionText ?? '',
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 22, color: Colors.white, height: 1.5, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 32),
          if (_phase == DuelPhase.reading) ...[
            const Text('LISEZ LA QUESTION...', style: TextStyle(color: Colors.white38, fontSize: 14, letterSpacing: 2)),
            const SizedBox(height: 8),
            TweenAnimationBuilder<int>(
              tween: IntTween(begin: 4, end: 0),
              duration: const Duration(seconds: 4),
              builder: (context, value, _) {
                return Text('${value}s', style: const TextStyle(color: QuizRoyaleTheme.royalGold, fontSize: 36, fontWeight: FontWeight.bold));
              },
            ),
          ] else ...[
            const Text('PRÊT À BUZZER?', style: TextStyle(color: Colors.greenAccent, fontSize: 16, letterSpacing: 2)),
            const SizedBox(height: 8),
            Text('${game.timeRemaining}s', style: const TextStyle(color: QuizRoyaleTheme.royalGold, fontSize: 24, fontWeight: FontWeight.bold)),
          ],
        ],
      ),
    );
  }

  Widget _buildBuzzer() {
    return GestureDetector(
      onTap: _buzz,
      child: ScaleTransition(
        scale: _buzzAnimation,
        child: Container(
          width: 200,
          height: 200,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: const RadialGradient(colors: [Colors.red, Colors.redAccent, Colors.deepOrange]),
            boxShadow: [
              BoxShadow(color: Colors.red.withValues(alpha: 0.5), blurRadius: 30, spreadRadius: 5),
            ],
          ),
          child: Center(
            child: Text(
              _buzzed ? 'BUZZÉ !' : 'BUZZER!',
              style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.white, letterSpacing: 2),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAnswers(dynamic question, GameProvider game) {
    final answers = question.allAnswers as List<String>;
    return Padding(
      padding: const EdgeInsets.all(20),
      child: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              decoration: BoxDecoration(color: QuizRoyaleTheme.royalPurple.withValues(alpha: 0.3), borderRadius: BorderRadius.circular(20), border: Border.all(color: QuizRoyaleTheme.royalGold, width: 1)),
              child: Text(question.category?.toUpperCase() ?? '', style: const TextStyle(color: QuizRoyaleTheme.royalGold, fontSize: 13)),
            ),
            const SizedBox(height: 16),
            Text(question.questionText ?? '', textAlign: TextAlign.center, style: const TextStyle(fontSize: 18, color: Colors.white70, height: 1.4)),
            const SizedBox(height: 24),
            ...List.generate(answers.length, (i) {
              final isSelected = _selectedAnswer == answers[i];
              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: GestureDetector(
                  onTap: () => _submitAnswer(answers[i], question.correctAnswer ?? '', game),
                  child: Container(
                    width: double.infinity,
                    height: 56,
                    decoration: BoxDecoration(
                      color: isSelected && _showResult
                          ? (_isCorrect! ? Colors.green.withValues(alpha: 0.3) : Colors.red.withValues(alpha: 0.3))
                          : Colors.white.withValues(alpha: 0.08),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: isSelected && _showResult ? (_isCorrect! ? Colors.green : Colors.red) : Colors.white24, width: 2),
                    ),
                    child: Center(child: Text(answers[i], style: const TextStyle(fontSize: 16, color: Colors.white))),
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}

enum DuelPhase { reading, buzzer }
