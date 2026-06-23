import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:quiz_royale/config/theme.dart';

class LeaderboardScreen extends StatefulWidget {
  const LeaderboardScreen({super.key});

  @override
  State<LeaderboardScreen> createState() => _LeaderboardScreenState();
}

class _LeaderboardScreenState extends State<LeaderboardScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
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
                    const Text('LEADERBOARD', style: TextStyle(color: QuizRoyaleTheme.royalGold, fontSize: 22, fontWeight: FontWeight.bold, letterSpacing: 1)),
                    const Spacer(),
                    IconButton(icon: const Icon(Icons.refresh, color: Colors.white38), onPressed: () => setState(() {})),
                  ],
                ),
              ),
              TabBar(
                controller: _tabController,
                labelColor: QuizRoyaleTheme.royalGold,
                unselectedLabelColor: Colors.white38,
                indicatorColor: QuizRoyaleTheme.royalGold,
                tabs: const [
                  Tab(text: 'HEBDO'),
                  Tab(text: 'MENSUEL'),
                  Tab(text: 'GLOBAL'),
                ],
              ),
              _buildPodium(),
              Expanded(
                child: TabBarView(
                  controller: _tabController,
                  children: [
                    _buildLeaderboardList(),
                    _buildLeaderboardList(),
                    _buildLeaderboardList(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPodium() {
    final top3 = ['Joueur_3', 'Joueur_1', 'Joueur_2'];
    final podiumColors = [Colors.grey, QuizRoyaleTheme.royalGold, Colors.brown];
    final podiumHeights = [120.0, 150.0, 100.0];
    final emojis = ['\u{1F948}', '\u{1F947}', '\u{1F949}'];
    final scores = [2850, 3200, 2400];
    final levels = [12, 15, 10];
    return Container(
      height: 200,
      margin: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        mainAxisAlignment: MainAxisAlignment.center,
        children: List.generate(3, (index) {
          final i = index == 0 ? 1 : (index == 1 ? 0 : 2);
          return Container(
            width: 100,
            height: podiumHeights[i],
            margin: const EdgeInsets.symmetric(horizontal: 4),
            decoration: BoxDecoration(
              color: podiumColors[i].withValues(alpha: 0.3),
              borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
              border: Border.all(color: podiumColors[i].withValues(alpha: 0.5)),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(emojis[i], style: TextStyle(fontSize: i == 1 ? 32 : 24)),
                Text(top3[i], style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)),
                Text('${scores[i]} pts', style: TextStyle(color: QuizRoyaleTheme.royalGold, fontSize: 11)),
                Text('Nv. ${levels[i]}', style: const TextStyle(color: Colors.white38, fontSize: 10)),
              ],
            ),
          );
        }),
      ),
    );
  }

  Widget _buildLeaderboardList() {
    final players = List.generate(20, (i) => {
      'rank': i + 1,
      'name': 'Joueur_${i + 1}',
      'score': 3200 - (i * 150),
      'level': 15 - (i ~/ 2),
      'isCurrent': i == 4,
    });

    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      itemCount: players.length,
      itemBuilder: (context, index) {
        final p = players[index];
        final isCurrent = p['isCurrent'] as bool;
        return Container(
          margin: const EdgeInsets.only(bottom: 6),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          decoration: BoxDecoration(
            color: isCurrent ? QuizRoyaleTheme.royalGold.withValues(alpha: 0.1) : Colors.white.withValues(alpha: 0.03),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: isCurrent ? QuizRoyaleTheme.royalGold.withValues(alpha: 0.3) : Colors.transparent),
          ),
          child: Row(
            children: [
              SizedBox(
                width: 30,
                child: Text(
                  '${p['rank']}',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: (p['rank'] as int) <= 3
                        ? [Colors.grey, QuizRoyaleTheme.royalGold, Colors.brown][(p['rank'] as int) - 1]
                        : Colors.white54,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              const CircleAvatar(
                backgroundColor: QuizRoyaleTheme.royalPurple,
                child: Text('\u{1F464}', style: TextStyle(fontSize: 18)),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(p['name'] as String, style: TextStyle(color: isCurrent ? QuizRoyaleTheme.royalGold : Colors.white, fontWeight: FontWeight.bold, fontSize: 14)),
                    Text('Niveau ${p['level']}', style: const TextStyle(color: Colors.white38, fontSize: 11)),
                  ],
                ),
              ),
              Text('${p['score']}', style: TextStyle(color: QuizRoyaleTheme.royalGold, fontSize: 16, fontWeight: FontWeight.bold)),
              const SizedBox(width: 4),
              const Text('pts', style: TextStyle(color: Colors.white38, fontSize: 12)),
            ],
          ),
        );
      },
    );
  }
}
