import 'dart:async';
import 'package:flutter/material.dart';
import 'package:quiz_royale/models/user.dart';

class UserProvider extends ChangeNotifier {
  QuizUser? _currentUser;
  bool _isLoading = false;
  String _selectedAvatar = '';
  String _selectedFrame = 'Bronze';
  List<String> _unlockedFrames = ['Bronze'];
  List<String> _unlockedTitles = ['Débutant'];
  List<String> _unlockedAvatars = ['default'];
  Timer? _lifeRegenTimer;
  static const Duration _regenInterval = Duration(minutes: 1);
  static const Duration _regenCooldown = Duration(minutes: 30);

  QuizUser? get currentUser => _currentUser;
  bool get isLoading => _isLoading;
  bool get isLoggedIn => _currentUser != null;
  String get selectedAvatar => _selectedAvatar;
  String get selectedFrame => _selectedFrame;
  List<String> get unlockedFrames => _unlockedFrames;
  List<String> get unlockedTitles => _unlockedTitles;
  List<String> get unlockedAvatars => _unlockedAvatars;

  void startLifeRegen() {
    _lifeRegenTimer?.cancel();
    _lifeRegenTimer = Timer.periodic(_regenInterval, (_) => _checkLifeRegen());
  }

  void stopLifeRegen() {
    _lifeRegenTimer?.cancel();
    _lifeRegenTimer = null;
  }

  void _checkLifeRegen() {
    if (_currentUser == null) return;
    if (_currentUser!.lives >= 5) return;
    final elapsed = DateTime.now().difference(_currentUser!.lastLifeRegen);
    if (elapsed >= _regenCooldown) {
      final livesToAdd = elapsed.inMinutes ~/ _regenCooldown.inMinutes;
      final added = livesToAdd.clamp(0, 5 - _currentUser!.lives);
      if (added > 0) {
        _currentUser!.lives += added;
        _currentUser!.lastLifeRegen = DateTime.now();
        notifyListeners();
      }
    }
  }

  void createDefaultUser(String pseudo) {
    _currentUser = QuizUser(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      pseudo: pseudo,
      email: '',
      level: 1,
      xp: 0,
      royalsCoinsBalance: 100,
      lives: 5,
      avatarUrl: '',
      frameType: 'Bronze',
      badges: [],
      title: 'Débutant',
      wins: 0,
      totalGames: 0,
      correctAnswers: 0,
      totalAnswers: 0,
      friends: [],
      achievements: [],
    );
    startLifeRegen();
    notifyListeners();
  }

  void addXp(int amount) {
    if (_currentUser == null) return;
    _currentUser!.addXp(amount);
    notifyListeners();
  }

  void addRoyalsCoins(int amount) {
    if (_currentUser == null) return;
    _currentUser!.royalsCoinsBalance += amount;
    notifyListeners();
  }

  void spendRoyalsCoins(int amount) {
    if (_currentUser == null || _currentUser!.royalsCoinsBalance < amount) {
      return;
    }
    _currentUser!.royalsCoinsBalance -= amount;
    notifyListeners();
  }

  void useLife() {
    if (_currentUser == null) return;
    _currentUser!.useLife();
    notifyListeners();
  }

  void addWin() {
    if (_currentUser == null) return;
    _currentUser!.addWin();
    notifyListeners();
  }

  void addGame() {
    if (_currentUser == null) return;
    _currentUser!.addGame();
    notifyListeners();
  }

  void addCorrectAnswer() {
    if (_currentUser == null) return;
    _currentUser!.addCorrectAnswer();
    notifyListeners();
  }

  void addTotalAnswer() {
    if (_currentUser == null) return;
    _currentUser!.addTotalAnswer();
    notifyListeners();
  }

  void addFriend(String friendId) {
    if (_currentUser == null) return;
    _currentUser!.friends.add(friendId);
    notifyListeners();
  }

  void removeFriend(String friendId) {
    if (_currentUser == null) return;
    _currentUser!.friends.remove(friendId);
    notifyListeners();
  }

  void unlockFrame(String frame) {
    if (!_unlockedFrames.contains(frame)) {
      _unlockedFrames.add(frame);
      notifyListeners();
    }
  }

  void unlockTitle(String title) {
    if (!_unlockedTitles.contains(title)) {
      _unlockedTitles.add(title);
      notifyListeners();
    }
  }

  void unlockAvatar(String avatar) {
    if (!_unlockedAvatars.contains(avatar)) {
      _unlockedAvatars.add(avatar);
      notifyListeners();
    }
  }

  void setSelectedAvatar(String avatar) {
    _selectedAvatar = avatar;
    notifyListeners();
  }

  void setSelectedFrame(String frame) {
    _selectedFrame = frame;
    notifyListeners();
  }

  bool canAfford(int amount) {
    if (_currentUser == null) return false;
    return _currentUser!.royalsCoinsBalance >= amount;
  }

  void setUser(QuizUser user) {
    _currentUser = user;
    notifyListeners();
  }

  @override
  void dispose() {
    stopLifeRegen();
    super.dispose();
  }

  void logout() {
    _currentUser = null;
    _selectedAvatar = '';
    _selectedFrame = 'Bronze';
    _unlockedFrames = ['Bronze'];
    _unlockedTitles = ['Débutant'];
    _unlockedAvatars = ['default'];
    notifyListeners();
  }

  Future<void> loadUser() async {
    _isLoading = true;
    notifyListeners();

    await Future.delayed(const Duration(seconds: 1));

    _isLoading = false;
    notifyListeners();
  }

  Future<void> login(String email, String password) async {
    await Future.delayed(const Duration(seconds: 1));
  }

  Future<void> register(
    String pseudo,
    String email,
    String password,
  ) async {
    await Future.delayed(const Duration(seconds: 1));
  }

  static const Map<String, int> framePrices = {
    'Bronze': 0,
    'Argent': 500,
    'Or': 2000,
    'Royal': 10000,
  };

  static const Map<String, int> avatarPrices = {
    'default': 0,
    'chef': 300,
    'ninja': 500,
    'pirate': 800,
    'robot': 1200,
    'sorcier': 2000,
    'dragon': 5000,
    'royal': 10000,
  };
}
