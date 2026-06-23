import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'package:quiz_royale/config/theme.dart';
import 'package:quiz_royale/providers/game_provider.dart';
import 'package:quiz_royale/models/question.dart';
import 'package:quiz_royale/widgets/confetti_widget.dart';
import 'package:quiz_royale/services/audio_service.dart';

enum FinalePhase { memorization, recall, result }

class FinaleScreen extends StatefulWidget {
  const FinaleScreen({super.key});

  @override
  State<FinaleScreen> createState() => _FinaleScreenState();
}

class _FinaleScreenState extends State<FinaleScreen> with TickerProviderStateMixin {
  FinalePhase _phase = FinalePhase.memorization;
  int _currentQuestionIndex = 0;
  final List<String?> _answers = [];
  late AnimationController _glowController;
  late Animation<double> _glowAnimation;
  int _correctCount = 0;
  final int _totalQuestions = 10;

  final List<Question> _finaleQuestions = [];

  @override
  void initState() {
    super.initState();
    _glowController = AnimationController(vsync: this, duration: const Duration(seconds: 2))..repeat(reverse: true);
    _glowAnimation = Tween<double>(begin: 0.5, end: 1.0).animate(_glowController);
    _answers.addAll(List.filled(_totalQuestions, null));
    _loadFinaleQuestions();
  }

  void _loadFinaleQuestions() {
    final samples = Question.getSampleQuestions();
    _finaleQuestions.addAll(samples.take(_totalQuestions));
    _startMemorization();
  }

  void _startMemorization() {
    _currentQuestionIndex = 0;
    _showQuestion();
  }

  void _showQuestion() {
    if (_currentQuestionIndex >= _finaleQuestions.length) {
      Future.delayed(const Duration(seconds: 2), () {
        if (mounted) setState(() => _phase = FinalePhase.recall);
      });
      return;
    }
    Future.delayed(const Duration(seconds: 5), () {
      if (mounted && _phase == FinalePhase.memorization) {
        setState(() => _currentQuestionIndex++);
        _showQuestion();
      }
    });
  }

  void _answerQuestion(String answer, int index) {
    setState(() => _answers[index] = answer);
    Future.delayed(const Duration(milliseconds: 300), () {
      if (mounted && _phase == FinalePhase.recall) {
        if (_currentQuestionIndex < _totalQuestions - 1) {
          setState(() => _currentQuestionIndex++);
        } else {
          _calculateResults();
        }
      }
    });
  }

  void _calculateResults() {
    _correctCount = 0;
    for (int i = 0; i < _totalQuestions && i < _finaleQuestions.length; i++) {
      if (_answers[i] == _finaleQuestions[i].correctAnswer) _correctCount++;
    }
    setState(() => _phase = FinalePhase.result);
  }

  @override
  void dispose() {
    _glowController.dispose();
    super.dispose();
  }

  String _getJackpotMultiplier() {
    if (_correctCount >= 10) return '×3 JACKPOT !!!';
    if (_correctCount >= 9) return '×2';
    if (_correctCount >= 8) return '×1.5';
    return 'Gain normal';
  }

  String _getJackpotEmoji() {
    if (_correctCount >= 10) return '👑👑👑';
    if (_correctCount >= 9) return '👑👑';
    if (_correctCount >= 8) return '👑';
    return '💪';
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
                    if (_phase != FinalePhase.result)
                      IconButton(icon: const Icon(Icons.arrow_back, color: Colors.white70), onPressed: () => context.go('/')),
                    const Spacer(),
                    const Text('👑 DÉFI ROYAL 👑', style: TextStyle(color: QuizRoyaleTheme.royalGold, fontSize: 18, fontWeight: FontWeight.bold, letterSpacing: 1)),
                    const Spacer(),
                  ],
                ),
              ),
              _buildPhaseIndicator(),
              Expanded(child: _buildPhaseContent()),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPhaseIndicator() {
    final phaseText = _phase == FinalePhase.memorization ? 'PHASE 1 : MÉMORISEZ' : _phase == FinalePhase.recall ? 'PHASE 2 : RÉPONDEZ' : 'RÉSULTATS FINAUX';
    final color = _phase == FinalePhase.memorization ? Colors.cyan : _phase == FinalePhase.recall ? Colors.orange : QuizRoyaleTheme.royalGold;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      margin: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(color: color.withValues(alpha: 0.15), borderRadius: BorderRadius.circular(20), border: Border.all(color: color, width: 1)),
      child: Text(phaseText, style: TextStyle(color: color, fontSize: 14, fontWeight: FontWeight.bold, letterSpacing: 1)),
    );
  }

  Widget _buildPhaseContent() {
    switch (_phase) {
      case FinalePhase.memorization:
        return _buildMemorizationPhase();
      case FinalePhase.recall:
        return _buildRecallPhase();
      case FinalePhase.result:
        return _buildResultPhase();
    }
  }

  Widget _buildMemorizationPhase() {
    if (_currentQuestionIndex >= _finaleQuestions.length) {
      return const Center(child: Text('Mémorisation terminée !', style: TextStyle(fontSize: 24, color: Colors.white)));
    }
    final q = _finaleQuestions[_currentQuestionIndex];
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(30),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Question ${_currentQuestionIndex + 1}', style: const TextStyle(color: Colors.white38, fontSize: 16)),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(color: QuizRoyaleTheme.royalPurple.withValues(alpha: 0.3), borderRadius: BorderRadius.circular(12)),
              child: Text(q.category.toUpperCase(), style: const TextStyle(color: QuizRoyaleTheme.royalGold, fontSize: 12)),
            ),
            const SizedBox(height: 30),
            AnimatedBuilder(
              animation: _glowAnimation,
              builder: (context, child) => Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: QuizRoyaleTheme.surfaceCard,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: QuizRoyaleTheme.royalGold.withValues(alpha: _glowAnimation.value), width: 2),
                  boxShadow: [BoxShadow(color: QuizRoyaleTheme.royalGold.withValues(alpha: _glowAnimation.value * 0.3), blurRadius: 20)],
                ),
                child: Column(
                  children: [
                    Text(q.questionText, textAlign: TextAlign.center, style: const TextStyle(fontSize: 20, color: Colors.white, height: 1.4)),
                    const SizedBox(height: 16),
                    if (q.correctAnswer.isNotEmpty)
                      Text('✅ ${q.correctAnswer}', style: TextStyle(fontSize: 18, color: Colors.greenAccent)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 30),
            ...List.generate(_totalQuestions, (i) {
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 2),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 24, height: 24,
                      decoration: BoxDecoration(shape: BoxShape.circle, color: i <= _currentQuestionIndex ? QuizRoyaleTheme.royalGold : Colors.white12),
                      child: Center(child: Text('${i + 1}', style: TextStyle(fontSize: 10, color: i <= _currentQuestionIndex ? Colors.black : Colors.white38))),
                    ),
                  ],
                ),
              );
            }),
          ],
        ),
      ),
    );
  }

  Widget _buildRecallPhase() {
    if (_currentQuestionIndex >= _finaleQuestions.length) {
      return const Center(child: Text('Chargement...'));
    }
    final q = _finaleQuestions[_currentQuestionIndex];
    final answers = q.allAnswers;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          Text('Question ${_currentQuestionIndex + 1} / $_totalQuestions', style: const TextStyle(color: QuizRoyaleTheme.royalGold, fontSize: 18)),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(color: QuizRoyaleTheme.surfaceCard, borderRadius: BorderRadius.circular(16)),
            child: Text(q.questionText, textAlign: TextAlign.center, style: const TextStyle(fontSize: 18, color: Colors.white)),
          ),
          const SizedBox(height: 24),
          ...answers.map((answer) {
            final isSelected = _answers[_currentQuestionIndex] == answer;
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: GestureDetector(
                onTap: () => _answerQuestion(answer, _currentQuestionIndex),
                child: Container(
                  width: double.infinity,
                  height: 56,
                  decoration: BoxDecoration(
                    color: isSelected ? QuizRoyaleTheme.royalGold.withValues(alpha: 0.2) : Colors.white.withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: isSelected ? QuizRoyaleTheme.royalGold : Colors.white24, width: isSelected ? 2 : 1),
                  ),
                  child: Center(child: Text(answer, style: TextStyle(fontSize: 16, color: isSelected ? QuizRoyaleTheme.royalGold : Colors.white))),
                ),
              ),
            );
          }),
          const SizedBox(height: 20),
          Wrap(
            spacing: 6,
            children: List.generate(_totalQuestions, (i) {
              return Container(
                width: 30, height: 30,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: _answers[i] != null ? QuizRoyaleTheme.royalGold : (i == _currentQuestionIndex ? Colors.orange : Colors.white12),
                ),
                child: Center(child: Text('${i + 1}', style: TextStyle(fontSize: 12, color: _answers[i] != null ? Colors.black : Colors.white38))),
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _buildResultPhase() {
    final multiplier = _getJackpotMultiplier();
    final isJackpot = _correctCount >= 10;
    if (isJackpot) AudioService().playVictory();
    return Stack(
      children: [
        ConfettiWidget(play: isJackpot || _correctCount >= 7),
        Center(
          child: Padding(
            padding: const EdgeInsets.all(30),
            child: AnimatedBuilder(
              animation: _glowAnimation,
              builder: (context, child) => Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(_getJackpotEmoji(), style: const TextStyle(fontSize: 48)),
                  const SizedBox(height: 16),
                  Text(isJackpot ? '💥 JACKPOT ! 💥' : 'DÉFI ROYAL TERMINÉ', style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: isJackpot ? QuizRoyaleTheme.royalGold : Colors.white)),
                  const SizedBox(height: 30),
                  Container(
                    padding: const EdgeInsets.all(30),
                    decoration: BoxDecoration(
                      color: QuizRoyaleTheme.surfaceCard,
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(color: QuizRoyaleTheme.royalGold.withValues(alpha: _glowAnimation.value), width: 2),
                      boxShadow: isJackpot ? [BoxShadow(color: QuizRoyaleTheme.royalGold.withValues(alpha: _glowAnimation.value * 0.5), blurRadius: 40, spreadRadius: 10)] : null,
                    ),
                    child: Column(
                      children: [
                        const Text('SCORE FINAL', style: TextStyle(color: Colors.white38, fontSize: 14)),
                        const SizedBox(height: 8),
                        Text('$_correctCount / $_totalQuestions', style: const TextStyle(fontSize: 56, fontWeight: FontWeight.bold, color: QuizRoyaleTheme.royalGold)),
                        const SizedBox(height: 16),
                        Text('Multiplicateur : $multiplier', style: const TextStyle(fontSize: 20, color: Colors.white, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 8),
                        Consumer<GameProvider>(
                          builder: (context, game, _) => Text('Points : ${game.score}', style: const TextStyle(fontSize: 24, color: QuizRoyaleTheme.royalGold)),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 40),
                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: ElevatedButton(
                      onPressed: () {
                        context.read<GameProvider>().endGame();
                        context.go('/');
                      },
                      style: ElevatedButton.styleFrom(backgroundColor: QuizRoyaleTheme.royalGold, foregroundColor: QuizRoyaleTheme.darkBackground, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))),
                      child: const Text('RETOUR À L\'ACCUEIL', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
