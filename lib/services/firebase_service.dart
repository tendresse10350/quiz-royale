import 'package:quiz_royale/models/user.dart';

class FirebaseService {
  static final FirebaseService _instance = FirebaseService._internal();
  factory FirebaseService() => _instance;
  FirebaseService._internal();

  bool _initialized = false;
  bool get isInitialized => _initialized;

  void init() {
    _initialized = true;
  }

  Future<bool> saveUserProfile(QuizUser user) async {
    try {
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<QuizUser?> loadUserProfile(String userId) async {
    try {
      await Future.delayed(const Duration(milliseconds: 500));
      return null;
    } catch (e) {
      return null;
    }
  }

  Future<bool> updateScore(String userId, int score) async {
    try {
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<bool> createMatch(List<String> playerIds) async {
    try {
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<List<Map<String, dynamic>>> getLeaderboard() async {
    try {
      return [];
    } catch (e) {
      return [];
    }
  }

  Future<bool> sendFriendRequest(String fromUserId, String toUserId) async {
    try {
      return true;
    } catch (e) {
      return false;
    }
  }

  void dispose() {}
}
