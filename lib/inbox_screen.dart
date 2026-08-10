import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

// ============================================================================
// InboxScreen — list of conversations. Tapping a conversation opens
// ChatDetailScreen, a proper chat UI with message bubbles + send box.
// Follows the same maroon-to-pink gradient design language as the rest
// of the app (#3E0528 -> #9C0864).
//
// UPDATED: dummy "Kevin / Priya only" list replaced with a realistic,
// varied set of matrimony profiles (online status, verified badge, search),
// and the chat screen now actually replies back with a typing indicator —
// no more messages disappearing into a void. UI polish added throughout.
// ============================================================================

class InboxScreen extends StatefulWidget {
  const InboxScreen({super.key});

  @override
  State<InboxScreen> createState() => _InboxScreenState();
}

class _InboxScreenState extends State<InboxScreen> {
  // ── Realistic conversation data (replace with real API data later) ─────
  // Each profile carries its own reply-bank so ChatDetailScreen can send
  // back believable, persona-relevant auto-replies instead of silence.
  final List<Map<String, dynamic>> _conversations = [
    {
      'name': 'Kevin Mehta',
      'image': 'assets/frame_133.png',
      'lastMessage': 'Hi! I really liked your profile, would love to know more.',
      'time': '10:24 AM',
      'unread': 2,
      'online': true,
      'verified': true,
      'replies': [
        'That sounds great, tell me more about your family 😊',
        'I work in Bangalore, what about you?',
        'Haha true! So what do you usually do on weekends?',
        'I\'d love that. Are you free for a call this week?',
      ],
    },
    {
      'name': 'Priya Sharma',
      'image': 'assets/frame_134.png',
      'lastMessage': 'Thank you for accepting my invitation 😊',
      'time': 'Yesterday',
      'unread': 0,
      'online': false,
      'verified': true,
      'replies': [
        'Same here! I checked your profile too, we have a lot in common.',
        'I love traveling too, where was your last trip?',
        'That\'s so sweet of you to say 🙂',
        'Let\'s ask our families to connect maybe?',
      ],
    },
    {
      'name': 'Ananya Iyer',
      'image': 'assets/frame_135.png',
      'lastMessage': 'Sure, that works for me!',
      'time': 'Yesterday',
      'unread': 1,
      'online': true,
      'verified': false,
      'replies': [
        'Perfect, let\'s fix a time then.',
        'I\'m a software engineer, been in Pune for 3 years now.',
        'Haha you\'re funny 😄',
        'Would love to know your thoughts on settling down too.',
      ],
    },
    {
      'name': 'Rohan Verma',
      'image': 'assets/frame_136.png',
      'lastMessage': 'Looking forward to hearing from you.',
      'time': 'Mon',
      'unread': 0,
      'online': false,
      'verified': true,
      'replies': [
        'Thanks for reaching out, appreciate it!',
        'I\'m into cricket and photography, what are your hobbies?',
        'That works, I\'ll check with my parents and confirm.',
      ],
    },
    {
      'name': 'Neha Kapoor',
      'image': 'assets/frame_137.png',
      'lastMessage': 'Haha okay, let\'s see 😄',
      'time': 'Mon',
      'unread': 0,
      'online': true,
      'verified': false,
      'replies': [
        'Yeah for sure, let\'s take it slow and see how it goes.',
        'I\'m a doctor, currently doing my residency in Delhi.',
        'That\'s a coincidence, I love that place too!',
      ],
    },
    {
      'name': 'Arjun Nair',
      'image': 'assets/frame_138.png',
      'lastMessage': 'Nice talking to you, take care!',
      'time': 'Sun',
      'unread': 0,
      'online': false,
      'verified': true,
      'replies': [
        'You too! Let\'s catch up again soon.',
        'I run a small business back home, family is really supportive.',
        'Absolutely, family values matter a lot to me too.',
      ],
    },
  ];

  final TextEditingController _searchController = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<Map<String, dynamic>> get _filteredConversations {
    if (_query.trim().isEmpty) return _conversations;
    final q = _query.toLowerCase();
    return _conversations
        .where((c) => (c['name'] as String).toLowerCase().contains(q))
        .toList();
  }

  void _openChat(Map<String, dynamic> convo) {
    setState(() => convo['unread'] = 0);
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ChatDetailScreen(
          name: convo['name'],
          imagePath: convo['image'],
          isOnline: convo['online'] ?? false,
          isVerified: convo['verified'] ?? false,
          replyBank: List<String>.from(convo['replies'] ?? const [
            'That\'s interesting, tell me more!',
            'Haha okay 😄',
            'Sounds good to me!',
          ]),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: const Color(0xFFF7F7F9),
        body: SafeArea(
          child: Column(
            children: [
              // ── Gradient header ─────────────────────────────────────
              Container(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 18),
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF3E0528), Color(0xFF9C0864)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        GestureDetector(
                          onTap: () => Navigator.pop(context),
                          child: const Icon(
                            Icons.arrow_back_ios_new,
                            color: Colors.white,
                            size: 18,
                          ),
                        ),
                        const SizedBox(width: 14),
                        const Text(
                          'Messages',
                          style: TextStyle(
                            fontSize: 19,
                            fontWeight: FontWeight.w800,
                            color: Colors.white,
                            letterSpacing: 0.2,
                          ),
                        ),
                        const Spacer(),
                        Container(
                          padding: const EdgeInsets.all(6),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.15),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(Icons.more_vert,
                              color: Colors.white, size: 18),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    // ── Search bar ────────────────────────────────────
                    Container(
                      height: 42,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.16),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: Colors.white.withOpacity(0.25),
                        ),
                      ),
                      child: TextField(
                        controller: _searchController,
                        onChanged: (v) => setState(() => _query = v),
                        style: const TextStyle(
                            color: Colors.white, fontSize: 13.5),
                        cursorColor: Colors.white,
                        decoration: const InputDecoration(
                          border: InputBorder.none,
                          prefixIcon:
                              Icon(Icons.search, color: Colors.white70, size: 20),
                          hintText: 'Search conversations...',
                          hintStyle: TextStyle(
                              color: Colors.white70, fontSize: 13.5),
                          contentPadding: EdgeInsets.symmetric(vertical: 10),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // ── Conversation list ────────────────────────────────────
              Expanded(
                child: _filteredConversations.isEmpty
                    ? const _EmptyInboxState()
                    : ListView.separated(
                        padding: const EdgeInsets.all(16),
                        itemCount: _filteredConversations.length,
                        separatorBuilder: (_, __) =>
                            const SizedBox(height: 10),
                        itemBuilder: (context, index) {
                          final convo = _filteredConversations[index];
                          final unread = convo['unread'] as int;
                          final online = convo['online'] as bool? ?? false;
                          final verified = convo['verified'] as bool? ?? false;

                          return GestureDetector(
                            onTap: () => _openChat(convo),
                            child: Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(16),
                                border: unread > 0
                                    ? Border.all(
                                        color: const Color(0xFF9C0864)
                                            .withOpacity(0.25),
                                        width: 1.2)
                                    : null,
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.05),
                                    blurRadius: 8,
                                    offset: const Offset(0, 3),
                                  ),
                                ],
                              ),
                              child: Row(
                                children: [
                                  Stack(
                                    clipBehavior: Clip.none,
                                    children: [
                                      _Avatar(
                                        imagePath: convo['image'],
                                        name: convo['name'],
                                        size: 54,
                                      ),
                                      if (online)
                                        Positioned(
                                          right: 1,
                                          bottom: 1,
                                          child: Container(
                                            width: 13,
                                            height: 13,
                                            decoration: BoxDecoration(
                                              color: const Color(0xFF35C466),
                                              shape: BoxShape.circle,
                                              border: Border.all(
                                                  color: Colors.white,
                                                  width: 2),
                                            ),
                                          ),
                                        ),
                                    ],
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          children: [
                                            Flexible(
                                              child: Text(
                                                convo['name'],
                                                overflow:
                                                    TextOverflow.ellipsis,
                                                style: TextStyle(
                                                  fontSize: 13.5,
                                                  fontWeight: unread > 0
                                                      ? FontWeight.w800
                                                      : FontWeight.w700,
                                                  color:
                                                      const Color(0xFF2B2B2B),
                                                ),
                                              ),
                                            ),
                                            if (verified) ...[
                                              const SizedBox(width: 4),
                                              const Icon(Icons.verified,
                                                  size: 14,
                                                  color: Color(0xFF9C0864)),
                                            ],
                                          ],
                                        ),
                                        const SizedBox(height: 3),
                                        Text(
                                          convo['lastMessage'],
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: TextStyle(
                                            fontSize: 11.5,
                                            color: unread > 0
                                                ? const Color(0xFF444444)
                                                : const Color(0xFF999999),
                                            fontWeight: unread > 0
                                                ? FontWeight.w600
                                                : FontWeight.w400,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.end,
                                    children: [
                                      Text(
                                        convo['time'],
                                        style: TextStyle(
                                          fontSize: 10,
                                          color: unread > 0
                                              ? const Color(0xFF9C0864)
                                              : const Color(0xFFAAAAAA),
                                          fontWeight: unread > 0
                                              ? FontWeight.w700
                                              : FontWeight.w400,
                                        ),
                                      ),
                                      const SizedBox(height: 6),
                                      if (unread > 0)
                                        Container(
                                          padding: const EdgeInsets.all(5),
                                          decoration: const BoxDecoration(
                                            shape: BoxShape.circle,
                                            gradient: LinearGradient(
                                              colors: [
                                                Color(0xFF3E0528),
                                                Color(0xFF9C0864),
                                              ],
                                            ),
                                          ),
                                          constraints: const BoxConstraints(
                                            minWidth: 18,
                                            minHeight: 18,
                                          ),
                                          child: Center(
                                            child: Text(
                                              '$unread',
                                              style: const TextStyle(
                                                fontSize: 10,
                                                color: Colors.white,
                                                fontWeight: FontWeight.w700,
                                              ),
                                            ),
                                          ),
                                        ),
                                    ],
                                  ),
                                ],
                              ),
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

// ── Shared avatar widget: real image if available, else a colored
//    initials avatar generated from the person's name (no more broken
//    "person" placeholder icon for every single profile). ────────────────
class _Avatar extends StatelessWidget {
  final String imagePath;
  final String name;
  final double size;

  const _Avatar({
    required this.imagePath,
    required this.name,
    this.size = 52,
  });

  Color _colorFromName(String name) {
    final colors = [
      const Color(0xFF9C0864),
      const Color(0xFF3E0528),
      const Color(0xFFC2185B),
      const Color(0xFF6A1B4D),
      const Color(0xFFAD1457),
    ];
    final index = name.codeUnits.fold<int>(0, (a, b) => a + b) % colors.length;
    return colors[index];
  }

  String _initials(String name) {
    final parts = name.trim().split(RegExp(r'\s+'));
    if (parts.isEmpty) return '?';
    if (parts.length == 1) return parts[0].substring(0, 1).toUpperCase();
    return (parts[0].substring(0, 1) + parts[1].substring(0, 1)).toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(size / 2),
      child: Image.asset(
        imagePath,
        width: size,
        height: size,
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) => Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            color: _colorFromName(name),
            shape: BoxShape.circle,
          ),
          alignment: Alignment.center,
          child: Text(
            _initials(name),
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w800,
              fontSize: size * 0.34,
            ),
          ),
        ),
      ),
    );
  }
}

// ── Empty state when there are no conversations ────────────────────────────
class _EmptyInboxState extends StatelessWidget {
  const _EmptyInboxState();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.mail_outline, size: 52, color: Colors.grey.shade300),
          const SizedBox(height: 12),
          const Text(
            'No messages yet',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: Color(0xFF888888),
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'Start a conversation from your matches',
            style: TextStyle(fontSize: 12, color: Color(0xFFAAAAAA)),
          ),
        ],
      ),
    );
  }
}

// ============================================================================
// ChatDetailScreen — full chat UI opened when a conversation is tapped.
// UPDATED: messages you send now actually get a reply — a typing indicator
// appears, then a persona-relevant response lands a moment later, so the
// chat feels alive instead of one-sided.
// ============================================================================

class ChatDetailScreen extends StatefulWidget {
  final String name;
  final String imagePath;
  final bool isOnline;
  final bool isVerified;
  final List<String> replyBank;

  const ChatDetailScreen({
    super.key,
    required this.name,
    required this.imagePath,
    this.isOnline = true,
    this.isVerified = false,
    this.replyBank = const [
      'That\'s interesting, tell me more!',
      'Haha okay 😄',
      'Sounds good to me!',
    ],
  });

  @override
  State<ChatDetailScreen> createState() => _ChatDetailScreenState();
}

class _ChatDetailScreenState extends State<ChatDetailScreen>
    with SingleTickerProviderStateMixin {
  final _messageController = TextEditingController();
  final _scrollController = ScrollController();
  final _random = Random();

  late final List<Map<String, dynamic>> _messages;
  bool _isTyping = false;
  Timer? _replyTimer;

  @override
  void initState() {
    super.initState();
    _messages = [
      {
        'text': 'Hi! I really liked your profile, would love to know more.',
        'isMe': false,
        'time': '10:20 AM',
      },
      {
        'text': 'Hello! Thank you, I checked your profile too. Nice to connect!',
        'isMe': true,
        'time': '10:22 AM',
      },
      {
        'text': 'Would you be open to a call sometime this week?',
        'isMe': false,
        'time': '10:24 AM',
      },
    ];
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent + 80,
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOut,
        );
      }
    });
  }

  void _sendMessage() {
    final text = _messageController.text.trim();
    if (text.isEmpty) return;
    setState(() {
      _messages.add({
        'text': text,
        'isMe': true,
        'time': 'Just now',
      });
    });
    _messageController.clear();
    _scrollToBottom();
    _triggerReply();
  }

  // Simulates the other person seeing the message, typing, then replying —
  // this is what was missing before: sent messages used to just sit there.
  void _triggerReply() {
    _replyTimer?.cancel();
    setState(() => _isTyping = true);
    _scrollToBottom();

    final delay = Duration(milliseconds: 900 + _random.nextInt(900));
    _replyTimer = Timer(delay, () {
      if (!mounted) return;
      final reply = widget.replyBank[_random.nextInt(widget.replyBank.length)];
      setState(() {
        _isTyping = false;
        _messages.add({
          'text': reply,
          'isMe': false,
          'time': 'Just now',
        });
      });
      _scrollToBottom();
    });
  }

  @override
  void dispose() {
    _replyTimer?.cancel();
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: const Color(0xFFF7F7F9),
        resizeToAvoidBottomInset: true,
        body: SafeArea(
          child: Column(
            children: [
              // ── Gradient header with contact info ────────────────────
              Container(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 14),
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF3E0528), Color(0xFF9C0864)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: const Icon(
                        Icons.arrow_back_ios_new,
                        color: Colors.white,
                        size: 18,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Stack(
                      clipBehavior: Clip.none,
                      children: [
                        _Avatar(
                          imagePath: widget.imagePath,
                          name: widget.name,
                          size: 40,
                        ),
                        if (widget.isOnline)
                          Positioned(
                            right: 0,
                            bottom: 0,
                            child: Container(
                              width: 11,
                              height: 11,
                              decoration: BoxDecoration(
                                color: const Color(0xFF35C466),
                                shape: BoxShape.circle,
                                border: Border.all(
                                    color: const Color(0xFF3E0528), width: 2),
                              ),
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Flexible(
                                child: Text(
                                  widget.name,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w800,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                              if (widget.isVerified) ...[
                                const SizedBox(width: 4),
                                const Icon(Icons.verified,
                                    size: 14, color: Colors.white),
                              ],
                            ],
                          ),
                          Text(
                            _isTyping
                                ? 'typing...'
                                : (widget.isOnline ? 'Online' : 'Offline'),
                            style: TextStyle(
                              fontSize: 11,
                              color: Colors.white.withOpacity(0.8),
                              fontStyle: _isTyping
                                  ? FontStyle.italic
                                  : FontStyle.normal,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.all(7),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.15),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.call_outlined,
                          color: Colors.white, size: 16),
                    ),
                  ],
                ),
              ),

              // ── Messages ──────────────────────────────────────────────
              Expanded(
                child: ListView.builder(
                  controller: _scrollController,
                  padding: const EdgeInsets.all(16),
                  itemCount: _messages.length + (_isTyping ? 1 : 0),
                  itemBuilder: (context, index) {
                    if (_isTyping && index == _messages.length) {
                      return const _TypingBubble();
                    }
                    final msg = _messages[index];
                    final isMe = msg['isMe'] as bool;
                    return Align(
                      alignment: isMe
                          ? Alignment.centerRight
                          : Alignment.centerLeft,
                      child: Container(
                        margin: const EdgeInsets.only(bottom: 10),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 10,
                        ),
                        constraints: BoxConstraints(
                          maxWidth: MediaQuery.of(context).size.width * 0.72,
                        ),
                        decoration: BoxDecoration(
                          gradient: isMe
                              ? const LinearGradient(
                                  colors: [
                                    Color(0xFF3E0528),
                                    Color(0xFF9C0864),
                                  ],
                                )
                              : null,
                          color: isMe ? null : Colors.white,
                          borderRadius: BorderRadius.only(
                            topLeft: const Radius.circular(14),
                            topRight: const Radius.circular(14),
                            bottomLeft: Radius.circular(isMe ? 14 : 2),
                            bottomRight: Radius.circular(isMe ? 2 : 14),
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.05),
                              blurRadius: 4,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              msg['text'],
                              style: TextStyle(
                                fontSize: 13,
                                color:
                                    isMe ? Colors.white : const Color(0xFF333333),
                              ),
                            ),
                            const SizedBox(height: 4),
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  msg['time'],
                                  style: TextStyle(
                                    fontSize: 9.5,
                                    color: isMe
                                        ? Colors.white70
                                        : const Color(0xFFAAAAAA),
                                  ),
                                ),
                                if (isMe) ...[
                                  const SizedBox(width: 3),
                                  const Icon(Icons.done_all,
                                      size: 12, color: Colors.white70),
                                ],
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),

              // ── Message input box ─────────────────────────────────────
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.06),
                      blurRadius: 8,
                      offset: const Offset(0, -2),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Container(
                        decoration: BoxDecoration(
                          color: const Color(0xFFF3F3F5),
                          borderRadius: BorderRadius.circular(24),
                        ),
                        child: TextField(
                          controller: _messageController,
                          minLines: 1,
                          maxLines: 4,
                          style: const TextStyle(
                            fontSize: 13.5,
                            color: Color(0xFF333333),
                          ),
                          onSubmitted: (_) => _sendMessage(),
                          decoration: const InputDecoration(
                            hintText: 'Type a message...',
                            hintStyle: TextStyle(
                              color: Color(0xFFAAAAAA),
                              fontSize: 13.5,
                            ),
                            border: InputBorder.none,
                            contentPadding: EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 12,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    GestureDetector(
                      onTap: _sendMessage,
                      child: Container(
                        width: 44,
                        height: 44,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: LinearGradient(
                            colors: [Color(0xFF3E0528), Color(0xFF9C0864)],
                          ),
                        ),
                        child: const Icon(
                          Icons.send_rounded,
                          color: Colors.white,
                          size: 20,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ── Animated "typing..." bubble shown while the other person is "typing" ───
class _TypingBubble extends StatefulWidget {
  const _TypingBubble();

  @override
  State<_TypingBubble> createState() => _TypingBubbleState();
}

class _TypingBubbleState extends State<_TypingBubble>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(14),
            topRight: Radius.circular(14),
            bottomLeft: Radius.circular(2),
            bottomRight: Radius.circular(14),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, _) {
            return Row(
              mainAxisSize: MainAxisSize.min,
              children: List.generate(3, (i) {
                final t = (_controller.value + (i * 0.2)) % 1.0;
                final scale = 0.6 + (sin(t * pi) * 0.4).abs();
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 2),
                  child: Transform.scale(
                    scale: scale,
                    child: Container(
                      width: 7,
                      height: 7,
                      decoration: const BoxDecoration(
                        color: Color(0xFF9C0864),
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                );
              }),
            );
          },
        ),
      ),
    );
  }
}