import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'package:quiz_royale/models/user.dart';
import 'package:quiz_royale/config/theme.dart';
import 'package:quiz_royale/providers/game_provider.dart';
import 'package:quiz_royale/models/question.dart';

class LocalScreen extends StatefulWidget {
  const LocalScreen({super.key});

  @override
  State<LocalScreen> createState() => _LocalScreenState();
}

class _LocalScreenState extends State<LocalScreen> {
  final _redController = TextEditingController(text: 'Équipe Rouge');
  final _blueController = TextEditingController(text: 'Équipe Bleue');
  final _newRedPlayer = TextEditingController();
  final _newBluePlayer = TextEditingController();
  final List<String> _redPlayers = ['Joueur R1', 'Joueur R2'];
  final List<String> _bluePlayers = ['Joueur B1', 'Joueur B2'];
  String _redCaptain = 'Joueur R1';
  String _blueCaptain = 'Joueur B1';

  @override
  void dispose() {
    _redController.dispose();
    _blueController.dispose();
    _newRedPlayer.dispose();
    _newBluePlayer.dispose();
    super.dispose();
  }

  void _addPlayer(String team) {
    final controller = team == 'red' ? _newRedPlayer : _newBluePlayer;
    final list = team == 'red' ? _redPlayers : _bluePlayers;
    final name = controller.text.trim();
    if (name.isEmpty || list.length >= 4) return;
    setState(() {
      list.add(name);
      controller.clear();
    });
  }

  void _removePlayer(String team, String name) {
    final list = team == 'red' ? _redPlayers : _bluePlayers;
    final captain = team == 'red' ? _redCaptain : _blueCaptain;
    if (list.length <= 2) return;
    setState(() {
      list.remove(name);
      if (captain == name) {
        if (team == 'red') { _redCaptain = list.first; } else { _blueCaptain = list.first; }
      }
    });
  }

  void _startGame() {
    if (_redPlayers.length < 2 || _bluePlayers.length < 2) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Chaque équipe doit avoir au moins 2 joueurs !'), backgroundColor: Colors.red),
      );
      return;
    }
    final game = context.read<GameProvider>();
    final questions = Question.getSampleQuestions();
    game.loadQuestions(questions);
    game.startGame('Local');

    game.teamRed?.players.addAll(_redPlayers.map((p) => QuizUser(id: 'r_$p', pseudo: p, email: '')));
    game.teamRed?.captainId = _redCaptain;
    game.teamBlue?.players.addAll(_bluePlayers.map((p) => QuizUser(id: 'b_$p', pseudo: p, email: '')));
    game.teamBlue?.captainId = _blueCaptain;
    game.setCurrentTeam(game.teamRed!);
    game.resetVotes();
    context.go('/vote');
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
                    const Text('👥 MODE LOCAL', style: TextStyle(color: QuizRoyaleTheme.royalGold, fontSize: 22, fontWeight: FontWeight.bold, letterSpacing: 1)),
                    const Spacer(),
                    const SizedBox(width: 48),
                  ],
                ),
              ),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 30),
                child: Text('Deux équipes - vote majoritaire + capitaine !', textAlign: TextAlign.center, style: TextStyle(color: Colors.white70, fontSize: 14)),
              ),
              const SizedBox(height: 16),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  children: [
                    _buildTeamCard(
                      controller: _redController,
                      color: QuizRoyaleTheme.teamRed,
                      emoji: '🔴',
                      defaultName: 'Équipe Rouge',
                      players: _redPlayers,
                      captain: _redCaptain,
                      onCaptainChange: (v) => setState(() => _redCaptain = v),
                      newPlayerController: _newRedPlayer,
                      onAddPlayer: () => _addPlayer('red'),
                      onRemovePlayer: (name) => _removePlayer('red', name),
                    ),
                    const SizedBox(height: 16),
                    const Row(
                      children: [
                        Expanded(child: Divider(color: Colors.white24, indent: 30)),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 16),
                          child: Text('VS', style: TextStyle(color: QuizRoyaleTheme.royalGold, fontSize: 24, fontWeight: FontWeight.bold)),
                        ),
                        Expanded(child: Divider(color: Colors.white24, endIndent: 30)),
                      ],
                    ),
                    const SizedBox(height: 16),
                    _buildTeamCard(
                      controller: _blueController,
                      color: QuizRoyaleTheme.teamBlue,
                      emoji: '🔵',
                      defaultName: 'Équipe Bleue',
                      players: _bluePlayers,
                      captain: _blueCaptain,
                      onCaptainChange: (v) => setState(() => _blueCaptain = v),
                      newPlayerController: _newBluePlayer,
                      onAddPlayer: () => _addPlayer('blue'),
                      onRemovePlayer: (name) => _removePlayer('blue', name),
                    ),
                    const SizedBox(height: 20),
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 10),
                      child: Text('Chaque équipe vote. Le capitaine tranche en cas d\'égalité. Passez le téléphone entre équipes.', textAlign: TextAlign.center, style: TextStyle(color: Colors.white38, fontSize: 12)),
                    ),
                    const SizedBox(height: 16),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(20),
                child: SizedBox(
                  width: double.infinity, height: 60,
                  child: ElevatedButton(
                    onPressed: _startGame,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: QuizRoyaleTheme.royalGold,
                      foregroundColor: QuizRoyaleTheme.darkBackground,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    ),
                    child: const Text('LANCER LA PARTIE', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, letterSpacing: 1)),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTeamCard({
    required TextEditingController controller,
    required Color color,
    required String emoji,
    required String defaultName,
    required List<String> players,
    required String captain,
    required ValueChanged<String> onCaptainChange,
    required TextEditingController newPlayerController,
    required VoidCallback onAddPlayer,
    required ValueChanged<String> onRemovePlayer,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withValues(alpha: 0.3), width: 2),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Text(emoji, style: const TextStyle(fontSize: 28)),
              const SizedBox(width: 12),
              Expanded(
                child: TextField(
                  controller: controller,
                  style: TextStyle(color: color, fontSize: 16, fontWeight: FontWeight.bold),
                  decoration: InputDecoration(border: InputBorder.none, hintText: defaultName, hintStyle: TextStyle(color: color.withValues(alpha: 0.5))),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ...players.map((p) => Container(
            margin: const EdgeInsets.only(bottom: 6),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: captain == p ? color.withValues(alpha: 0.15) : Colors.white.withValues(alpha: 0.05),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: captain == p ? color : Colors.white12),
            ),
            child: Row(
              children: [
                Icon(Icons.person, color: captain == p ? color : Colors.white38, size: 18),
                const SizedBox(width: 8),
                Expanded(child: Text(p, style: TextStyle(color: captain == p ? color : Colors.white70, fontSize: 13, fontWeight: captain == p ? FontWeight.bold : FontWeight.normal))),
                if (captain == p) ...[
                  const Text('👑', style: TextStyle(fontSize: 16)),
                  const SizedBox(width: 4),
                  Text('CAP', style: TextStyle(color: QuizRoyaleTheme.royalGold, fontSize: 10, fontWeight: FontWeight.bold)),
                ],
                if (captain != p)
                  TextButton(
                    onPressed: () => onCaptainChange(p),
                    style: TextButton.styleFrom(padding: const EdgeInsets.symmetric(horizontal: 6), minimumSize: Size.zero, tapTargetSize: MaterialTapTargetSize.shrinkWrap),
                    child: const Text('CAP', style: TextStyle(color: Colors.white38, fontSize: 10)),
                  ),
                if (players.length > 2)
                  IconButton(
                    icon: const Icon(Icons.close, color: Colors.redAccent, size: 16),
                    onPressed: () => onRemovePlayer(p),
                    padding: EdgeInsets.zero, constraints: const BoxConstraints(),
                  ),
              ],
            ),
          )),
          if (players.length < 4)
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: newPlayerController,
                    style: const TextStyle(color: Colors.white, fontSize: 13),
                    decoration: const InputDecoration(hintText: 'Ajouter un joueur...', hintStyle: TextStyle(color: Colors.white24, fontSize: 13), border: InputBorder.none, contentPadding: EdgeInsets.symmetric(horizontal: 8)),
                    onSubmitted: (_) => onAddPlayer(),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.add_circle, color: QuizRoyaleTheme.royalGold, size: 22),
                  onPressed: onAddPlayer,
                ),
              ],
            ),
        ],
      ),
    );
  }
}
