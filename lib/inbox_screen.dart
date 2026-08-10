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
// UPDATED (v3):
//   - "New Chat" FAB lets the user start a conversation with ANY name,
//     not just the fixed dummy list. Search bar also offers a
//     "Start chat with '<query>'" option when there's no match.
//   - Replies are no longer picked from a tiny fixed array. A new
//     ChatReplyEngine reads the message you send (greeting / question /
//     compliment / emoji / general) and picks from a much larger,
//     rotating pool so it never feels scripted or repetitive.
//   - Call icon now opens a real CallScreen: ringing -> connected ->
//     live call timer -> mute / speaker / end call. (Note: this is a
//     fully working call UI simulation — actually ringing a real person
//     needs a backend + telephony/WebRTC layer, which this project
//     doesn't have yet.)
//   - UI polish: pulsing online dot, entrance animation on new bubbles,
//     nicer input bar, gradient FAB.
// ============================================================================

class InboxScreen extends StatefulWidget {
  const InboxScreen({super.key});

  @override
  State<InboxScreen> createState() => _InboxScreenState();
}

class _InboxScreenState extends State<InboxScreen> {
  // ── Conversation data (starter set — user can add any name via FAB) ────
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
  final _random = Random();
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

  bool get _hasExactMatch {
    final q = _query.trim().toLowerCase();
    if (q.isEmpty) return true;
    return _conversations
        .any((c) => (c['name'] as String).toLowerCase() == q);
  }

  // ── Start (or open) a chat with ANY name, not just the fixed list ──────
  void _startChatWithName(String rawName) {
    final name = rawName.trim();
    if (name.isEmpty) return;

    final existingIndex = _conversations.indexWhere(
      (c) => (c['name'] as String).toLowerCase() == name.toLowerCase(),
    );

    Map<String, dynamic> convo;
    if (existingIndex != -1) {
      convo = _conversations[existingIndex];
    } else {
      convo = {
        'name': name,
        'image': 'assets/no_such_asset.png', // falls back to initials avatar
        'lastMessage': 'Say hi to start the conversation!',
        'time': 'Now',
        'unread': 0,
        'online': _random.nextBool(),
        'verified': _random.nextBool(),
        'replies': const <String>[], // no fixed bank — engine handles it
      };
      setState(() => _conversations.insert(0, convo));
    }

    _openChat(convo, freshStart: existingIndex == -1);
  }

  void _showNewChatDialog() {
    final controller = TextEditingController();
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: const Text(
            'Start a new chat',
            style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16),
          ),
          content: TextField(
            controller: controller,
            autofocus: true,
            textCapitalization: TextCapitalization.words,
            decoration: InputDecoration(
              hintText: 'Enter a name (e.g. Kamlesh)',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            onSubmitted: (v) {
              Navigator.pop(context);
              _startChatWithName(v);
            },
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF9C0864),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              onPressed: () {
                Navigator.pop(context);
                _startChatWithName(controller.text);
              },
              child: const Text('Start Chat',
                  style: TextStyle(color: Colors.white)),
            ),
          ],
        );
      },
    );
  }

  void _openChat(Map<String, dynamic> convo, {bool freshStart = false}) {
    setState(() => convo['unread'] = 0);
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ChatDetailScreen(
          name: convo['name'],
          imagePath: convo['image'],
          isOnline: convo['online'] ?? false,
          isVerified: convo['verified'] ?? false,
          freshStart: freshStart,
          replyBank: List<String>.from(convo['replies'] ?? const []),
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
        floatingActionButton: Container(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: const LinearGradient(
              colors: [Color(0xFF3E0528), Color(0xFF9C0864)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF9C0864).withOpacity(0.4),
                blurRadius: 14,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: FloatingActionButton(
            onPressed: _showNewChatDialog,
            backgroundColor: Colors.transparent,
            elevation: 0,
            child: const Icon(Icons.chat_bubble_outline_rounded,
                color: Colors.white),
          ),
        ),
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
                        onSubmitted: (v) {
                          if (!_hasExactMatch) _startChatWithName(v);
                        },
                        style: const TextStyle(
                            color: Colors.white, fontSize: 13.5),
                        cursorColor: Colors.white,
                        decoration: const InputDecoration(
                          border: InputBorder.none,
                          prefixIcon:
                              Icon(Icons.search, color: Colors.white70, size: 20),
                          hintText: 'Search or start a new chat...',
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
                child: _filteredConversations.isEmpty && _hasExactMatch
                    ? const _EmptyInboxState()
                    : ListView.separated(
                        padding: const EdgeInsets.fromLTRB(16, 16, 16, 90),
                        itemCount: _filteredConversations.length +
                            (!_hasExactMatch ? 1 : 0),
                        separatorBuilder: (_, __) =>
                            const SizedBox(height: 10),
                        itemBuilder: (context, index) {
                          // "Start chat with '<query>'" row when no exact match
                          if (!_hasExactMatch &&
                              index == _filteredConversations.length) {
                            return GestureDetector(
                              onTap: () => _startChatWithName(_query),
                              child: Container(
                                padding: const EdgeInsets.all(14),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(16),
                                  border: Border.all(
                                    color: const Color(0xFF9C0864)
                                        .withOpacity(0.3),
                                    style: BorderStyle.solid,
                                  ),
                                ),
                                child: Row(
                                  children: [
                                    const Icon(Icons.person_add_alt_1_rounded,
                                        color: Color(0xFF9C0864)),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Text(
                                        'Start chat with "${_query.trim()}"',
                                        style: const TextStyle(
                                          fontWeight: FontWeight.w700,
                                          fontSize: 13,
                                          color: Color(0xFF9C0864),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          }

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
                                          child: _PulsingDot(size: 13),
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

// ── Small pulsing "online" dot — replaces the static green circle ──────────
class _PulsingDot extends StatefulWidget {
  final double size;
  const _PulsingDot({this.size = 13});

  @override
  State<_PulsingDot> createState() => _PulsingDotState();
}

class _PulsingDotState extends State<_PulsingDot>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1400),
  )..repeat(reverse: true);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        final glow = 0.25 + (_controller.value * 0.35);
        return Container(
          width: widget.size,
          height: widget.size,
          decoration: BoxDecoration(
            color: const Color(0xFF35C466),
            shape: BoxShape.circle,
            border: Border.all(color: Colors.white, width: 2),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF35C466).withOpacity(glow),
                blurRadius: 6,
                spreadRadius: 1,
              ),
            ],
          ),
        );
      },
    );
  }
}

// ── Shared avatar widget: real image if available, else a colored
//    initials avatar generated from the person's name. ─────────────────────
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
      const Color(0xFF8E24AA),
      const Color(0xFFD81B60),
    ];
    final index = name.codeUnits.fold<int>(0, (a, b) => a + b) % colors.length;
    return colors[index];
  }

  String _initials(String name) {
    final parts = name.trim().split(RegExp(r'\s+'));
    if (parts.isEmpty || parts.first.isEmpty) return '?';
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
            gradient: LinearGradient(
              colors: [
                _colorFromName(name),
                _colorFromName(name).withOpacity(0.7),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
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
            'Tap the chat button below to start a conversation',
            style: TextStyle(fontSize: 12, color: Color(0xFFAAAAAA)),
          ),
        ],
      ),
    );
  }
}

// ============================================================================
// ChatReplyEngine — generates varied, context-aware replies instead of
// picking from one tiny fixed array. Looks at what YOU typed (greeting,
// question, compliment, emoji-heavy, or general) and returns something
// relevant from a much larger rotating pool, never repeating the last
// reply back-to-back. If the contact has its own persona replies
// (replyBank), those are blended in as extra flavor rather than being
// the only source.
// ============================================================================
class ChatReplyEngine {
  static final _random = Random();

  static final List<String> _greetings = [
    'Hey! How\'s your day going?',
    'Hi there 😊 nice to hear from you.',
    'Hello! Good to see your message.',
    'Hey hey, what\'s up?',
    'Hi! I was just thinking about our profiles matching so well.',
  ];

  static final List<String> _questions = [
    'That\'s a good question — let me think, haan I\'d say yes.',
    'Hmm, honestly it depends, but I\'m open to it.',
    'Good que! I\'d love to talk more about that on a call.',
    'That\'s something my family would want to discuss too.',
    'I think so, but tell me your thoughts first?',
  ];

  static final List<String> _compliments = [
    'Aww that\'s sweet of you to say 🙂',
    'Thank you so much, that means a lot!',
    'Haha you\'re making me blush 😅',
    'That\'s really kind, thank you!',
  ];

  static final List<String> _emojiHeavy = [
    'Haha 😄 you\'re fun to talk to!',
    'Lol true 😂',
    'Aww 🥰',
    'Same energy 😆',
  ];

  static final List<String> _general = [
    'That\'s really interesting, tell me more!',
    'I get that completely.',
    'Achha, that makes sense.',
    'I feel the same way honestly.',
    'Let\'s talk more about this sometime, maybe on a call?',
    'That\'s a good point actually.',
    'Haha okay, noted 😄',
    'I appreciate you sharing that.',
    'Interesting! What made you think of that?',
    'Sounds good to me!',
    'I was actually about to say the same thing.',
    'That works well for me.',
  ];

  static String? _lastReply;

  static String generate(String userMessage, {List<String> extra = const []}) {
    final text = userMessage.toLowerCase().trim();

    List<String> pool;
    if (RegExp(r'\b(hi|hello|hey|hii|namaste)\b').hasMatch(text)) {
      pool = _greetings;
    } else if (text.contains('?')) {
      pool = _questions;
    } else if (RegExp(r'\b(nice|great|beautiful|sweet|amazing|lovely|good)\b')
        .hasMatch(text)) {
      pool = _compliments;
    } else if (RegExp(r'[😀-🙏]|haha|lol|😂|😄|🙂').hasMatch(userMessage)) {
      pool = _emojiHeavy;
    } else {
      pool = _general;
    }

    // Blend in the contact's own persona lines for extra flavor/variety.
    final combined = [...pool, ...extra];

    String reply;
    if (combined.length <= 1) {
      reply = combined.isEmpty ? _general.first : combined.first;
    } else {
      do {
        reply = combined[_random.nextInt(combined.length)];
      } while (reply == _lastReply);
    }
    _lastReply = reply;
    return reply;
  }
}

// ============================================================================
// ChatDetailScreen — full chat UI opened when a conversation is tapped.
// UPDATED: replies now come from ChatReplyEngine (contextual + varied)
// instead of one fixed array. Call icon opens a real CallScreen.
// ============================================================================

class ChatDetailScreen extends StatefulWidget {
  final String name;
  final String imagePath;
  final bool isOnline;
  final bool isVerified;
  final bool freshStart;
  final List<String> replyBank;

  const ChatDetailScreen({
    super.key,
    required this.name,
    required this.imagePath,
    this.isOnline = true,
    this.isVerified = false,
    this.freshStart = false,
    this.replyBank = const [],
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
    if (widget.freshStart) {
      _messages = [];
    } else {
      _messages = [
        {
          'text': 'Hi! I really liked your profile, would love to know more.',
          'isMe': false,
          'time': '10:20 AM',
        },
        {
          'text':
              'Hello! Thank you, I checked your profile too. Nice to connect!',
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
    final sentText = text;
    _messageController.clear();
    _scrollToBottom();
    _triggerReply(sentText);
  }

  // Simulates the other person seeing the message, typing, then replying
  // with something contextual instead of a fixed line.
  void _triggerReply(String userMessage) {
    _replyTimer?.cancel();
    setState(() => _isTyping = true);
    _scrollToBottom();

    final delay = Duration(milliseconds: 900 + _random.nextInt(1100));
    _replyTimer = Timer(delay, () {
      if (!mounted) return;
      final reply = ChatReplyEngine.generate(
        userMessage,
        extra: widget.replyBank,
      );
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

  void _addSystemMessage(String text) {
    setState(() {
      _messages.add({
        'text': text,
        'isMe': false,
        'system': true,
        'time': 'Just now',
      });
    });
    _scrollToBottom();
  }

  void _openCallScreen() async {
    final result = await Navigator.push<String>(
      context,
      MaterialPageRoute(
        builder: (context) => CallScreen(
          name: widget.name,
          imagePath: widget.imagePath,
        ),
      ),
    );
    if (result != null) {
      _addSystemMessage(result); // e.g. "Call ended · 02:14"
    }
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
                          const Positioned(
                            right: 0,
                            bottom: 0,
                            child: _PulsingDot(size: 11),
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
                    GestureDetector(
                      onTap: _openCallScreen,
                      child: Container(
                        padding: const EdgeInsets.all(9),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.15),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.call_rounded,
                            color: Colors.white, size: 17),
                      ),
                    ),
                  ],
                ),
              ),

              // ── Messages ──────────────────────────────────────────────
              Expanded(
                child: _messages.isEmpty && !_isTyping
                    ? Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            _Avatar(
                              imagePath: widget.imagePath,
                              name: widget.name,
                              size: 70,
                            ),
                            const SizedBox(height: 12),
                            Text(
                              'Say hi to ${widget.name.split(' ').first}!',
                              style: const TextStyle(
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF888888),
                              ),
                            ),
                          ],
                        ),
                      )
                    : ListView.builder(
                        controller: _scrollController,
                        padding: const EdgeInsets.all(16),
                        itemCount: _messages.length + (_isTyping ? 1 : 0),
                        itemBuilder: (context, index) {
                          if (_isTyping && index == _messages.length) {
                            return const _TypingBubble();
                          }
                          final msg = _messages[index];
                          final isSystem = msg['system'] == true;

                          if (isSystem) {
                            return Center(
                              child: Container(
                                margin: const EdgeInsets.symmetric(
                                    vertical: 10),
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 12, vertical: 6),
                                decoration: BoxDecoration(
                                  color: Colors.black.withOpacity(0.06),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    const Icon(Icons.call_rounded,
                                        size: 12, color: Color(0xFF888888)),
                                    const SizedBox(width: 5),
                                    Text(
                                      msg['text'],
                                      style: const TextStyle(
                                        fontSize: 11,
                                        color: Color(0xFF888888),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          }

                          final isMe = msg['isMe'] as bool;
                          return _AnimatedBubble(
                            key: ValueKey('$index-${msg['text']}'),
                            isMe: isMe,
                            child: Align(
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
                                  maxWidth:
                                      MediaQuery.of(context).size.width *
                                          0.72,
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
                                    bottomLeft:
                                        Radius.circular(isMe ? 14 : 2),
                                    bottomRight:
                                        Radius.circular(isMe ? 2 : 14),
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
                                        color: isMe
                                            ? Colors.white
                                            : const Color(0xFF333333),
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

// ── Small fade + slide entrance animation for each new bubble ─────────────
class _AnimatedBubble extends StatefulWidget {
  final Widget child;
  final bool isMe;
  const _AnimatedBubble({super.key, required this.child, required this.isMe});

  @override
  State<_AnimatedBubble> createState() => _AnimatedBubbleState();
}

class _AnimatedBubbleState extends State<_AnimatedBubble>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 260),
  )..forward();
  late final Animation<double> _fade =
      CurvedAnimation(parent: _controller, curve: Curves.easeOut);
  late final Animation<Offset> _slide = Tween<Offset>(
    begin: Offset(widget.isMe ? 0.08 : -0.08, 0),
    end: Offset.zero,
  ).animate(_fade);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fade,
      child: SlideTransition(position: _slide, child: widget.child),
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

// ============================================================================
// CallScreen — a fully working call UI: ringing -> connected -> live timer
// -> mute / speaker / end call. This gives the "call lagta hai" feel.
//
// IMPORTANT: this is a UI-level simulation. To actually ring and connect a
// real person you'd need a backend + telephony/WebRTC layer (e.g. Agora,
// Twilio Voice, or a custom signaling server) wired into this screen.
// ============================================================================

class CallScreen extends StatefulWidget {
  final String name;
  final String imagePath;

  const CallScreen({super.key, required this.name, required this.imagePath});

  @override
  State<CallScreen> createState() => _CallScreenState();
}

class _CallScreenState extends State<CallScreen>
    with SingleTickerProviderStateMixin {
  bool _connected = false;
  bool _muted = false;
  bool _speaker = false;
  Duration _elapsed = Duration.zero;
  Timer? _ringTimer;
  Timer? _callTimer;

  late final AnimationController _pulseController = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1500),
  )..repeat();

  @override
  void initState() {
    super.initState();
    // Simulate ringing, then auto-connect (as the other side "picking up").
    _ringTimer = Timer(Duration(milliseconds: 2200 + Random().nextInt(1400)),
        () {
      if (!mounted) return;
      setState(() => _connected = true);
      _callTimer = Timer.periodic(const Duration(seconds: 1), (_) {
        setState(() => _elapsed += const Duration(seconds: 1));
      });
    });
  }

  String _formatDuration(Duration d) {
    final m = d.inMinutes.remainder(60).toString().padLeft(2, '0');
    final s = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  void _endCall() {
    _ringTimer?.cancel();
    _callTimer?.cancel();
    final summary = _connected
        ? 'Call ended · ${_formatDuration(_elapsed)}'
        : 'Missed call';
    Navigator.pop(context, summary);
  }

  @override
  void dispose() {
    _ringTimer?.cancel();
    _callTimer?.cancel();
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF3E0528), Color(0xFF9C0864)],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: SafeArea(
            child: Column(
              children: [
                const SizedBox(height: 40),
                Text(
                  _connected ? 'On call' : 'Calling...',
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.8),
                    fontSize: 13,
                    letterSpacing: 0.5,
                  ),
                ),
                const SizedBox(height: 28),
                AnimatedBuilder(
                  animation: _pulseController,
                  builder: (context, child) {
                    final scale = _connected
                        ? 1.0
                        : 1.0 + (sin(_pulseController.value * 2 * pi) * 0.05);
                    return Transform.scale(scale: scale, child: child);
                  },
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      if (!_connected)
                        Container(
                          width: 150,
                          height: 150,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.white.withOpacity(0.08),
                          ),
                        ),
                      _Avatar(
                        imagePath: widget.imagePath,
                        name: widget.name,
                        size: 120,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                Text(
                  widget.name,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  _connected ? _formatDuration(_elapsed) : 'Ringing...',
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.85),
                    fontSize: 14,
                  ),
                ),
                const Spacer(),
                if (_connected)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 40),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _CallActionButton(
                          icon: _muted ? Icons.mic_off_rounded : Icons.mic_rounded,
                          label: _muted ? 'Unmute' : 'Mute',
                          active: _muted,
                          onTap: () => setState(() => _muted = !_muted),
                        ),
                        _CallActionButton(
                          icon: _speaker
                              ? Icons.volume_up_rounded
                              : Icons.volume_down_rounded,
                          label: 'Speaker',
                          active: _speaker,
                          onTap: () => setState(() => _speaker = !_speaker),
                        ),
                      ],
                    ),
                  ),
                const SizedBox(height: 36),
                GestureDetector(
                  onTap: _endCall,
                  child: Container(
                    width: 62,
                    height: 62,
                    decoration: BoxDecoration(
                      color: const Color(0xFFE53935),
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFFE53935).withOpacity(0.5),
                          blurRadius: 16,
                          offset: const Offset(0, 6),
                        ),
                      ],
                    ),
                    child: const Icon(Icons.call_end_rounded,
                        color: Colors.white, size: 28),
                  ),
                ),
                const SizedBox(height: 44),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _CallActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool active;
  final VoidCallback onTap;

  const _CallActionButton({
    required this.icon,
    required this.label,
    required this.onTap,
    this.active = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: active
                  ? Colors.white
                  : Colors.white.withOpacity(0.15),
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              color: active ? const Color(0xFF9C0864) : Colors.white,
              size: 24,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            label,
            style: TextStyle(
              color: Colors.white.withOpacity(0.85),
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }
}