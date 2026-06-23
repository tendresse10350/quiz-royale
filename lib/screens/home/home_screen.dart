import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:quiz_royale/config/theme.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with SingleTickerProviderStateMixin {
  late AnimationController _animController;
  late Animation<double> _fadeIn;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );
    _fadeIn = CurvedAnimation(parent: _animController, curve: Curves.easeIn);
    _animController.forward();
  }

  @override
  void dispose() {
    _animController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedBuilder(
        animation: _animController,
        builder: (context, _) {
          return Container(
            decoration: QuizRoyaleTheme.gradientBackground,
            child: SafeArea(
              child: Column(
                children: [
                  _buildTitle(),
                  const SizedBox(height: 20),
                  Expanded(
                    child: ListView(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      children: [
                        _buildModeButton(context, '🎯', 'MODE SOLO', QuizRoyaleTheme.royalGold, () => context.go('/solo'), 0),
                        _buildModeButton(context, '👥', 'MODE LOCAL', QuizRoyaleTheme.teamRed, () => context.go('/local'), 1),
                        _buildModeButton(context, '🌐', 'MULTIJOUEUR', QuizRoyaleTheme.teamBlue, () => context.go('/multiplayer'), 2),
                        _buildModeButton(context, '🏆', 'TOURNOI', QuizRoyaleTheme.royalPurple, () => context.go('/tournament'), 3),
                        _buildModeButton(context, '🎉', 'PARTY MODE', const Color(0xFFFF6F00), () => context.go('/party'), 4),
                      ],
                    ),
                  ),
                  _buildBottomBar(context),
                  const SizedBox(height: 10),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildTitle() {
    return FadeTransition(
      opacity: _fadeIn,
      child: SlideTransition(
        position: Tween<Offset>(begin: const Offset(0, -0.3), end: Offset.zero).animate(_animController),
        child: Padding(
          padding: const EdgeInsets.only(top: 30, bottom: 10),
          child: Column(
            children: [
              const Text('👑', style: TextStyle(fontSize: 60)),
              const SizedBox(height: 8),
              Text('QUIZ ROYALE', style: QuizRoyaleTheme.royalTitleStyle),
              const SizedBox(height: 8),
              Text('Le jeu de quiz ultime', style: TextStyle(fontSize: 16, color: Colors.white70, letterSpacing: 2)),
            ],
          ),
        ),
      ),
    );
  }

  double _buttonProgress(int index) {
    const double staggerDelay = 0.15;
    final double start = 0.15 + index * staggerDelay;
    final double value = (_animController.value - start) / (1.0 - start);
    return value.clamp(0.0, 1.0);
  }

  Widget _buildModeButton(BuildContext context, String emoji, String text, Color color, VoidCallback onTap, int index) {
    final double progress = _buttonProgress(index);
    return Opacity(
      opacity: progress,
      child: Transform.translate(
        offset: Offset(0, 40 * (1 - progress)),
        child: Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: GestureDetector(
            onTap: onTap,
            child: Container(
              height: 64,
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: color.withValues(alpha: 0.5), width: 2),
              ),
              child: Row(
                children: [
                  const SizedBox(width: 20),
                  Text(emoji, style: const TextStyle(fontSize: 28)),
                  const SizedBox(width: 16),
                  Text(text, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: color, letterSpacing: 1)),
                  const Spacer(),
                  Icon(Icons.arrow_forward_ios, color: color, size: 18),
                  const SizedBox(width: 16),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBottomBar(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      decoration: BoxDecoration(
        color: QuizRoyaleTheme.darkBackground.withValues(alpha: 0.8),
        borderRadius: BorderRadius.circular(20),
      ),
      margin: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildBottomItem(context, '👤', 'Profil', () => context.go('/profile')),
          _buildBottomItem(context, '🛒', 'Boutique', () => context.go('/shop')),
          _buildBottomItem(context, '👥', 'Amis', () => context.go('/friends')),
          _buildBottomItem(context, '🏅', 'Classement', () => context.go('/leaderboard')),
        ],
      ),
    );
  }

  Widget _buildBottomItem(BuildContext context, String emoji, String label, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(emoji, style: const TextStyle(fontSize: 22)),
          const SizedBox(height: 2),
          Text(label, style: const TextStyle(color: Colors.white70, fontSize: 11)),
        ],
      ),
    );
  }
}
