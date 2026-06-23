import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'package:quiz_royale/config/theme.dart';
import 'package:quiz_royale/providers/user_provider.dart';

class MultiplayerScreen extends StatefulWidget {
  const MultiplayerScreen({super.key});

  @override
  State<MultiplayerScreen> createState() => _MultiplayerScreenState();
}

class _MultiplayerScreenState extends State<MultiplayerScreen> with SingleTickerProviderStateMixin {
  bool _searching = false;
  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(vsync: this, duration: const Duration(milliseconds: 1200))..repeat(reverse: true);
    _pulseAnimation = Tween<double>(begin: 0.6, end: 1.0).animate(_pulseController);
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  void _startSearch() {
    setState(() => _searching = true);
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        setState(() => _searching = false);
        context.go('/quiz');
      }
    });
  }

  void _cancelSearch() {
    setState(() => _searching = false);
  }

  @override
  Widget build(BuildContext context) {
    final user = context.watch<UserProvider>().currentUser;
    return Scaffold(
      body: Container(
        decoration: QuizRoyaleTheme.gradientBackground,
        child: SafeArea(
          child: _searching ? _buildSearchingUI() : Column(
            children: [
              // Header
              Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    IconButton(icon: const Icon(Icons.arrow_back, color: Colors.white70), onPressed: () => context.go('/')),
                    const Spacer(),
                    const Text('🌐 MULTIJOUEUR', style: TextStyle(color: QuizRoyaleTheme.royalGold, fontSize: 22, fontWeight: FontWeight.bold, letterSpacing: 1)),
                    const Spacer(),
                    const SizedBox(width: 48),
                  ],
                ),
              ),
              // Player info
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 20),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(color: QuizRoyaleTheme.surfaceCard, borderRadius: BorderRadius.circular(16)),
                child: Row(
                  children: [
                    const Text('👤', style: TextStyle(fontSize: 36)),
                    const SizedBox(width: 12),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(user?.pseudo ?? 'Joueur', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
                        Text('Niveau ${user?.level ?? 1} • ${user?.xp ?? 0} XP', style: const TextStyle(color: Colors.white54, fontSize: 13)),
                      ],
                    ),
                    const Spacer(),
                    const Icon(Icons.wifi, color: Colors.green, size: 20),
                  ],
                ),
              ),
              const SizedBox(height: 30),
              // Mode buttons
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _buildModeCard('⚡', 'Quick Play', 'Partie rapide aléatoire', QuizRoyaleTheme.royalGold, _startSearch),
                      const SizedBox(height: 12),
                      _buildModeCard('🏅', 'Classé', 'Matchmaking basé sur le niveau', QuizRoyaleTheme.teamBlue, _startSearch),
                      const SizedBox(height: 12),
                      _buildModeCard('👥', 'Entre Amis', 'Invitez des amis à rejoindre', QuizRoyaleTheme.royalPurple, () => context.go('/friends')),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildModeCard(String emoji, String title, String desc, Color color, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: color.withValues(alpha: 0.3), width: 2),
        ),
        child: Row(
          children: [
            Text(emoji, style: const TextStyle(fontSize: 28)),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: color)),
                  Text(desc, style: const TextStyle(color: Colors.white54, fontSize: 13)),
                ],
              ),
            ),
            Icon(Icons.arrow_forward_ios, color: color, size: 18),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchingUI() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          AnimatedBuilder(
            animation: _pulseAnimation,
            builder: (context, child) => Opacity(
              opacity: _pulseAnimation.value,
              child: const Text('🔍', style: TextStyle(fontSize: 80)),
            ),
          ),
          const SizedBox(height: 30),
          AnimatedBuilder(
            animation: _pulseAnimation,
            builder: (context, child) => Text(
              'RECHERCHE D\'ADVERSAIRE',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: QuizRoyaleTheme.royalGold.withValues(alpha: _pulseAnimation.value),
                letterSpacing: 2,
              ),
            ),
          ),
          const SizedBox(height: 8),
          const Text('Annuller la recherche', style: TextStyle(color: Colors.white38, fontSize: 14)),
          const SizedBox(height: 40),
          SizedBox(
            width: 200,
            height: 50,
            child: ElevatedButton(
              onPressed: _cancelSearch,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red.withValues(alpha: 0.2),
                foregroundColor: Colors.redAccent,
                side: const BorderSide(color: Colors.redAccent),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: const Text('ANNULER', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            ),
          ),
        ],
      ),
    );
  }
}
