import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:quiz_royale/config/theme.dart';
import 'package:quiz_royale/providers/game_provider.dart';
import 'package:quiz_royale/providers/user_provider.dart';
import 'package:quiz_royale/screens/home/home_screen.dart';
import 'package:quiz_royale/screens/solo/solo_screen.dart';
import 'package:quiz_royale/screens/local/local_screen.dart';
import 'package:quiz_royale/screens/multiplayer/multiplayer_screen.dart';
import 'package:quiz_royale/screens/tournament/tournament_screen.dart';
import 'package:quiz_royale/screens/party/party_screen.dart';
import 'package:quiz_royale/screens/game/quiz_screen.dart';
import 'package:quiz_royale/screens/game/duel_screen.dart';
import 'package:quiz_royale/screens/game/memory_screen.dart';
import 'package:quiz_royale/screens/game/categories_screen.dart';
import 'package:quiz_royale/screens/game/surprise_screen.dart';
import 'package:quiz_royale/screens/game/vote_screen.dart';
import 'package:quiz_royale/screens/game/finale_screen.dart';
import 'package:quiz_royale/screens/profile/profile_screen.dart';
import 'package:quiz_royale/screens/shop/shop_screen.dart';
import 'package:quiz_royale/screens/friends/friends_screen.dart';
import 'package:quiz_royale/screens/chat/chat_screen.dart';
import 'package:quiz_royale/screens/leaderboard/leaderboard_screen.dart';

final GoRouter _router = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(path: '/', name: 'home', builder: (context, state) => const HomeScreen()),
    GoRoute(path: '/solo', name: 'solo', builder: (context, state) => const SoloScreen()),
    GoRoute(path: '/local', name: 'local', builder: (context, state) => const LocalScreen()),
    GoRoute(path: '/multiplayer', name: 'multiplayer', builder: (context, state) => const MultiplayerScreen()),
    GoRoute(path: '/tournament', name: 'tournament', builder: (context, state) => const TournamentScreen()),
    GoRoute(path: '/party', name: 'party', builder: (context, state) => const PartyScreen()),
    GoRoute(path: '/quiz', name: 'quiz', builder: (context, state) => const QuizScreen()),
    GoRoute(path: '/duel', name: 'duel', builder: (context, state) => const DuelScreen()),
    GoRoute(path: '/memory', name: 'memory', builder: (context, state) => const MemoryScreen()),
    GoRoute(path: '/categories', name: 'categories', builder: (context, state) => const CategoriesScreen()),
    GoRoute(path: '/surprise', name: 'surprise', builder: (context, state) => const SurpriseScreen()),
    GoRoute(path: '/vote', name: 'vote', builder: (context, state) => const VoteScreen()),
    GoRoute(path: '/finale', name: 'finale', builder: (context, state) => const FinaleScreen()),
    GoRoute(path: '/profile', name: 'profile', builder: (context, state) => const ProfileScreen()),
    GoRoute(path: '/shop', name: 'shop', builder: (context, state) => const ShopScreen()),
    GoRoute(path: '/friends', name: 'friends', builder: (context, state) => const FriendsScreen()),
    GoRoute(path: '/chat', name: 'chat', builder: (context, state) => ChatScreen(friendId: state.extra is String ? state.extra as String : null)),
    GoRoute(path: '/leaderboard', name: 'leaderboard', builder: (context, state) => const LeaderboardScreen()),
  ],
);

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  if (!kIsWeb) {
    try {
      await SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
      await SystemChrome.setPreferredOrientations([
        DeviceOrientation.portraitUp,
        DeviceOrientation.portraitDown,
      ]);
    } catch (e) {
      debugPrint('SystemChrome error: $e');
    }
  }

  try {
    await Firebase.initializeApp().timeout(const Duration(seconds: 5));
  } catch (e) {
    debugPrint('Firebase init error: $e');
  }

  runApp(const QuizRoyaleApp());
}

class QuizRoyaleApp extends StatelessWidget {
  const QuizRoyaleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => UserProvider()..createDefaultUser('Joueur')),
        ChangeNotifierProvider(create: (_) => GameProvider()),
      ],
      child: MaterialApp.router(
        title: 'Quiz Royale',
        debugShowCheckedModeBanner: false,
        theme: QuizRoyaleTheme.lightTheme,
        darkTheme: QuizRoyaleTheme.darkTheme,
        themeMode: ThemeMode.dark,
        routerConfig: _router,
      ),
    );
  }
}
