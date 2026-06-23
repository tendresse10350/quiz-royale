import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'package:quiz_royale/config/theme.dart';
import 'package:quiz_royale/providers/user_provider.dart';

class ChatScreen extends StatefulWidget {
  final String? friendId;
  const ChatScreen({super.key, this.friendId});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> with TickerProviderStateMixin {
  final _messageController = TextEditingController();
  final _scrollController = ScrollController();
  String? _selectedFriend;
  final Map<String, List<ChatMessage>> _conversations = {};

  @override
  void initState() {
    super.initState();
    _populateSampleMessages();
    if (widget.friendId != null) _selectedFriend = widget.friendId;
  }

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _populateSampleMessages() {
    const sampleFriends = ['Alice', 'Bob', 'Charlie', 'Diana', 'Eve'];
    final sampleMessages = [
      ChatMessage('Salut ! Prêt pour une partie ?', true, DateTime.now().subtract(const Duration(minutes: 5))),
      ChatMessage('Oui, j\'arrive !', false, DateTime.now().subtract(const Duration(minutes: 4))),
      ChatMessage('Bien joué tout à l\'heure !', true, DateTime.now().subtract(const Duration(minutes: 30))),
      ChatMessage('Merci ! La prochaine fois je gagne 😄', false, DateTime.now().subtract(const Duration(minutes: 29))),
      ChatMessage('On refait une partie ?', true, DateTime.now().subtract(const Duration(hours: 1))),
      ChatMessage('Pas maintenant, je bosse 😅', false, DateTime.now().subtract(const Duration(hours: 1))),
    ];
    for (final friend in sampleFriends) {
      _conversations[friend] = List.from(sampleMessages.where((m) => _conversations.length.isEven ? m.isMine : !m.isMine));
    }
  }

  void _sendMessage() {
    final text = _messageController.text.trim();
    if (text.isEmpty || _selectedFriend == null) return;
    setState(() {
      _conversations[_selectedFriend]!.add(ChatMessage(text, true, DateTime.now()));
      _messageController.clear();
    });
    Future.delayed(const Duration(seconds: 1), () {
      if (mounted && _selectedFriend != null) {
        final replies = ['Exact !', 'Haha 😄', 'Bon courage !', 'Oui carrément', 'D\'accord', 'OK !', 'Je vois', 'Pas mal !'];
        setState(() {
          _conversations[_selectedFriend]!.add(ChatMessage(replies[DateTime.now().millisecond % replies.length], false, DateTime.now()));
        });
        _scrollToBottom();
      }
    });
    _scrollToBottom();
  }

  void _scrollToBottom() {
    Future.delayed(const Duration(milliseconds: 100), () {
      if (_scrollController.hasClients) _scrollController.animateTo(_scrollController.position.maxScrollExtent, duration: const Duration(milliseconds: 300), curve: Curves.easeOut);
    });
  }

  @override
  Widget build(BuildContext context) {
    final user = context.watch<UserProvider>();
    final friends = user.currentUser?.friends ?? [];
    final allFriends = ['Alice', 'Bob', 'Charlie', 'Diana', 'Eve', ...friends];
    final displayFriends = allFriends.toSet().toList();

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
                    IconButton(icon: const Icon(Icons.arrow_back, color: Colors.white70), onPressed: () => context.go('/friends')),
                    const Spacer(),
                    Text(_selectedFriend != null ? '💬 $_selectedFriend' : '💬 CHAT', style: const TextStyle(color: QuizRoyaleTheme.royalGold, fontSize: 20, fontWeight: FontWeight.bold, letterSpacing: 1)),
                    const Spacer(),
                    const SizedBox(width: 48),
                  ],
                ),
              ),
              if (_selectedFriend == null)
                _buildFriendList(displayFriends)
              else
                _buildChatView(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFriendList(List<String> friends) {
    return Expanded(
      child: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: friends.length,
        itemBuilder: (context, index) {
          final friend = friends[index];
          final lastMsg = _conversations[friend]?.isNotEmpty == true ? _conversations[friend]!.last : null;
          return GestureDetector(
            onTap: () => setState(() => _selectedFriend = friend),
            child: Container(
              margin: const EdgeInsets.only(bottom: 8),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(color: QuizRoyaleTheme.surfaceCard, borderRadius: BorderRadius.circular(12)),
              child: Row(
                children: [
                  CircleAvatar(backgroundColor: QuizRoyaleTheme.royalPurple, child: Text(friend[0], style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold))),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(friend, style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                        if (lastMsg != null) Text(lastMsg.text, style: const TextStyle(color: Colors.white54, fontSize: 13), maxLines: 1, overflow: TextOverflow.ellipsis),
                      ],
                    ),
                  ),
                  if (lastMsg != null) Text(_formatTime(lastMsg.time), style: const TextStyle(color: Colors.white38, fontSize: 11)),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildChatView() {
    final messages = _conversations[_selectedFriend] ?? [];
    return Expanded(
      child: Column(
        children: [
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              itemCount: messages.length,
              itemBuilder: (context, index) {
                final msg = messages[index];
                return Align(
                  alignment: msg.isMine ? Alignment.centerRight : Alignment.centerLeft,
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 8),
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                    decoration: BoxDecoration(
                      color: msg.isMine ? QuizRoyaleTheme.royalPurple.withValues(alpha: 0.6) : QuizRoyaleTheme.surfaceCard,
                      borderRadius: BorderRadius.circular(16).copyWith(
                        bottomRight: msg.isMine ? const Radius.circular(4) : null,
                        bottomLeft: !msg.isMine ? const Radius.circular(4) : null,
                      ),
                    ),
                    constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.75),
                    child: Column(
                      crossAxisAlignment: msg.isMine ? CrossAxisAlignment.end : CrossAxisAlignment.start,
                      children: [
                        Text(msg.text, style: const TextStyle(color: Colors.white, fontSize: 15)),
                        const SizedBox(height: 4),
                        Text(_formatTime(msg.time), style: const TextStyle(color: Colors.white38, fontSize: 10)),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          Container(
            margin: const EdgeInsets.all(12),
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(color: QuizRoyaleTheme.surfaceCard, borderRadius: BorderRadius.circular(24)),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _messageController,
                    style: const TextStyle(color: Colors.white),
                    decoration: const InputDecoration(hintText: 'Écrire un message...', hintStyle: TextStyle(color: Colors.white38), border: InputBorder.none, contentPadding: EdgeInsets.symmetric(vertical: 12)),
                    onSubmitted: (_) => _sendMessage(),
                  ),
                ),
                IconButton(icon: const Icon(Icons.send, color: QuizRoyaleTheme.royalGold), onPressed: _sendMessage),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _formatTime(DateTime time) {
    final now = DateTime.now();
    final diff = now.difference(time);
    if (diff.inMinutes < 1) return 'à l\'instant';
    if (diff.inHours < 1) return 'il y a ${diff.inMinutes}min';
    if (diff.inDays < 1) return 'il y a ${diff.inHours}h';
    return '${time.hour}:${time.minute.toString().padLeft(2, '0')}';
  }
}

class ChatMessage {
  final String text;
  final bool isMine;
  final DateTime time;
  const ChatMessage(this.text, this.isMine, this.time);
}
