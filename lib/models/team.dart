import 'package:flutter/material.dart';
import 'package:quiz_royale/models/user.dart';

enum TeamColor { red, blue }

class Team {
  final String id;
  final String name;
  final TeamColor color;
  final List<QuizUser> players;
  String captainId;
  int score;
  int combo;
  String? avatarUrl;
  Map<String, String?> votes;
  bool captainDecided;

  Team({
    required this.id,
    required this.name,
    required this.color,
    required this.players,
    required this.captainId,
    this.score = 0,
    this.combo = 0,
    this.avatarUrl,
    Map<String, String?>? votes,
    this.captainDecided = false,
  }) : votes = votes ?? {};

  Color get displayColor =>
      color == TeamColor.red
          ? const Color(0xFFE53935)
          : const Color(0xFF1E88E5);

  bool get allVoted => players.every((p) => votes[p.pseudo] != null);
  int get votedCount => players.where((p) => votes[p.pseudo] != null).length;
  int get totalPlayers => players.length;

  String? get majorityAnswer {
    final tally = <String, int>{};
    for (final v in votes.values) {
      if (v != null) tally[v] = (tally[v] ?? 0) + 1;
    }
    if (tally.isEmpty) return null;
    final sorted = tally.entries.toList()..sort((a, b) => b.value.compareTo(a.value));
    if (sorted.length == 1) return sorted.first.key;
    if (sorted[0].value > sorted[1].value) return sorted.first.key;
    return null;
  }

  bool get isTie {
    final tally = <String, int>{};
    for (final v in votes.values) {
      if (v != null) tally[v] = (tally[v] ?? 0) + 1;
    }
    if (tally.length < 2) return false;
    final counts = tally.values.toList()..sort();
    return counts.length >= 2 && counts.last == counts[counts.length - 2];
  }

  bool get isCaptain => captainId.isNotEmpty;

  void castVote(String playerName, String answer) {
    votes[playerName] = answer;
  }

  void resetVotes() {
    votes.clear();
    captainDecided = false;
  }

  void captainDecide() {
    captainDecided = true;
  }

  void addPoints(int points) {
    score += points;
    combo++;
  }

  void resetCombo() {
    combo = 0;
  }

  int get multiplier {
    if (combo >= 5) return 3;
    if (combo >= 3) return 2;
    return 1;
  }

  void addMember(QuizUser user) {
    players.add(user);
  }

  void removeMember(String userId) {
    players.removeWhere((p) => p.id == userId);
  }
}
