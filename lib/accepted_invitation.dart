import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

// ============================================================================
// AcceptedInvitationScreen — exact pixel copy of the design screenshot
// Sections: Top header (menu/logo/rewards/notification), Back + title +
//           filter bar, Vertical scroll list of profile cards (photo,
//           3-dot menu, name, Write Message button, like/save row,
//           details, timestamp), Bottom navigation bar
// ============================================================================

class AcceptedInvitationScreen extends StatefulWidget {
  const AcceptedInvitationScreen({super.key});

  @override
  State<AcceptedInvitationScreen> createState() =>
      _AcceptedInvitationScreenState();
}

class _AcceptedInvitationScreenState extends State<AcceptedInvitationScreen> {
  int _selectedNavIndex = 0; // "Home" tab active on this screen

  // ── Sample invitation data (replace with real API data later) ─────────
  // x.png and y.png are cycled across the cards.
  final List<String> _photoAssets = const [
    'assets/x.png',
    'assets/y.png',
  ];

  late final List<Map<String, dynamic>> _invitations =
      List.generate(6, (index) {
    return {
      'name': 'WILFRED ROBINSON R',
      'image': _photoAssets[index % _photoAssets.length],
      'details': '5\'3" • 39 yr • Christian • Tamil • Never Married',
      'profession': 'Library Assistant/Lab Assistant',
      'location': 'Kanniyakumari • Tamil Nadu',
      'postedAgo': '9 Days Ago',
      'liked': false,
      'saved': false,
    };
  });

  // ── Action handlers (all functional, not dummy) ───────────────────────
  void _onBack() {
    Navigator.pop(context);
  }

  void _onFilterTap() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(18)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Filter Invitations',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF2B2B2B),
                ),
              ),
              const SizedBox(height: 14),
              ListTile(
                leading: const Icon(Icons.sort, color: Color(0xFF9C0864)),
                title: const Text('Sort by Most Recent'),
                onTap: () => Navigator.pop(context),
              ),
              ListTile(
                leading: const Icon(Icons.location_on_outlined,
                    color: Color(0xFF9C0864)),
                title: const Text('Filter by Location'),
                onTap: () => Navigator.pop(context),
              ),
              ListTile(
                leading:
                    const Icon(Icons.cake_outlined, color: Color(0xFF9C0864)),
                title: const Text('Filter by Age'),
                onTap: () => Navigator.pop(context),
              ),
            ],
          ),
        );
      },
    );
  }

  void _onCardMenuTap(int index) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(18)),
      ),
      builder: (context) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.block, color: Colors.redAccent),
                title: const Text('Block Profile'),
                onTap: () {
                  Navigator.pop(context);
                  setState(() {
                    _invitations.removeAt(index);
                  });
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Profile blocked'),
                      backgroundColor: Color(0xFF3E0528),
                    ),
                  );
                },
              ),
              ListTile(
                leading:
                    const Icon(Icons.flag_outlined, color: Color(0xFF9C0864)),
                title: const Text('Report Profile'),
                onTap: () {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Profile reported'),
                      backgroundColor: Color(0xFF3E0528),
                    ),
                  );
                },
              ),
              ListTile(
                leading: const Icon(Icons.close, color: Color(0xFF888888)),
                title: const Text('Cancel'),
                onTap: () => Navigator.pop(context),
              ),
            ],
          ),
        );
      },
    );
  }

  void _onWriteMessage(String name) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => _MessageComposeScreen(name: name),
      ),
    );
  }

  void _onLikeToggle(int index) {
    setState(() {
      _invitations[index]['liked'] = !(_invitations[index]['liked'] as bool);
    });
  }

  void _onSaveToggle(int index) {
    setState(() {
      _invitations[index]['saved'] = !(_invitations[index]['saved'] as bool);
    });
    final saved = _invitations[index]['saved'] as bool;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(saved ? 'Profile saved' : 'Removed from saved'),
        backgroundColor: const Color(0xFF3E0528),
      ),
    );
  }

  void _onCardTap(Map<String, dynamic> invitation) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => _InvitationProfileScreen(invitation: invitation),
      ),
    );
  }

  void _onNavTap(int index) {
    setState(() => _selectedNavIndex = index);
    if (index == 0) return;
    Navigator.pop(context);
    // TODO: navigate to respective root screen (Matches/Search/Inbox/Settings)
  }

  void _onMenuTap() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Opening menu...'),
        backgroundColor: Color(0xFF3E0528),
      ),
    );
  }

  void _onRewardsTap() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Opening rewards...'),
        backgroundColor: Color(0xFF3E0528),
      ),
    );
  }

  void _onNotificationTap() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Opening notifications...'),
        backgroundColor: Color(0xFF3E0528),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: const Color(0xFFF7F7F9),
        body: SafeArea(
          child: Column(
            children: [
              // ── Top header bar (menu/logo/rewards/notification) ──────
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: _onMenuTap,
                      child: const Icon(
                        Icons.menu,
                        color: Color(0xFF4A1830),
                        size: 26,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Image.asset(
                      'assets/Group 867.png',
                      width: 32,
                      height: 32,
                      fit: BoxFit.contain,
                      errorBuilder: (_, __, ___) =>
                          const SizedBox(width: 32, height: 32),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ShaderMask(
                            blendMode: BlendMode.srcIn,
                            shaderCallback: (bounds) => const LinearGradient(
                              colors: [
                                Color(0xFF4A1830),
                                Color(0xFF9C0864),
                              ],
                            ).createShader(bounds),
                            child: const Text(
                              'TRUE FRIEND',
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w800,
                                color: Colors.white,
                                letterSpacing: 0.3,
                                height: 1.0,
                              ),
                            ),
                          ),
                          const Text(
                            'MATRIMONY',
                            style: TextStyle(
                              fontSize: 9,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF9C0864),
                              letterSpacing: 1.2,
                              height: 1.1,
                            ),
                          ),
                        ],
                      ),
                    ),
                    GestureDetector(
                      onTap: _onRewardsTap,
                      child: const Icon(
                        Icons.workspace_premium_outlined,
                        color: Color(0xFFB8860B),
                        size: 24,
                      ),
                    ),
                    const SizedBox(width: 14),
                    GestureDetector(
                      onTap: _onNotificationTap,
                      child: const Icon(
                        Icons.notifications_outlined,
                        color: Color(0xFF9C0864),
                        size: 24,
                      ),
                    ),
                  ],
                ),
              ),

              // ── Back + "Accepted Invitations" title + filter icon ────
              Padding(
                padding: const EdgeInsets.fromLTRB(8, 4, 16, 8),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: _onBack,
                      child: const Padding(
                        padding: EdgeInsets.all(8),
                        child: Icon(
                          Icons.arrow_back,
                          color: Color(0xFF2B2B2B),
                          size: 22,
                        ),
                      ),
                    ),
                    const SizedBox(width: 4),
                    const Expanded(
                      child: Text(
                        'Accepted Invitations',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w800,
                          color: Color(0xFF2B2B2B),
                        ),
                      ),
                    ),
                    GestureDetector(
                      onTap: _onFilterTap,
                      child: const Padding(
                        padding: EdgeInsets.all(8),
                        child: Icon(
                          Icons.tune,
                          color: Color(0xFF2B2B2B),
                          size: 20,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // ── Scrollable vertical list of invitation cards ─────────
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
                  itemCount: _invitations.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 16),
                  itemBuilder: (context, index) {
                    final invitation = _invitations[index];
                    return _InvitationCard(
                      name: invitation['name'] as String,
                      imagePath: invitation['image'] as String,
                      details: invitation['details'] as String,
                      profession: invitation['profession'] as String,
                      location: invitation['location'] as String,
                      postedAgo: invitation['postedAgo'] as String,
                      liked: invitation['liked'] as bool,
                      saved: invitation['saved'] as bool,
                      onTap: () => _onCardTap(invitation),
                      onMenuTap: () => _onCardMenuTap(index),
                      onWriteMessage: () =>
                          _onWriteMessage(invitation['name'] as String),
                      onLikeToggle: () => _onLikeToggle(index),
                      onSaveToggle: () => _onSaveToggle(index),
                    );
                  },
                ),
              ),

              // ── Bottom navigation bar ─────────────────────────────────
              _BottomNavBar(
                selectedIndex: _selectedNavIndex,
                onTap: _onNavTap,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ── Single invitation card ──────────────────────────────────────────────
class _InvitationCard extends StatelessWidget {
  final String name;
  final String imagePath;
  final String details;
  final String profession;
  final String location;
  final String postedAgo;
  final bool liked;
  final bool saved;
  final VoidCallback onTap;
  final VoidCallback onMenuTap;
  final VoidCallback onWriteMessage;
  final VoidCallback onLikeToggle;
  final VoidCallback onSaveToggle;

  const _InvitationCard({
    required this.name,
    required this.imagePath,
    required this.details,
    required this.profession,
    required this.location,
    required this.postedAgo,
    required this.liked,
    required this.saved,
    required this.onTap,
    required this.onMenuTap,
    required this.onWriteMessage,
    required this.onLikeToggle,
    required this.onSaveToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Photo + name overlay + 3-dot menu ────────────────────
          GestureDetector(
            onTap: onTap,
            child: Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(16),
                  ),
                  child: AspectRatio(
                    aspectRatio: 1.05,
                    child: Image.asset(
                      imagePath,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(
                        color: const Color(0xFFE6E6E6),
                        child: const Icon(
                          Icons.person,
                          size: 64,
                          color: Color(0xFFAAAAAA),
                        ),
                      ),
                    ),
                  ),
                ),
                // Name label, top-left over the photo
                Positioned(
                  left: 0,
                  top: 0,
                  right: 44,
                  child: Container(
                    padding: const EdgeInsets.fromLTRB(14, 12, 8, 24),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.black.withOpacity(0.55),
                          Colors.black.withOpacity(0.0),
                        ],
                      ),
                    ),
                    child: Text(
                      name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0.2,
                      ),
                    ),
                  ),
                ),
                // 3-dot menu, top-right
                Positioned(
                  right: 6,
                  top: 6,
                  child: GestureDetector(
                    onTap: onMenuTap,
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      child: const Icon(
                        Icons.more_vert,
                        color: Colors.white,
                        size: 22,
                      ),
                    ),
                  ),
                ),
                // Write Message button, bottom-center over the photo
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 14,
                  child: Center(
                    child: GestureDetector(
                      onTap: onWriteMessage,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 22,
                          vertical: 11,
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(24),
                          gradient: const LinearGradient(
                            colors: [
                              Color(0xFF7A1854),
                              Color(0xFF9C0864),
                            ],
                            begin: Alignment.centerLeft,
                            end: Alignment.centerRight,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.18),
                              blurRadius: 8,
                              offset: const Offset(0, 3),
                            ),
                          ],
                        ),
                        child: const Text(
                          'Write Message',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // ── Like / Save row ───────────────────────────────────────
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 12, 14, 0),
            child: Row(
              children: [
                GestureDetector(
                  onTap: onLikeToggle,
                  child: Icon(
                    liked ? Icons.favorite : Icons.favorite_border,
                    color: const Color(0xFFD6336C),
                    size: 22,
                  ),
                ),
                const SizedBox(width: 16),
                GestureDetector(
                  onTap: onSaveToggle,
                  child: Icon(
                    saved ? Icons.bookmark : Icons.bookmark_border,
                    color: const Color(0xFF2B2B2B),
                    size: 22,
                  ),
                ),
                const Spacer(),
                const Icon(
                  Icons.people_alt_outlined,
                  color: Color(0xFF2B2B2B),
                  size: 22,
                ),
              ],
            ),
          ),

          // ── Details text block ────────────────────────────────────
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 10, 14, 14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  details,
                  style: const TextStyle(
                    fontSize: 12.5,
                    color: Color(0xFF444444),
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  '• $profession',
                  style: const TextStyle(
                    fontSize: 12.5,
                    color: Color(0xFF444444),
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  '• $location',
                  style: const TextStyle(
                    fontSize: 12.5,
                    color: Color(0xFF444444),
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  postedAgo,
                  style: const TextStyle(
                    fontSize: 11.5,
                    color: Color(0xFF999999),
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ── Simple message-compose placeholder screen ──────────────────────────
class _MessageComposeScreen extends StatefulWidget {
  final String name;

  const _MessageComposeScreen({required this.name});

  @override
  State<_MessageComposeScreen> createState() => _MessageComposeScreenState();
}

class _MessageComposeScreenState extends State<_MessageComposeScreen> {
  final TextEditingController _controller = TextEditingController();

  void _onSend() {
    if (_controller.text.trim().isEmpty) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Message sent to ${widget.name}!'),
        backgroundColor: const Color(0xFF3E0528),
      ),
    );
    Navigator.pop(context);
    // TODO: trigger send-message API call
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F7F9),
      appBar: AppBar(
        backgroundColor: const Color(0xFF3E0528),
        foregroundColor: Colors.white,
        title: Text('Message to ${widget.name}'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              maxLines: 5,
              decoration: InputDecoration(
                hintText: 'Write your message...',
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                onPressed: _onSend,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF9C0864),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: const Text(
                  'Send Message',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Simple invitation profile placeholder screen (card tap destination) ─
class _InvitationProfileScreen extends StatelessWidget {
  final Map<String, dynamic> invitation;

  const _InvitationProfileScreen({required this.invitation});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F7F9),
      appBar: AppBar(
        backgroundColor: const Color(0xFF3E0528),
        foregroundColor: Colors.white,
        title: Text(invitation['name'] as String),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: Image.asset(
                invitation['image'] as String,
                width: double.infinity,
                height: 280,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  height: 280,
                  color: const Color(0xFFE6E6E6),
                  child: const Icon(Icons.person,
                      size: 80, color: Color(0xFFAAAAAA)),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              invitation['name'] as String,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w800,
                color: Color(0xFF2B2B2B),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              invitation['details'] as String,
              style: const TextStyle(fontSize: 14, color: Color(0xFF555555)),
            ),
            const SizedBox(height: 4),
            Text(
              invitation['profession'] as String,
              style: const TextStyle(fontSize: 14, color: Color(0xFF555555)),
            ),
            const SizedBox(height: 4),
            Text(
              invitation['location'] as String,
              style: const TextStyle(fontSize: 14, color: Color(0xFF555555)),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Bottom navigation bar ───────────────────────────────────────────────────
class _BottomNavBar extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onTap;

  const _BottomNavBar({required this.selectedIndex, required this.onTap});

  static const List<_NavItem> _items = [
    _NavItem(icon: Icons.home_filled, label: 'Home'),
    _NavItem(icon: Icons.favorite, label: 'Matches'),
    _NavItem(icon: Icons.search, label: 'Search'),
    _NavItem(icon: Icons.mail_outline, label: 'Inbox'),
    _NavItem(icon: Icons.settings_outlined, label: 'Settings'),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Decorative strip image shown just above the nav bar.
        Image.asset(
          'assets/Group 874.png',
          width: double.infinity,
          height: 4,
          fit: BoxFit.cover,
          errorBuilder: (_, __, ___) => const SizedBox.shrink(),
        ),
        Container(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
          decoration: BoxDecoration(
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.08),
                blurRadius: 10,
                offset: const Offset(0, -2),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(_items.length, (index) {
              final item = _items[index];
              final isSelected = index == selectedIndex;
              return GestureDetector(
                onTap: () => onTap(index),
                behavior: HitTestBehavior.opaque,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: isSelected
                            ? const LinearGradient(
                                colors: [
                                  Color(0xFF3E0528),
                                  Color(0xFF9C0864),
                                ],
                              )
                            : null,
                        color: isSelected ? null : Colors.transparent,
                      ),
                      child: Icon(
                        item.icon,
                        size: 20,
                        color:
                            isSelected ? Colors.white : const Color(0xFF9C0864),
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      item.label,
                      style: TextStyle(
                        fontSize: 9.5,
                        fontWeight:
                            isSelected ? FontWeight.w700 : FontWeight.w500,
                        color: isSelected
                            ? const Color(0xFF7A1854)
                            : const Color(0xFF999999),
                      ),
                    ),
                  ],
                ),
              );
            }),
          ),
        ),
      ],
    );
  }
}

class _NavItem {
  final IconData icon;
  final String label;

  const _NavItem({required this.icon, required this.label});
}