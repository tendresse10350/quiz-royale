import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'package:quiz_royale/config/theme.dart';
import 'package:quiz_royale/providers/user_provider.dart';

class FriendsScreen extends StatefulWidget {
  const FriendsScreen({super.key});

  @override
  State<FriendsScreen> createState() => _FriendsScreenState();
}

class _FriendsScreenState extends State<FriendsScreen> {
  final _searchController = TextEditingController();
  final _addController = TextEditingController();
  List<String> _filteredFriends = [];

  @override
  void dispose() {
    _searchController.dispose();
    _addController.dispose();
    super.dispose();
  }

  void _filterFriends(List<String> friends) {
    final query = _searchController.text.toLowerCase();
    setState(() {
      _filteredFriends = friends.where((f) => f.toLowerCase().contains(query)).toList();
    });
  }

  void _addFriend(UserProvider user) {
    final id = _addController.text.trim();
    if (id.isNotEmpty) {
      user.addFriend(id);
      _addController.clear();
      _filterFriends(user.currentUser?.friends ?? []);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('$id ajouté aux amis !'), backgroundColor: Colors.green),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = context.watch<UserProvider>();
    final friends = user.currentUser?.friends ?? [];
    if (_searchController.text.isEmpty) _filteredFriends = friends;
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
                    const Text('👥 AMIS', style: TextStyle(color: QuizRoyaleTheme.royalGold, fontSize: 22, fontWeight: FontWeight.bold, letterSpacing: 1)),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(color: QuizRoyaleTheme.royalGold.withValues(alpha: 0.2), borderRadius: BorderRadius.circular(12)),
                      child: Text('${friends.length}', style: const TextStyle(color: QuizRoyaleTheme.royalGold, fontSize: 16, fontWeight: FontWeight.bold)),
                    ),
                  ],
                ),
              ),
              // Add friend
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 20),
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(color: QuizRoyaleTheme.surfaceCard, borderRadius: BorderRadius.circular(12)),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _addController,
                        style: const TextStyle(color: Colors.white),
                        decoration: const InputDecoration(
                          hintText: 'Ajouter un ami par ID...',
                          hintStyle: TextStyle(color: Colors.white38),
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.symmetric(horizontal: 12),
                        ),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.person_add, color: QuizRoyaleTheme.royalGold),
                      onPressed: () => _addFriend(user),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              // Search
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 20),
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.08), borderRadius: BorderRadius.circular(12)),
                child: TextField(
                  controller: _searchController,
                  style: const TextStyle(color: Colors.white),
                  decoration: const InputDecoration(
                    hintText: 'Rechercher...',
                    hintStyle: TextStyle(color: Colors.white38),
                    border: InputBorder.none,
                    icon: Icon(Icons.search, color: Colors.white38),
                  ),
                  onChanged: (_) => _filterFriends(friends),
                ),
              ),
              const SizedBox(height: 16),
              // Friends list
              Expanded(
                child: _filteredFriends.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text('👥', style: TextStyle(fontSize: 60)),
                            const SizedBox(height: 16),
                            const Text('Aucun ami pour le moment', style: TextStyle(color: Colors.white54, fontSize: 16)),
                            const SizedBox(height: 8),
                            const Text('Ajoutez des amis pour jouer ensemble !', style: TextStyle(color: Colors.white38, fontSize: 13)),
                          ],
                        ),
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        itemCount: _filteredFriends.length,
                        itemBuilder: (context, index) {
                          final friend = _filteredFriends[index];
                          return Container(
                            margin: const EdgeInsets.only(bottom: 8),
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(color: QuizRoyaleTheme.surfaceCard, borderRadius: BorderRadius.circular(12)),
                            child: Row(
                              children: [
                                const CircleAvatar(
                                  backgroundColor: QuizRoyaleTheme.royalPurple,
                                  child: Text('👤', style: TextStyle(fontSize: 20)),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(friend, style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                                      Row(
                                        children: [
                                          Container(width: 8, height: 8, decoration: const BoxDecoration(shape: BoxShape.circle, color: Colors.green)),
                                          const SizedBox(width: 4),
                                          const Text('En ligne', style: TextStyle(color: Colors.green, fontSize: 12)),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                                IconButton(
                                  icon: const Icon(Icons.chat, color: QuizRoyaleTheme.royalGold, size: 20),
                                  onPressed: () => context.go('/chat', extra: friend),
                                ),
                                IconButton(
                                  icon: const Icon(Icons.person_remove, color: Colors.redAccent, size: 20),
                                  onPressed: () {
                                    user.removeFriend(friend);
                                    _filterFriends(friends);
                                  },
                                ),
                              ],
                            ),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
