import 'dart:math';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'package:quiz_royale/providers/game_provider.dart';
import 'package:quiz_royale/config/theme.dart';
import 'package:quiz_royale/models/question.dart';

class SurpriseScreen extends StatefulWidget {
  const SurpriseScreen({super.key});

  @override
  State<SurpriseScreen> createState() => _SurpriseScreenState();
}

class _SurpriseScreenState extends State<SurpriseScreen> with TickerProviderStateMixin {
  SurprisePhase _phase = SurprisePhase.effect;
  SurpriseEffect? _currentEffect;
  Question? _currentQuestion;
  String? _selectedAnswer;
  bool _showResult = false;
  bool? _isCorrect;
  int _effectPoints = 0;
  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;

  final _effects = <SurpriseEffect>[
    SurpriseEffect(name: 'BOOST ROYAL', desc: 'Gagnez 50 points bonus !', icon: '👑', type: EffectType.bonus, points: 50, color: QuizRoyaleTheme.royalGold),
    SurpriseEffect(name: 'RALLONGE', desc: 'Temps supplémentaire +15s', icon: '⏱️', type: EffectType.bonus, points: 0, color: Colors.green),
    SurpriseEffect(name: 'COMBO SAUVAGE', desc: 'Multiplicateur x3 activé !', icon: '🔥', type: EffectType.bonus, points: 0, color: Colors.orange),
    SurpriseEffect(name: 'VOL DE POINTS', desc: 'Vous volez 30 points à l\'adversaire !', icon: '🦅', type: EffectType.bonus, points: 30, color: QuizRoyaleTheme.teamBlue),
    SurpriseEffect(name: 'ÉCLAIR', desc: 'Question éclair ! 3 secondes', icon: '⚡', type: EffectType.malus, points: -5, color: Colors.yellowAccent),
    SurpriseEffect(name: 'DOUTE', desc: 'Toutes les réponses sont mélangées', icon: '🌀', type: EffectType.malus, points: -10, color: Colors.purpleAccent),
    SurpriseEffect(name: 'BROUILLARD', desc: 'Questions sans choix possibles', icon: '🌫️', type: EffectType.malus, points: -15, color: Colors.grey),
    SurpriseEffect(name: 'MALÉDICTION', desc: 'Perdez 25 points !', icon: '💀', type: EffectType.malus, points: -25, color: Colors.red),
  ];

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(vsync: this, duration: const Duration(milliseconds: 600))..repeat(reverse: true);
    _pulseAnimation = Tween<double>(begin: 0.95, end: 1.05).animate(_pulseController);
    _pickEffectAndQuestion();
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  void _pickEffectAndQuestion() {
    final random = Random();
    setState(() {
      _currentEffect = _effects[random.nextInt(_effects.length)];
      _effectPoints = _currentEffect!.points;
      _phase = SurprisePhase.effect;
    });
    _loadSurpriseQuestion();
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) setState(() => _phase = SurprisePhase.question);
    });
  }

  void _loadSurpriseQuestion() {
    final allQuestions = Question.getSampleQuestions();
    final surpriseQs = allQuestions.where((q) => q.type == 'surprise').toList();
    final random = Random();
    final q = surpriseQs.isNotEmpty ? surpriseQs[random.nextInt(surpriseQs.length)] : allQuestions[random.nextInt(allQuestions.length)];
    setState(() => _currentQuestion = q);
    context.read<GameProvider>().setCurrentQuestion(q);
    context.read<GameProvider>().startTimer(q.timeLimit);
  }

  void _submitAnswer(String answer) {
    if (_showResult || _currentQuestion == null) return;
    final game = context.read<GameProvider>();
    setState(() {
      _selectedAnswer = answer;
      _showResult = true;
      _isCorrect = answer == _currentQuestion!.correctAnswer;
    });
    game.cancelTimer();
    if (_isCorrect!) {
      game.submitAnswer(true);
      if (_effectPoints > 0) game.addScore(_effectPoints);
    } else {
      game.submitAnswer(false);
      if (_effectPoints < 0) {
        game.addScore(_effectPoints);
      }
    }
    Future.delayed(const Duration(seconds: 2), () {
      if (!mounted) return;
      game.nextRound();
      if (game.state == GameState.finished) {
        context.go('/finale');
      } else {
        switch (game.currentRound) {
          case GameRound.flashQuiz: case GameRound.trueOrFalse: case GameRound.multipleChoice:
            context.go('/quiz');
          case GameRound.duel: context.go('/duel');
          case GameRound.memory: context.go('/memory');
          case GameRound.categories: context.go('/categories');
          case GameRound.surprise: context.go('/surprise');
          case GameRound.finale: context.go('/finale');
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: QuizRoyaleTheme.gradientBackground,
        child: SafeArea(
          child: _phase == SurprisePhase.effect ? _buildEffectPhase() : _buildQuestionPhase(),
        ),
      ),
    );
  }

  Widget _buildEffectPhase() {
    if (_currentEffect == null) return const SizedBox();
    final isBonus = _currentEffect!.type == EffectType.bonus;
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text('DÉFI SURPRISE', style: TextStyle(color: QuizRoyaleTheme.royalGold, fontSize: 22, fontWeight: FontWeight.bold, letterSpacing: 2)),
          const SizedBox(height: 40),
          ScaleTransition(
            scale: _pulseAnimation,
            child: Container(
              width: 140, height: 140,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: _currentEffect!.color.withValues(alpha: 0.2),
                border: Border.all(color: _currentEffect!.color, width: 3),
                boxShadow: [BoxShadow(color: _currentEffect!.color.withValues(alpha: 0.4), blurRadius: 30, spreadRadius: 5)],
              ),
              child: Center(child: Text(_currentEffect!.icon, style: const TextStyle(fontSize: 56))),
            ),
          ),
          const SizedBox(height: 30),
                          Text(_currentEffect!.name, style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: _currentEffect!.color, letterSpacing: 1)),
          const SizedBox(height: 12),
          Text(_currentEffect!.desc, style: const TextStyle(fontSize: 16, color: Colors.white70)),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            decoration: BoxDecoration(color: (isBonus ? Colors.green : Colors.red).withValues(alpha: 0.2), borderRadius: BorderRadius.circular(20)),
            child: Text('${isBonus ? '+' : ''}${_currentEffect!.points}', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: isBonus ? Colors.greenAccent : Colors.redAccent)),
          ),
        ],
      ),
    );
  }

  Widget _buildQuestionPhase() {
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
              Text('QUESTION SURPRISE', style: const TextStyle(color: QuizRoyaleTheme.royalGold, fontSize: 16, fontWeight: FontWeight.bold)),
              Row(children: [
                const Icon(Icons.stars, color: QuizRoyaleTheme.royalGold, size: 22),
                const SizedBox(width: 4),
                Text('${game.score}', style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
              ]),
            ],
          ),
        ),
        _buildTimer(game),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                  decoration: BoxDecoration(color: QuizRoyaleTheme.royalPurple.withValues(alpha: 0.3), borderRadius: BorderRadius.circular(20), border: Border.all(color: QuizRoyaleTheme.royalGold, width: 1)),
                  child: Text(question.category.toUpperCase(), style: const TextStyle(color: QuizRoyaleTheme.royalGold, fontSize: 13, letterSpacing: 1)),
                ),
                const SizedBox(height: 20),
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
      ],
    );
  }

  Widget _buildTimer(GameProvider game) {
    final totalTime = _currentQuestion?.timeLimit ?? 10;
    final progress = game.timeRemaining / totalTime;
    final isUrgent = game.timeRemaining <= 3;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30),
      child: Column(children: [
        Container(width: 60, height: 60,
          decoration: BoxDecoration(shape: BoxShape.circle, color: isUrgent ? Colors.red.withValues(alpha: 0.2) : QuizRoyaleTheme.royalPurple.withValues(alpha: 0.2), border: Border.all(color: isUrgent ? Colors.red : QuizRoyaleTheme.royalGold, width: 3)),
          child: Center(child: Text('${game.timeRemaining}', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: isUrgent ? Colors.red : QuizRoyaleTheme.royalGold)))),
        const SizedBox(height: 6),
        ClipRRect(borderRadius: BorderRadius.circular(4), child: LinearProgressIndicator(value: progress, backgroundColor: Colors.white12, valueColor: AlwaysStoppedAnimation<Color>(isUrgent ? Colors.red : QuizRoyaleTheme.royalGold), minHeight: 4)),
      ]),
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
}

enum SurprisePhase { effect, question }

enum EffectType { bonus, malus }

class SurpriseEffect {
  final String name;
  final String desc;
  final String icon;
  final EffectType type;
  final int points;
  final Color color;
  const SurpriseEffect({required this.name, required this.desc, required this.icon, required this.type, required this.points, required this.color});
}
