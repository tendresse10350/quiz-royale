class QuizUser {
  final String id;
  final String pseudo;
  final String email;
  int level;
  int xp;
  int royalsCoinsBalance;
  int lives;
  DateTime lastLifeRegen;
  String avatarUrl;
  String frameType;
  List<String> badges;
  String title;
  int wins;
  int totalGames;
  int correctAnswers;
  int totalAnswers;
  List<String> friends;
  List<String> achievements;

  QuizUser({
    required this.id,
    required this.pseudo,
    required this.email,
    this.level = 1,
    this.xp = 0,
    this.royalsCoinsBalance = 0,
    this.lives = 5,
    DateTime? lastLifeRegen,
    this.avatarUrl = '',
    this.frameType = 'Bronze',
    this.badges = const [],
    this.title = 'Débutant',
    this.wins = 0,
    this.totalGames = 0,
    this.correctAnswers = 0,
    this.totalAnswers = 0,
    this.friends = const [],
    this.achievements = const [],
  }) : lastLifeRegen = lastLifeRegen ?? DateTime.now();

  double get winRate => totalGames > 0 ? wins / totalGames : 0;

  double get accuracy => totalAnswers > 0 ? correctAnswers / totalAnswers : 0;

  int get xpToNextLevel => level * 100;

  bool get canPlay => lives > 0;

  void addXp(int amount) {
    xp += amount;
    while (xp >= xpToNextLevel) {
      xp -= xpToNextLevel;
      level++;
    }
  }

  void useLife() {
    if (lives > 0) {
      lives--;
    }
  }

  void addWin() {
    wins++;
  }

  void addGame() {
    totalGames++;
  }

  void addCorrectAnswer() {
    correctAnswers++;
  }

  void addTotalAnswer() {
    totalAnswers++;
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'pseudo': pseudo,
      'email': email,
      'level': level,
      'xp': xp,
      'royals_coins_balance': royalsCoinsBalance,
      'lives': lives,
      'avatar_url': avatarUrl,
      'frame_type': frameType,
      'badges': badges,
      'title': title,
      'wins': wins,
      'total_games': totalGames,
      'correct_answers': correctAnswers,
      'total_answers': totalAnswers,
      'friends': friends,
      'achievements': achievements,
    };
  }
}
