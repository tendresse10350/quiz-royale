import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'package:quiz_royale/providers/game_provider.dart';
import 'package:quiz_royale/config/theme.dart';
import 'package:quiz_royale/models/question.dart';
import 'package:quiz_royale/models/team.dart';

class VoteScreen extends StatefulWidget {
  const VoteScreen({super.key});

  @override
  State<VoteScreen> createState() => _VoteScreenState();
}

class _VoteScreenState extends State<VoteScreen> with TickerProviderStateMixin {
  String? _myPseudo;
  bool _showResult = false;
  bool? _isCorrect;
  late AnimationController _voteController;

  @override
  void initState() {
    super.initState();
    _voteController = AnimationController(vsync: this, duration: const Duration(milliseconds: 400));
    _myPseudo = 'Moi';
  }

  @override
  void dispose() {
    _voteController.dispose();
    super.dispose();
  }

  void _castVote(String answer, GameProvider game) {
    if (_showResult || _myPseudo == null) return;
    game.castVote(_myPseudo!, answer);
    _voteController.forward(from: 0);
    _checkAutoResolve(game);
  }

  void _checkAutoResolve(GameProvider game) {
    if (!game.voteResolved) return;
    _resolve(game);
  }

  void _captainDecide(GameProvider game) {
    game.captainOverride();
    _resolve(game);
  }

  void _resolve(GameProvider game) {
    final answer = game.winningVote;
    if (answer == null || game.currentQuestion == null) return;
    setState(() => _showResult = true);
    _isCorrect = answer == game.currentQuestion!.correctAnswer;
    game.submitAnswer(_isCorrect!);
    game.cancelTimer();

    Future.delayed(const Duration(seconds: 3), () {
      if (!mounted) return;
      game.resetVotes();
      game.switchTeam();
      game.nextRound();
      if (game.state == GameState.finished) {
        context.go('/finale');
      } else {
        _routeToCurrentRound(game);
      }
    });
  }

  void _routeToCurrentRound(GameProvider game) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      if (game.isLocalMode) {
        context.go('/vote');
        return;
      }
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

  @override
  Widget build(BuildContext context) {
    return Consumer<GameProvider>(
      builder: (context, game, _) {
        if (game.currentQuestion == null) {
          return Scaffold(
            body: Container(
              decoration: QuizRoyaleTheme.gradientBackground,
              child: const Center(child: CircularProgressIndicator(color: QuizRoyaleTheme.royalGold)),
            ),
          );
        }
        final isRed = game.currentTeam?.color == TeamColor.red;
        final teamColor = isRed ? QuizRoyaleTheme.teamRed : QuizRoyaleTheme.teamBlue;
        final question = game.currentQuestion!;
        final isTrueFalse = question.type == 'true_false';

        return Scaffold(
          body: Container(
            decoration: QuizRoyaleTheme.gradientBackground,
            child: SafeArea(
              child: Column(
                children: [
                  _buildHeader(game, teamColor),
                  _buildQuestionCard(question),
                  Expanded(
                    child: _showResult
                        ? _buildResult(game)
                        : _buildVotingArea(game, question, teamColor, isTrueFalse),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildHeader(GameProvider game, Color teamColor) {
    final roundNames = {GameRound.flashQuiz: 'FLASH', GameRound.trueOrFalse: 'V/F', GameRound.multipleChoice: 'QCM', GameRound.duel: 'DUEL', GameRound.memory: 'MÉMOIRE', GameRound.categories: 'CATÉGORIES', GameRound.surprise: 'SURPRISE', GameRound.finale: 'FINALE'};
    return Container(
      padding: const EdgeInsets.all(12),
      color: teamColor.withValues(alpha: 0.15),
      child: Row(
        children: [
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(game.currentTeam?.name ?? 'ÉQUIPE', style: TextStyle(color: teamColor, fontSize: 16, fontWeight: FontWeight.bold)),
            Text('Capitaine: ${game.currentTeam?.captainId ?? '-'}', style: const TextStyle(color: Colors.white54, fontSize: 11)),
          ]),
          const Spacer(),
          Text(roundNames[game.currentRound] ?? 'QUIZ', style: const TextStyle(color: QuizRoyaleTheme.royalGold, fontSize: 16, fontWeight: FontWeight.bold)),
          const Spacer(),
          Row(children: [
            const Icon(Icons.stars, color: QuizRoyaleTheme.royalGold, size: 20),
            const SizedBox(width: 4),
            Text('${game.score}', style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
          ]),
        ],
      ),
    );
  }

  Widget _buildQuestionCard(Question question) {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: QuizRoyaleTheme.surfaceCard, borderRadius: BorderRadius.circular(16), border: Border.all(color: QuizRoyaleTheme.royalGold.withValues(alpha: 0.3))),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            decoration: BoxDecoration(color: QuizRoyaleTheme.royalPurple.withValues(alpha: 0.3), borderRadius: BorderRadius.circular(12)),
            child: Text(question.category.toUpperCase(), style: const TextStyle(color: QuizRoyaleTheme.royalGold, fontSize: 11, letterSpacing: 1)),
          ),
          const SizedBox(height: 12),
          Text(question.questionText, textAlign: TextAlign.center, style: const TextStyle(fontSize: 18, color: Colors.white, height: 1.3)),
        ],
      ),
    );
  }

  Widget _buildVotingArea(GameProvider game, Question question, Color teamColor, bool isTrueFalse) {
    final players = game.currentTeam?.players ?? [];
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('VOTE', style: TextStyle(color: teamColor, fontSize: 14, fontWeight: FontWeight.bold, letterSpacing: 1)),
              Text('${game.currentTeam?.votedCount ?? 0}/${game.currentTeam?.totalPlayers ?? 0}', style: const TextStyle(color: Colors.white54, fontSize: 14)),
            ],
          ),
        ),
        const SizedBox(height: 8),
        SizedBox(
          height: 60,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: players.length,
            itemBuilder: (context, index) {
              final player = players[index];
              final hasVoted = game.currentTeam?.votes[player.pseudo] != null;
              final isCaptain = player.pseudo == game.currentTeam?.captainId;
              return Container(
                margin: const EdgeInsets.only(right: 8),
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: hasVoted ? Colors.green.withValues(alpha: 0.2) : teamColor.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: hasVoted ? Colors.green : teamColor.withValues(alpha: 0.3)),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(player.pseudo.length > 6 ? '${player.pseudo.substring(0, 6)}..' : player.pseudo, style: TextStyle(fontSize: 11, color: hasVoted ? Colors.greenAccent : Colors.white70)),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(hasVoted ? '✓' : '⏳', style: TextStyle(fontSize: 16, color: hasVoted ? Colors.green : Colors.white38)),
                        if (isCaptain) ...[const SizedBox(width: 2), const Text('👑', style: TextStyle(fontSize: 12))],
                      ],
                    ),
                  ],
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 16),
        if (game.currentTeam?.allVoted == true && game.currentTeam?.isTie == true)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(color: Colors.orange.withValues(alpha: 0.15), borderRadius: BorderRadius.circular(8), border: Border.all(color: Colors.orange)),
              child: Row(
                children: [
                  const Icon(Icons.info, color: Colors.orange, size: 16),
                  const SizedBox(width: 8),
                  const Expanded(child: Text('Égalité ! Le capitaine doit départager.', style: TextStyle(color: Colors.orange, fontSize: 12))),
                  TextButton(
                    onPressed: () => _captainDecide(game),
                    style: TextButton.styleFrom(backgroundColor: teamColor, padding: const EdgeInsets.symmetric(horizontal: 12)),
                    child: const Text('DÉCIDER', style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
            ),
          ),
        const SizedBox(height: 12),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (isTrueFalse)
                  Row(children: [
                    Expanded(child: _buildVoteButton('VRAI', Colors.green, game, question)),
                    const SizedBox(width: 12),
                    Expanded(child: _buildVoteButton('FAUX', Colors.red, game, question)),
                  ])
                else
                  ...question.allAnswers.map((a) => Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: _buildVoteButton(a, QuizRoyaleTheme.royalPurple, game, question),
                  )),
              ],
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(12),
          child: Text(
            game.currentTeam?.captainDecided == true ? 'Le capitaine a tranché !' : 'Chaque membre vote pour la réponse',
            style: const TextStyle(color: Colors.white38, fontSize: 11),
          ),
        ),
      ],
    );
  }

  Widget _buildVoteButton(String text, Color color, GameProvider game, Question question) {
    return GestureDetector(
      onTap: () => _castVote(text, game),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: double.infinity, height: 60,
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.15),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color.withValues(alpha: 0.4), width: 2),
        ),
        child: Center(child: Text(text, textAlign: TextAlign.center, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white))),
      ),
    );
  }

  Widget _buildResult(GameProvider game) {
    final isCorrect = _isCorrect ?? false;
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(isCorrect ? Icons.check_circle : Icons.cancel, color: isCorrect ? Colors.green : Colors.red, size: 64),
          const SizedBox(height: 16),
          Text(isCorrect ? 'BONNE RÉPONSE !' : 'MAUVAISE RÉPONSE', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: isCorrect ? Colors.greenAccent : Colors.redAccent)),
          const SizedBox(height: 8),
          Text('Réponse: ${game.currentQuestion?.correctAnswer ?? ''}', style: const TextStyle(color: Colors.white70, fontSize: 16)),
          if (game.currentQuestion?.explanation != null) ...[
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30),
              child: Text(game.currentQuestion!.explanation!, textAlign: TextAlign.center, style: const TextStyle(color: Colors.white38, fontSize: 12)),
            ),
          ],
        ],
      ),
    );
  }
}
