import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'package:quiz_royale/config/theme.dart';
import 'package:quiz_royale/providers/user_provider.dart';

class ShopScreen extends StatefulWidget {
  const ShopScreen({super.key});

  @override
  State<ShopScreen> createState() => _ShopScreenState();
}

class _ShopScreenState extends State<ShopScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  bool _rewardLoading = false;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _watchRewardVideo(UserProvider user) {
    if (_rewardLoading) return;
    setState(() => _rewardLoading = true);
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => AlertDialog(
        backgroundColor: QuizRoyaleTheme.darkSurface,
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const CircularProgressIndicator(color: QuizRoyaleTheme.royalGold),
            const SizedBox(height: 16),
            const Text('Lecture de la vidéo...', style: TextStyle(color: Colors.white)),
            const SizedBox(height: 8),
            const Text('🏆', style: TextStyle(fontSize: 40)),
          ],
        ),
      ),
    );
    Future.delayed(const Duration(seconds: 3), () {
      if (!mounted) return;
      Navigator.of(context).pop();
      user.addRoyalsCoins(50);
      setState(() => _rewardLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('+50 🪙 reçus ! Merci d\'avoir regardé !'), backgroundColor: Colors.green),
      );
    });
  }

  void _buyItem(BuildContext context, UserProvider user, String name, int price, String type) {
    if (!user.canAfford(price)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Pas assez de Royals Coins !'), backgroundColor: Colors.red),
      );
      return;
    }
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: QuizRoyaleTheme.darkSurface,
        title: const Text('Confirmer l\'achat', style: TextStyle(color: Colors.white)),
        content: Text('Acheter $name pour $price 🪙 ?', style: const TextStyle(color: Colors.white70)),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('ANNULER', style: TextStyle(color: Colors.white38))),
          ElevatedButton(
            onPressed: () {
              user.spendRoyalsCoins(price);
              if (type == 'avatar') { user.unlockAvatar(name); } else if (type == 'frame') { user.unlockFrame(name); } else if (type == 'title') { user.unlockTitle(name); }
              Navigator.pop(ctx);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('$name acheté !'), backgroundColor: Colors.green),
              );
            },
            style: ElevatedButton.styleFrom(backgroundColor: QuizRoyaleTheme.royalGold, foregroundColor: QuizRoyaleTheme.darkBackground),
            child: const Text('ACHETER'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final user = context.watch<UserProvider>();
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
                    const Text('🛒 BOUTIQUE', style: TextStyle(color: QuizRoyaleTheme.royalGold, fontSize: 22, fontWeight: FontWeight.bold, letterSpacing: 1)),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(color: QuizRoyaleTheme.royalGold.withValues(alpha: 0.2), borderRadius: BorderRadius.circular(16)),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Text('🪙', style: TextStyle(fontSize: 16)),
                          const SizedBox(width: 4),
                          Text('${user.currentUser?.royalsCoinsBalance ?? 0}', style: const TextStyle(color: QuizRoyaleTheme.royalGold, fontSize: 16, fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              // Tabs
              TabBar(
                controller: _tabController,
                labelColor: QuizRoyaleTheme.royalGold,
                unselectedLabelColor: Colors.white38,
                indicatorColor: QuizRoyaleTheme.royalGold,
                tabs: const [
                  Tab(text: 'AVATARS', icon: Icon(Icons.face, size: 20)),
                  Tab(text: 'CADRES', icon: Icon(Icons.crop_square, size: 20)),
                  Tab(text: 'TITRES', icon: Icon(Icons.auto_awesome, size: 20)),
                  Tab(text: 'VIDÉO', icon: Icon(Icons.play_circle, size: 20)),
                ],
              ),
              Expanded(
                child: TabBarView(
                  controller: _tabController,
                  children: [
                    _buildAvatarTab(context, user),
                    _buildFrameTab(context, user),
                    _buildTitleTab(context, user),
                    _buildRewardTab(context, user),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAvatarTab(BuildContext context, UserProvider user) {
    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.85,
      ),
      itemCount: UserProvider.avatarPrices.length,
      itemBuilder: (context, index) {
        final entry = UserProvider.avatarPrices.entries.elementAt(index);
        final name = entry.key;
        final price = entry.value;
        final isOwned = user.unlockedAvatars.contains(name);
        final emojis = {'default': '😀', 'chef': '👨‍🍳', 'ninja': '🥷', 'pirate': '🏴‍☠️', 'robot': '🤖', 'sorcier': '🧙', 'dragon': '🐉', 'royal': '👑'};
        return Container(
          decoration: BoxDecoration(
            color: isOwned ? QuizRoyaleTheme.surfaceCard : Colors.white.withValues(alpha: 0.05),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: isOwned ? QuizRoyaleTheme.royalGold.withValues(alpha: 0.3) : Colors.white12),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(emojis[name] ?? '😀', style: const TextStyle(fontSize: 48)),
              const SizedBox(height: 8),
              Text(name == 'default' ? 'Par défaut' : name[0].toUpperCase() + name.substring(1), style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold)),
              const SizedBox(height: 4),
              if (isOwned)
                const Text('Possédé', style: TextStyle(color: Colors.green, fontSize: 12))
              else
                Text('$price 🪙', style: const TextStyle(color: QuizRoyaleTheme.royalGold, fontSize: 12)),
              const SizedBox(height: 4),
              if (!isOwned)
                SizedBox(
                  width: 80,
                  height: 28,
                  child: ElevatedButton(
                    onPressed: () => _buyItem(context, user, name, price, 'avatar'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: QuizRoyaleTheme.royalGold,
                      foregroundColor: QuizRoyaleTheme.darkBackground,
                      padding: EdgeInsets.zero,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    ),
                    child: const Text('ACHETER', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildFrameTab(BuildContext context, UserProvider user) {
    final frames = {'Bronze': 0, 'Argent': 500, 'Or': 2000, 'Royal': 10000};
    return ListView(
      padding: const EdgeInsets.all(16),
      children: frames.entries.map((entry) {
        final isOwned = user.unlockedFrames.contains(entry.key);
        final colors = {'Bronze': Colors.brown, 'Argent': Colors.grey, 'Or': QuizRoyaleTheme.royalGold, 'Royal': QuizRoyaleTheme.royalPurple};
        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: isOwned ? QuizRoyaleTheme.surfaceCard : Colors.white.withValues(alpha: 0.05),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: (colors[entry.key] ?? Colors.grey).withValues(alpha: 0.3)),
          ),
          child: Row(
            children: [
              Container(width: 40, height: 40, decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: colors[entry.key] ?? Colors.grey, width: 4))),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(entry.key, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
                    Text(entry.value == 0 ? 'Gratuit' : '${entry.value} 🪙', style: const TextStyle(color: Colors.white54, fontSize: 13)),
                  ],
                ),
              ),
              if (isOwned)
                const Text('✓ Possédé', style: TextStyle(color: Colors.green, fontSize: 14))
              else if (entry.value == 0)
                ElevatedButton(
                  onPressed: () => user.unlockFrame(entry.key),
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.green, foregroundColor: Colors.white, padding: const EdgeInsets.symmetric(horizontal: 16)),
                  child: const Text('DÉBLOQUER'),
                )
              else
                ElevatedButton(
                  onPressed: entry.value == 0 ? null : () => _buyItem(context, user, entry.key, entry.value, 'frame'),
                  style: ElevatedButton.styleFrom(backgroundColor: QuizRoyaleTheme.royalGold, foregroundColor: QuizRoyaleTheme.darkBackground),
                  child: const Text('ACHETER'),
                ),
            ],
          ),
        );
      }).toList(),
    );
  }

  Widget _buildTitleTab(BuildContext context, UserProvider user) {
    final titles = ['Débutant', 'Apprenti Quiz', 'Maître du Savoir', 'Génie', 'Légende Vivante', 'Le King du Quiz', 'Cerveau d\'Acier'];
    final prices = [0, 200, 500, 1000, 3000, 5000, 10000];
    return ListView(
      padding: const EdgeInsets.all(16),
      children: List.generate(titles.length, (index) {
        final isOwned = user.unlockedTitles.contains(titles[index]);
        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: isOwned ? QuizRoyaleTheme.surfaceCard : Colors.white.withValues(alpha: 0.05),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: isOwned ? QuizRoyaleTheme.royalGold.withValues(alpha: 0.3) : Colors.white12),
          ),
          child: Row(
            children: [
              Text(['🎯', '📖', '🧠', '💡', '🏆', '👑', '🧬'][index], style: const TextStyle(fontSize: 28)),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(titles[index], style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)),
                    Text(prices[index] == 0 ? 'Gratuit' : '${prices[index]} 🪙', style: const TextStyle(color: Colors.white54, fontSize: 12)),
                  ],
                ),
              ),
              if (isOwned)
                const Text('✓', style: TextStyle(color: Colors.green, fontSize: 20))
              else if (prices[index] == 0)
                ElevatedButton(
                  onPressed: () => user.unlockTitle(titles[index]),
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.green, foregroundColor: Colors.white, padding: const EdgeInsets.symmetric(horizontal: 16)),
                  child: const Text('DÉBLOQUER'),
                )
              else
                ElevatedButton(
                  onPressed: () => _buyItem(context, user, titles[index], prices[index], 'title'),
                  style: ElevatedButton.styleFrom(backgroundColor: QuizRoyaleTheme.royalGold, foregroundColor: QuizRoyaleTheme.darkBackground),
                  child: const Text('ACHETER'),
                ),
            ],
          ),
        );
      }),
    );
  }

  Widget _buildRewardTab(BuildContext context, UserProvider user) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('🏆', style: TextStyle(fontSize: 80)),
            const SizedBox(height: 24),
            const Text('VIDÉOS RÉCOMPENSÉES', style: TextStyle(color: QuizRoyaleTheme.royalGold, fontSize: 22, fontWeight: FontWeight.bold, letterSpacing: 1)),
            const SizedBox(height: 12),
            const Text('Regardez une courte publicité et gagnez des Royals Coins gratuits !', textAlign: TextAlign.center, style: TextStyle(color: Colors.white70, fontSize: 15)),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              decoration: BoxDecoration(color: QuizRoyaleTheme.royalGold.withValues(alpha: 0.2), borderRadius: BorderRadius.circular(16), border: Border.all(color: QuizRoyaleTheme.royalGold)),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('🪙', style: TextStyle(fontSize: 24)),
                  SizedBox(width: 8),
                  Text('+50', style: TextStyle(color: QuizRoyaleTheme.royalGold, fontSize: 28, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              height: 60,
              child: ElevatedButton.icon(
                onPressed: _rewardLoading ? null : () => _watchRewardVideo(user),
                icon: _rewardLoading
                    ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2, color: QuizRoyaleTheme.darkBackground))
                    : const Icon(Icons.play_circle_fill, size: 28),
                label: Text(_rewardLoading ? 'CHARGEMENT...' : 'REGARDER UNE VIDÉO', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: QuizRoyaleTheme.royalGold,
                  foregroundColor: QuizRoyaleTheme.darkBackground,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                ),
              ),
            ),
            const SizedBox(height: 16),
            const Text('Disponible toutes les 30 minutes', style: TextStyle(color: Colors.white38, fontSize: 12)),
          ],
        ),
      ),
    );
  }
}
