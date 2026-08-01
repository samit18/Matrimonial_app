import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

// ============================================================================
// PendingInvitationScreen — exact pixel copy of the design screenshot
// Sections: Header (back + title + filter), Invitation cards (photo,
//           3-dot menu, accept/reject buttons, details row, message/like
//           icons, posted-time), Bottom navigation bar
// ============================================================================

class PendingInvitationScreen extends StatefulWidget {
  const PendingInvitationScreen({super.key});

  @override
  State<PendingInvitationScreen> createState() =>
      _PendingInvitationScreenState();
}

class _PendingInvitationScreenState extends State<PendingInvitationScreen> {
  int _selectedNavIndex = 0;

  // ── Sample pending-invitation data (replace with real API data later) ────
  // Each entry is dynamic — driven entirely from this list, not hardcoded
  // anywhere in the UI below.
  final List<Map<String, String>> _pendingInvitations = [
    {
      'name': 'WILFRED ROBINSON R',
      'image': 'assets/x.png',
      'details':
          '5\'3" • 39 yr • Christian • Tamil • Never Married\nLibrary Assistant/Lab Assistant\nKanniyakumari • Tamil Nadu',
      'postedAgo': '9 Days Ago',
    },
    {
      'name': 'WILFRED ROBINSON R',
      'image': 'assets/y.png',
      'details':
          '5\'3" • 39 yr • Christian • Tamil • Never Married\nLibrary Assistant/Lab Assistant\nKanniyakumari • Tamil Nadu',
      'postedAgo': '9 Days Ago',
    },
  ];

  // ── Button handlers ───────────────────────────────────────────────────
  void _onBack() {
    Navigator.pop(context);
  }

  void _onFilterTap() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Opening filters...'),
        backgroundColor: Color(0xFF3E0528),
      ),
    );
    // TODO: open filter sheet
  }

  void _onCardMenuTap(int index) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Opening options...'),
        backgroundColor: Color(0xFF3E0528),
      ),
    );
    // TODO: show Report / Block dropdown
  }

  void _onAccept(int index) {
    final name = _pendingInvitations[index]['name'];
    setState(() {
      _pendingInvitations.removeAt(index);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Accepted invitation from $name'),
        backgroundColor: const Color(0xFF3E0528),
      ),
    );
    // TODO: call accept-invitation API
  }

  void _onReject(int index) {
    final name = _pendingInvitations[index]['name'];
    setState(() {
      _pendingInvitations.removeAt(index);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Rejected invitation from $name'),
        backgroundColor: const Color(0xFF3E0528),
      ),
    );
    // TODO: call reject-invitation API
  }

  void _onMessageTap(int index) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Opening chat...'),
        backgroundColor: Color(0xFF3E0528),
      ),
    );
    // TODO: navigate to chat screen
  }

  void _onLikeTap(int index) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Liked!'),
        backgroundColor: Color(0xFF3E0528),
      ),
    );
    // TODO: call like API
  }

  void _onShortlistTap(int index) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Added to shortlist'),
        backgroundColor: Color(0xFF3E0528),
      ),
    );
    // TODO: call shortlist API
  }

  void _onNavTap(int index) {
    setState(() => _selectedNavIndex = index);
    // TODO: navigate to respective screen (Home/Matches/Search/Inbox/Settings)
  }

  void _onNotificationTap() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Opening notifications...'),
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

  void _onMenuTap() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Opening menu...'),
        backgroundColor: Color(0xFF3E0528),
      ),
    );
    // TODO: open drawer / side menu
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
              // ── Top header bar (logo strip — Group 867.png) ───────────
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
                    const SizedBox(width: 12),
                    Expanded(
                      child: Image.asset(
                        'assets/Group 867.png',
                        height: 30,
                        fit: BoxFit.contain,
                        alignment: Alignment.centerLeft,
                        errorBuilder: (_, __, ___) => Row(
                          children: [
                            ShaderMask(
                              blendMode: BlendMode.srcIn,
                              shaderCallback: (bounds) =>
                                  const LinearGradient(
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
                                ),
                              ),
                            ),
                          ],
                        ),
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

              // ── Back + title + filter row ─────────────────────────────
              Padding(
                padding: const EdgeInsets.fromLTRB(12, 4, 16, 12),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: _onBack,
                      child: const Padding(
                        padding: EdgeInsets.all(4),
                        child: Icon(
                          Icons.arrow_back,
                          color: Color(0xFF2B2B2B),
                          size: 22,
                        ),
                      ),
                    ),
                    const SizedBox(width: 6),
                    const Expanded(
                      child: Text(
                        'Pending Invitations',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF2B2B2B),
                        ),
                      ),
                    ),
                    GestureDetector(
                      onTap: _onFilterTap,
                      child: const Icon(
                        Icons.tune,
                        color: Color(0xFF2B2B2B),
                        size: 22,
                      ),
                    ),
                  ],
                ),
              ),

              // ── Scrollable invitation cards ───────────────────────────
              Expanded(
                child: _pendingInvitations.isEmpty
                    ? const Center(
                        child: Text(
                          'No pending invitations',
                          style: TextStyle(
                            fontSize: 14,
                            color: Color(0xFF888888),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                        itemCount: _pendingInvitations.length,
                        itemBuilder: (context, index) {
                          final invite = _pendingInvitations[index];
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 16),
                            child: _InvitationCard(
                              name: invite['name']!,
                              imagePath: invite['image']!,
                              details: invite['details']!,
                              postedAgo: invite['postedAgo']!,
                              onMenuTap: () => _onCardMenuTap(index),
                              onAccept: () => _onAccept(index),
                              onReject: () => _onReject(index),
                              onMessageTap: () => _onMessageTap(index),
                              onLikeTap: () => _onLikeTap(index),
                              onShortlistTap: () => _onShortlistTap(index),
                            ),
                          );
                        },
                      ),
              ),

              // ── Bottom navigation bar ────────────────────────────────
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

// ── Invitation card (photo, name, menu, accept/reject, details, icons) ────
class _InvitationCard extends StatelessWidget {
  final String name;
  final String imagePath;
  final String details;
  final String postedAgo;
  final VoidCallback onMenuTap;
  final VoidCallback onAccept;
  final VoidCallback onReject;
  final VoidCallback onMessageTap;
  final VoidCallback onLikeTap;
  final VoidCallback onShortlistTap;

  const _InvitationCard({
    required this.name,
    required this.imagePath,
    required this.details,
    required this.postedAgo,
    required this.onMenuTap,
    required this.onAccept,
    required this.onReject,
    required this.onMessageTap,
    required this.onLikeTap,
    required this.onShortlistTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.07),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Photo with name overlay, 3-dot menu, accept/reject ───────
          ClipRRect(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(18),
              topRight: Radius.circular(18),
            ),
            child: Stack(
              children: [
                AspectRatio(
                  aspectRatio: 0.85,
                  child: Image.asset(
                    imagePath,
                    fit: BoxFit.cover,
                    width: double.infinity,
                    errorBuilder: (_, __, ___) => Container(
                      color: const Color(0xFFE6D2C5),
                      child: const Icon(
                        Icons.person,
                        size: 70,
                        color: Color(0xFFB89A85),
                      ),
                    ),
                  ),
                ),

                // Name label, top-left
                Positioned(
                  top: 14,
                  left: 16,
                  right: 48,
                  child: Text(
                    name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF2B2B2B),
                      shadows: [
                        Shadow(
                          color: Colors.white,
                          blurRadius: 6,
                        ),
                      ],
                    ),
                  ),
                ),

                // 3-dot menu, top-right
                Positioned(
                  top: 10,
                  right: 8,
                  child: GestureDetector(
                    onTap: onMenuTap,
                    child: const Padding(
                      padding: EdgeInsets.all(8),
                      child: Icon(
                        Icons.more_vert,
                        color: Color(0xFF2B2B2B),
                        size: 20,
                      ),
                    ),
                  ),
                ),

                // Accept / Reject buttons, bottom-center over photo
                Positioned(
                  bottom: 14,
                  left: 0,
                  right: 0,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _CircleActionButton(
                        icon: Icons.check,
                        color: const Color(0xFF34A853),
                        onTap: onAccept,
                      ),
                      const SizedBox(width: 14),
                      _CircleActionButton(
                        icon: Icons.close,
                        color: const Color(0xFFE94B4B),
                        onTap: onReject,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // ── Icon row: like / message ............ shortlist ──────────
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 6),
            child: Row(
              children: [
                GestureDetector(
                  onTap: onLikeTap,
                  child: const Icon(
                    Icons.favorite,
                    color: Color(0xFF9C0864),
                    size: 22,
                  ),
                ),
                const SizedBox(width: 16),
                GestureDetector(
                  onTap: onMessageTap,
                  child: const Icon(
                    Icons.chat_bubble_outline,
                    color: Color(0xFF2B2B2B),
                    size: 21,
                  ),
                ),
                const Spacer(),
                GestureDetector(
                  onTap: onShortlistTap,
                  child: const Icon(
                    Icons.people_alt_outlined,
                    color: Color(0xFF2B2B2B),
                    size: 22,
                  ),
                ),
              ],
            ),
          ),

          // ── Details text block ────────────────────────────────────────
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 2, 16, 4),
            child: Text(
              details,
              style: const TextStyle(
                fontSize: 12.5,
                color: Color(0xFF555555),
                height: 1.45,
              ),
            ),
          ),

          // ── Posted-time row ────────────────────────────────────────────
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
            child: Text(
              postedAgo,
              style: const TextStyle(
                fontSize: 11.5,
                color: Color(0xFF999999),
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Circular accept/reject button used on the photo ────────────────────────
class _CircleActionButton extends StatelessWidget {
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const _CircleActionButton({
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: color,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.15),
              blurRadius: 6,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Icon(icon, color: Colors.white, size: 22),
      ),
    );
  }
}

// ── Bottom navigation bar (Group 874.png) ───────────────────────────────────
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
    return Container(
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
                    color: isSelected
                        ? Colors.white
                        : const Color(0xFF9C0864),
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
    );
  }
}

class _NavItem {
  final IconData icon;
  final String label;

  const _NavItem({required this.icon, required this.label});
}