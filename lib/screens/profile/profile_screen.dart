import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'package:quiz_royale/config/theme.dart';
import 'package:quiz_royale/providers/user_provider.dart';
import 'package:quiz_royale/services/achievement_service.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = context.watch<UserProvider>();
    final u = user.currentUser;
    if (u == null) {
      return Scaffold(
        body: Container(
          decoration: QuizRoyaleTheme.gradientBackground,
          child: const Center(child: Text('Aucun utilisateur', style: TextStyle(color: Colors.white70))),
        ),
      );
    }
    return Scaffold(
      body: Container(
        decoration: QuizRoyaleTheme.gradientBackground,
        child: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              children: [
                // Header
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      IconButton(icon: const Icon(Icons.arrow_back, color: Colors.white70), onPressed: () => context.go('/')),
                      const Spacer(),
                      const Text('👤 PROFIL', style: TextStyle(color: QuizRoyaleTheme.royalGold, fontSize: 22, fontWeight: FontWeight.bold, letterSpacing: 1)),
                      const Spacer(),
                      IconButton(icon: const Icon(Icons.settings, color: Colors.white38), onPressed: () {}),
                    ],
                  ),
                ),
                // Avatar section
                _buildAvatarSection(context, user, u),
                const SizedBox(height: 20),
                // Stats
                _buildStatsGrid(u),
                const SizedBox(height: 20),
                // Coins
                _buildCoinsCard(u),
                const SizedBox(height: 20),
                // Frame selection
                _buildFrameSection(context, user),
                const SizedBox(height: 20),
                // Achievements
                _buildAchievementsSection(),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAvatarSection(BuildContext context, UserProvider user, dynamic u) {
    final frameColor = _getFrameColor(user.selectedFrame);
    return Column(
      children: [
        Container(
          width: 100,
          height: 100,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: frameColor, width: 4),
            boxShadow: [BoxShadow(color: frameColor.withValues(alpha: 0.3), blurRadius: 15, spreadRadius: 2)],
          ),
          child: CircleAvatar(
            backgroundColor: QuizRoyaleTheme.darkBackground,
            child: Text('👑', style: TextStyle(fontSize: 40)),
          ),
        ),
        const SizedBox(height: 12),
        Text(u.pseudo, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white)),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          margin: const EdgeInsets.only(top: 4),
          decoration: BoxDecoration(color: frameColor.withValues(alpha: 0.2), borderRadius: BorderRadius.circular(12), border: Border.all(color: frameColor, width: 1)),
          child: Text(u.title, style: TextStyle(color: frameColor, fontSize: 14)),
        ),
        const SizedBox(height: 16),
        // XP bar
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 40),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Niveau ${u.level}', style: const TextStyle(color: Colors.white70, fontSize: 14)),
                  Text('${u.xp}/${u.xpToNextLevel} XP', style: const TextStyle(color: QuizRoyaleTheme.royalGold, fontSize: 14)),
                ],
              ),
              const SizedBox(height: 6),
              ClipRRect(
                borderRadius: BorderRadius.circular(6),
                child: LinearProgressIndicator(
                  value: u.xp / (u.xpToNextLevel),
                  backgroundColor: Colors.white12,
                  valueColor: const AlwaysStoppedAnimation<Color>(QuizRoyaleTheme.royalGold),
                  minHeight: 8,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildStatsGrid(dynamic u) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: [
          _buildStatCard('🎮', 'Parties', '${u.totalGames}'),
          _buildStatCard('🏆', 'Victoires', '${u.wins}'),
          _buildStatCard('📊', 'Win Rate', '${(u.winRate * 100).toInt()}%'),
          _buildStatCard('🎯', 'Précision', '${(u.accuracy * 100).toInt()}%'),
        ],
      ),
    );
  }

  Widget _buildStatCard(String emoji, String label, String value) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(color: QuizRoyaleTheme.surfaceCard, borderRadius: BorderRadius.circular(12)),
        child: Column(
          children: [
            Text(emoji, style: const TextStyle(fontSize: 24)),
            const SizedBox(height: 4),
            Text(value, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)),
            Text(label, style: const TextStyle(color: Colors.white38, fontSize: 10)),
          ],
        ),
      ),
    );
  }

  Widget _buildCoinsCard(dynamic u) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: QuizRoyaleTheme.royalGold.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: QuizRoyaleTheme.royalGold.withValues(alpha: 0.3)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text('🪙', style: TextStyle(fontSize: 28)),
          const SizedBox(width: 12),
          Text('${u.royalsCoinsBalance}', style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: QuizRoyaleTheme.royalGold)),
          const SizedBox(width: 8),
          const Text('Royals Coins', style: TextStyle(color: Colors.white54, fontSize: 16)),
        ],
      ),
    );
  }

  Widget _buildFrameSection(BuildContext context, UserProvider user) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Cadre d\'avatar', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          ...['Bronze', 'Argent', 'Or', 'Royal'].map((frame) {
            final isSelected = user.selectedFrame == frame;
            final color = _getFrameColor(frame);
            final price = UserProvider.framePrices[frame] ?? 0;
            final isUnlocked = user.unlockedFrames.contains(frame);
            return Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: GestureDetector(
                onTap: () {
                  if (isUnlocked) user.setSelectedFrame(frame);
                },
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: isSelected ? color.withValues(alpha: 0.15) : Colors.white.withValues(alpha: 0.05),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: isSelected ? color : Colors.white12, width: isSelected ? 2 : 1),
                  ),
                  child: Row(
                    children: [
                      Container(width: 24, height: 24, decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: color, width: 3))),
                      const SizedBox(width: 12),
                      Text(frame, style: TextStyle(fontSize: 16, color: isSelected ? color : Colors.white, fontWeight: isSelected ? FontWeight.bold : FontWeight.normal)),
                      const Spacer(),
                      if (isUnlocked && isSelected) const Icon(Icons.check_circle, color: Colors.green, size: 20)
                      else if (isUnlocked) const Text('Débloqué', style: TextStyle(color: Colors.green, fontSize: 12))
                      else Text('$price 🪙', style: const TextStyle(color: Colors.white38, fontSize: 12)),
                    ],
                  ),
                ),
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildAchievementsSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Succès', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          ...Achievement.all.map((a) {
            return Container(
              margin: const EdgeInsets.only(bottom: 8),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(color: QuizRoyaleTheme.surfaceCard, borderRadius: BorderRadius.circular(12)),
              child: Row(
                children: [
                  Text(a.icon, style: const TextStyle(fontSize: 24)),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(a.name, style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold)),
                        Text(a.description, style: const TextStyle(color: Colors.white38, fontSize: 11)),
                      ],
                    ),
                  ),
                  const Icon(Icons.lock_outline, color: Colors.white24, size: 18),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }

  Color _getFrameColor(String frame) {
    switch (frame) {
      case 'Argent': return Colors.grey;
      case 'Or': return QuizRoyaleTheme.royalGold;
      case 'Royal': return QuizRoyaleTheme.royalPurple;
      default: return Colors.brown;
    }
  }
}
