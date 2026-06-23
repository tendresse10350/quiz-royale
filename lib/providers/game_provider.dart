import 'dart:async';
import 'package:flutter/material.dart';
import 'package:quiz_royale/models/question.dart';
import 'package:quiz_royale/models/team.dart';

enum GameRound {
  flashQuiz,
  trueOrFalse,
  multipleChoice,
  duel,
  memory,
  categories,
  surprise,
  finale,
}

enum GameState { waiting, playing, paused, finished, roundResult }

class GameProvider extends ChangeNotifier {
  GameState _state = GameState.waiting;
  GameRound _currentRound = GameRound.flashQuiz;
  int _currentRoundIndex = 0;
  Team? _teamRed;
  Team? _teamBlue;
  Team? _currentTeam;
  Question? _currentQuestion;
  int _timeRemaining = 10;
  int _score = 0;
  int _combo = 0;
  bool _isConnected = true;
  String _difficulty = 'Moyen';
  List<Question> _questions = [];
  int _correctCount = 0;
  int _totalCount = 0;
  String? _lastAnswerCorrect;
  List<GameRound> _roundOrder = [];
  Timer? _timer;
  DateTime? _lastQuestionShown;
  int _suspiciousAnswers = 0;
  bool _antiCheatEnabled = true;

  // Getters
  GameState get state => _state;
  GameRound get currentRound => _currentRound;
  int get currentRoundIndex => _currentRoundIndex;
  Team? get teamRed => _teamRed;
  Team? get teamBlue => _teamBlue;
  Team? get currentTeam => _currentTeam;
  Question? get currentQuestion => _currentQuestion;
  int get timeRemaining => _timeRemaining;
  int get score => _score;
  int get combo => _combo;
  bool get isConnected => _isConnected;
  String get difficulty => _difficulty;
  List<Question> get questions => _questions;
  int get correctCount => _correctCount;
  int get totalCount => _totalCount;
  String? get lastAnswerCorrect => _lastAnswerCorrect;
  List<GameRound> get roundOrder => _roundOrder;
  int get suspiciousAnswers => _suspiciousAnswers;
  bool get antiCheatEnabled => _antiCheatEnabled;
  bool get isSuspicious => _suspiciousAnswers >= 2;

  void setCurrentQuestion(Question q) {
    _currentQuestion = q;
    _lastQuestionShown = DateTime.now();
    notifyListeners();
  }

  void addScore(int points) {
    _score += points;
    notifyListeners();
  }

  void recordQuestionShown() {
    _lastQuestionShown = DateTime.now();
  }

  bool checkSuspiciousAnswer() {
    if (!_antiCheatEnabled || _lastQuestionShown == null) return false;
    final elapsed = DateTime.now().difference(_lastQuestionShown!).inMilliseconds;
    if (elapsed < 500) {
      _suspiciousAnswers++;
      notifyListeners();
      return true;
    }
    return false;
  }

  void setAntiCheat(bool enabled) {
    _antiCheatEnabled = enabled;
    notifyListeners();
  }

  void startGame(String difficulty, {List<GameRound>? roundOrder}) {
    _difficulty = difficulty;
    _state = GameState.playing;
    _score = 0;
    _combo = 0;
    _correctCount = 0;
    _totalCount = 0;
    _currentRoundIndex = 0;
    _lastAnswerCorrect = null;
    _roundOrder = roundOrder ?? [
      GameRound.flashQuiz,
      GameRound.trueOrFalse,
      GameRound.multipleChoice,
      GameRound.duel,
      GameRound.memory,
      GameRound.categories,
      GameRound.surprise,
      GameRound.finale,
    ];
    _currentRound = _roundOrder.first;
    _teamRed = Team(
      id: 'red',
      name: 'Équipe Rouge',
      color: TeamColor.red,
      players: [],
      captainId: '',
    );
    _teamBlue = Team(
      id: 'blue',
      name: 'Équipe Bleue',
      color: TeamColor.blue,
      players: [],
      captainId: '',
    );
    _pickRandomQuestion();
    notifyListeners();
  }

  void _pickRandomQuestion() {
    if (_questions.isEmpty) {
      _questions = Question.getSampleQuestions();
    }
    if (_currentRoundIndex < _questions.length && _questions.length == _roundOrder.length) {
      _currentQuestion = _questions[_currentRoundIndex];
    } else {
      final roundType = _getQuestionTypeForRound(_currentRound);
      final pool = _questions.where((q) => q.type == roundType || roundType == 'all').toList();
      final source = pool.isEmpty ? _questions : pool;
      _currentQuestion = source.isEmpty ? null : source[DateTime.now().microsecond % source.length];
      _currentQuestion = _currentQuestion ?? (_questions.isNotEmpty ? _questions.first : null);
    }
    _lastQuestionShown = DateTime.now();
    if (_currentQuestion != null) {
      startTimer(_currentQuestion!.timeLimit);
    }
  }

  String _getQuestionTypeForRound(GameRound round) {
    switch (round) {
      case GameRound.flashQuiz: return 'flash';
      case GameRound.trueOrFalse: return 'true_false';
      case GameRound.multipleChoice: return 'multiple';
      case GameRound.duel: return 'duel';
      case GameRound.memory: return 'memory';
      case GameRound.categories: return 'categories';
      case GameRound.surprise: return 'surprise';
      case GameRound.finale: return 'all';
    }
  }

  void startRound(GameRound round) {
    _currentRound = round;
    _state = GameState.playing;
    notifyListeners();
  }

  void nextRound() {
    _currentRoundIndex++;
    if (_currentRoundIndex < _roundOrder.length) {
      _currentRound = _roundOrder[_currentRoundIndex];
      _state = GameState.playing;
      _pickRandomQuestion();
    } else {
      _state = GameState.finished;
    }
    notifyListeners();
  }

  void answerQuestion(String answer) {
    if (_currentQuestion == null) return;
    _totalCount++;
    final bool correct = answer == _currentQuestion!.correctAnswer;
    _lastAnswerCorrect = correct ? _currentQuestion!.correctAnswer : null;
    if (correct) {
      _correctCount++;
      _combo++;
      _applyScore();
    } else {
      _combo = 0;
    }
    notifyListeners();
  }

  void submitAnswer(bool correct) {
    _totalCount++;
    if (correct) {
      _correctCount++;
      _combo++;
      _applyScore();
    } else {
      _combo = 0;
    }
    notifyListeners();
  }

  void _applyScore() {
    int base = _currentQuestion?.points ?? 10;
    int multiplier = 1;
    if (_combo >= 5) {
      multiplier = 3;
    } else if (_combo >= 3) {
      multiplier = 2;
    }
    _score += base * multiplier;
    if (_currentTeam != null) {
      _currentTeam!.addPoints(base * multiplier);
    }
  }

  void setCurrentTeam(Team team) {
    _currentTeam = team;
    notifyListeners();
  }

  void startTimer(int seconds) {
    _timeRemaining = seconds;
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_timeRemaining > 0) {
        _timeRemaining--;
        notifyListeners();
      } else {
        timer.cancel();
        timeUp();
      }
    });
    notifyListeners();
  }

  void stopTimer() {
    _timer?.cancel();
    _timer = null;
  }

  void tick() {
    if (_timeRemaining > 0) {
      _timeRemaining--;
      notifyListeners();
    } else {
      timeUp();
    }
  }

  void timeUp() {
    _lastAnswerCorrect = null;
    _combo = 0;
    notifyListeners();
  }

  void endGame() {
    _state = GameState.finished;
    _timer?.cancel();
    notifyListeners();
  }

  void addQuestion(Question q) {
    _questions.add(q);
    notifyListeners();
  }

  void loadQuestions(List<Question> qs) {
    _questions = qs;
    notifyListeners();
  }

  void resetGame() {
    _state = GameState.waiting;
    _currentRound = GameRound.flashQuiz;
    _currentRoundIndex = 0;
    _teamRed = null;
    _teamBlue = null;
    _currentTeam = null;
    _currentQuestion = null;
    _timeRemaining = 10;
    _score = 0;
    _combo = 0;
    _isConnected = true;
    _difficulty = 'Moyen';
    _questions = [];
    _correctCount = 0;
    _totalCount = 0;
    _lastAnswerCorrect = null;
    _roundOrder = [];
    _timer?.cancel();
    _timer = null;
    notifyListeners();
  }

  void updateConnection(bool connected) {
    _isConnected = connected;
    if (!connected) {
      _state = GameState.paused;
      _attemptReconnection();
    }
    notifyListeners();
  }

  Future<void> _attemptReconnection() async {
    await Future.delayed(const Duration(seconds: 3));
    if (!_isConnected) {
      _isConnected = true;
      _state = GameState.playing;
      notifyListeners();
    }
  }

  void cancelTimer() {
    _timer?.cancel();
    _timer = null;
  }

  String? get winningVote {
    if (_currentTeam == null) return null;
    if (_currentTeam!.captainDecided) {
      final captainVote = _currentTeam!.votes[_currentTeam!.captainId];
      if (captainVote != null) return captainVote;
    }
    return _currentTeam!.majorityAnswer;
  }

  bool get voteResolved {
    if (_currentTeam == null) return false;
    if (_currentTeam!.captainDecided) return true;
    if (_currentTeam!.allVoted && !_currentTeam!.isTie) return true;
    return false;
  }

  void castVote(String playerName, String answer) {
    _currentTeam?.castVote(playerName, answer);
    notifyListeners();
  }

  void captainOverride() {
    _currentTeam?.captainDecide();
    notifyListeners();
  }

  void resetVotes() {
    _teamRed?.resetVotes();
    _teamBlue?.resetVotes();
    notifyListeners();
  }

  bool get isLocalMode => _difficulty == 'Local';

  void switchTeam() {
    if (_teamRed != null && _teamBlue != null) {
      _currentTeam = _currentTeam?.id == _teamRed!.id ? _teamBlue! : _teamRed!;
      notifyListeners();
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}
