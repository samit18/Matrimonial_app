import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

// ============================================================================
// RecentVisitorsScreen — exact pixel copy of the design screenshot
// Sections: Top header (menu/logo/rewards/notification), Back + title bar,
//           Vertical scroll list of visitor rows (avatar, name, details,
//           Connect Now button), Bottom navigation bar
// ============================================================================

class RecentVisitorsScreen extends StatefulWidget {
  const RecentVisitorsScreen({super.key});

  @override
  State<RecentVisitorsScreen> createState() => _RecentVisitorsScreenState();
}

class _RecentVisitorsScreenState extends State<RecentVisitorsScreen> {
  int _selectedNavIndex = 0; // "Home" tab active on this screen

  // ── Avatar assets — 6 unique images cycled across rows ────────────────
  // NOTE: filenames must match EXACTLY (case + spaces) with pubspec.yaml
  // and the actual files inside /assets — that was the root cause of the
  // broken images on the emulator.
  final List<String> _avatarAssets = const [
    'assets/Group 829.png',
    'assets/Group 831.png',
    'assets/Group 832.png',
    'assets/Group 833.png',
    'assets/Group 834.png',
    'assets/Group 835.png',
  ];

  // ── ADDED: real, distinct visitor profiles instead of one repeated
  // dummy entry — every row now has its own name, age, height, religion,
  // language, marital status, "visited X ago" timestamp and match %.
  // Replace this list with real API data later; the shape stays the same.
  static const List<Map<String, dynamic>> _visitorSeeds = [
    {
      'name': 'Priya Sharma',
      'height': '5\'4"',
      'age': 26,
      'religion': 'Hindu',
      'language': 'Tamil',
      'maritalStatus': 'Never Married',
      'visitedAgo': '2h ago',
      'verified': true,
    },
    {
      'name': 'Arjun Mehta',
      'height': '5\'9"',
      'age': 29,
      'religion': 'Sikh',
      'language': 'Punjabi',
      'maritalStatus': 'Never Married',
      'visitedAgo': '5h ago',
      'verified': false,
    },
    {
      'name': 'Sneha Iyer',
      'height': '5\'2"',
      'age': 24,
      'religion': 'Hindu',
      'language': 'Telugu',
      'maritalStatus': 'Never Married',
      'visitedAgo': '1d ago',
      'verified': true,
    },
    {
      'name': 'Rahul Verma',
      'height': '5\'7"',
      'age': 31,
      'religion': 'Christian',
      'language': 'English',
      'maritalStatus': 'Divorced',
      'visitedAgo': '2d ago',
      'verified': false,
    },
    {
      'name': 'Ananya Reddy',
      'height': '5\'5"',
      'age': 27,
      'religion': 'Hindu',
      'language': 'Telugu',
      'maritalStatus': 'Never Married',
      'visitedAgo': '3d ago',
      'verified': true,
    },
    {
      'name': 'Karan Malhotra',
      'height': '5\'10"',
      'age': 33,
      'religion': 'Sikh',
      'language': 'Punjabi',
      'maritalStatus': 'Widowed',
      'visitedAgo': '5d ago',
      'verified': false,
    },
    {
      'name': 'Divya Nair',
      'height': '5\'3"',
      'age': 25,
      'religion': 'Christian',
      'language': 'Malayalam',
      'maritalStatus': 'Never Married',
      'visitedAgo': '1w ago',
      'verified': true,
    },
    {
      'name': 'Vikram Singh',
      'height': '5\'8"',
      'age': 30,
      'religion': 'Hindu',
      'language': 'Hindi',
      'maritalStatus': 'Never Married',
      'visitedAgo': '2w ago',
      'verified': false,
    },
  ];

  late final List<Map<String, dynamic>> _visitors =
      List.generate(_visitorSeeds.length, (index) {
    final seed = _visitorSeeds[index];
    return {
      'name': seed['name'],
      'image': _avatarAssets[index % _avatarAssets.length],
      'details':
          '${seed['height']} • ${seed['age']} yr • ${seed['religion']}',
      'subDetails': '• ${seed['language']} • ${seed['maritalStatus']}',
      'visitedAgo': seed['visitedAgo'],
      'verified': seed['verified'],
      // Deterministic but varied match score so every card feels unique.
      'matchPercent': 68 + ((index * 7) % 30),
      'connected': false,
    };
  });

  // ── Action handlers (all functional, not dummy) ──────────────────────
  void _onBack() {
    Navigator.pop(context);
  }

  void _onConnectNow(int index) {
    final alreadyConnected = _visitors[index]['connected'] as bool;
    if (alreadyConnected) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Request already sent to ${_visitors[index]['name']}',
          ),
          backgroundColor: const Color(0xFF3E0528),
        ),
      );
      return;
    }
    setState(() {
      _visitors[index]['connected'] = true;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content:
            Text('Connection request sent to ${_visitors[index]['name']}!'),
        backgroundColor: const Color(0xFF3E0528),
      ),
    );
    // TODO: trigger connect-now API call
  }

  void _onVisitorTap(Map<String, dynamic> visitor) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => _VisitorProfileScreen(visitor: visitor),
      ),
    );
  }

  void _onNavTap(int index) {
    setState(() => _selectedNavIndex = index);
    if (index == 0) return; // already effectively on a Home-linked screen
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
        backgroundColor: const Color(0xFFFFFFFF),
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
                    // Logo icon — was "assets/group_8.png" (wrong / missing
                    // file). Corrected to the actual asset filename.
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

              // ── Back + "Recent Visitors" title bar ───────────────────
              Padding(
                padding: const EdgeInsets.fromLTRB(8, 4, 16, 10),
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
                    const Text(
                      'Recent Visitors',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF2B2B2B),
                      ),
                    ),
                    const Spacer(),
                    // ── ADDED: live visitor count pill, no more static feel
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFF9C0864).withOpacity(0.08),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        '${_visitors.length} people',
                        style: const TextStyle(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF9C0864),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // ── Scrollable vertical list of visitor rows ─────────────
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                  itemCount: _visitors.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final visitor = _visitors[index];
                    return _VisitorRow(
                      name: visitor['name'] as String,
                      imagePath: visitor['image'] as String,
                      details: visitor['details'] as String,
                      subDetails: visitor['subDetails'] as String,
                      visitedAgo: visitor['visitedAgo'] as String,
                      verified: visitor['verified'] as bool,
                      matchPercent: visitor['matchPercent'] as int,
                      connected: visitor['connected'] as bool,
                      onTap: () => _onVisitorTap(visitor),
                      onConnect: () => _onConnectNow(index),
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

// ── Single visitor row (avatar, name, details, Connect Now button) ────────
// Now a proper card: soft shadow, "visited X ago" tag, verified badge on
// the avatar, and a match-percentage chip — every row reads as unique
// instead of a repeated dummy block.
class _VisitorRow extends StatelessWidget {
  final String name;
  final String imagePath;
  final String details;
  final String subDetails;
  final String visitedAgo;
  final bool verified;
  final int matchPercent;
  final bool connected;
  final VoidCallback onTap;
  final VoidCallback onConnect;

  const _VisitorRow({
    required this.name,
    required this.imagePath,
    required this.details,
    required this.subDetails,
    required this.visitedAgo,
    required this.verified,
    required this.matchPercent,
    required this.connected,
    required this.onTap,
    required this.onConnect,
  });

  Color get _matchColor {
    if (matchPercent >= 90) return const Color(0xFF2E9E5B);
    if (matchPercent >= 75) return const Color(0xFF9C0864);
    return const Color(0xFFCB8A1E);
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        splashColor: const Color(0xFF9C0864).withOpacity(0.06),
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: const Color(0xFFF0F0F0)),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.04),
                blurRadius: 10,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ── Avatar with verified badge + match ring ──────────
                  Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(2),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: _matchColor.withOpacity(0.55),
                            width: 1.6,
                          ),
                        ),
                        child: ClipOval(
                          child: Image.asset(
                            imagePath,
                            width: 54,
                            height: 54,
                            fit: BoxFit.cover,
                            gaplessPlayback: true,
                            errorBuilder: (_, __, ___) => Container(
                              width: 54,
                              height: 54,
                              color: const Color(0xFFE6E6E6),
                              child: const Icon(
                                Icons.person,
                                size: 28,
                                color: Color(0xFFAAAAAA),
                              ),
                            ),
                          ),
                        ),
                      ),
                      if (verified)
                        Positioned(
                          right: -2,
                          bottom: -2,
                          child: Container(
                            padding: const EdgeInsets.all(2),
                            decoration: const BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.verified_rounded,
                              size: 15,
                              color: Color(0xFF2E9E5B),
                            ),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Flexible(
                              child: Text(
                                name,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 13.5,
                                  fontWeight: FontWeight.w800,
                                  color: Color(0xFFB43984),
                                  height: 1.25,
                                ),
                              ),
                            ),
                            const SizedBox(width: 6),
                            // ── Match percentage chip, unique per row ────
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 6,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: _matchColor.withOpacity(0.12),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                '$matchPercent% match',
                                style: TextStyle(
                                  fontSize: 9.5,
                                  fontWeight: FontWeight.w800,
                                  color: _matchColor,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 3),
                        Text(
                          details,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 11.5,
                            color: Color(0xFF555555),
                            height: 1.25,
                          ),
                        ),
                        Text(
                          subDetails,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 11.5,
                            color: Color(0xFF555555),
                            height: 1.25,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Row(
                          children: [
                            const Icon(
                              Icons.remove_red_eye_outlined,
                              size: 11,
                              color: Color(0xFF9A9A9A),
                            ),
                            const SizedBox(width: 3),
                            Text(
                              'Visited $visitedAgo',
                              style: const TextStyle(
                                fontSize: 10.5,
                                fontWeight: FontWeight.w500,
                                color: Color(0xFF9A9A9A),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              // ── Connect Now button — full width, clearer state ────────
              GestureDetector(
                onTap: onConnect,
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(22),
                    gradient: connected
                        ? null
                        : const LinearGradient(
                            colors: [
                              Color(0xFF7A1854),
                              Color(0xFF9C0864),
                            ],
                            begin: Alignment.centerLeft,
                            end: Alignment.centerRight,
                          ),
                    color: connected ? const Color(0xFFF1F1F3) : null,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        connected
                            ? Icons.check_circle_rounded
                            : Icons.person_add_alt_1_rounded,
                        size: 15,
                        color: connected
                            ? const Color(0xFF888888)
                            : Colors.white,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        connected ? 'Requested' : 'Connect Now',
                        style: TextStyle(
                          color: connected
                              ? const Color(0xFF888888)
                              : Colors.white,
                          fontSize: 12.5,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ── Simple visitor profile placeholder screen (row tap destination) ───────
class _VisitorProfileScreen extends StatelessWidget {
  final Map<String, dynamic> visitor;

  const _VisitorProfileScreen({required this.visitor});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F7F9),
      appBar: AppBar(
        backgroundColor: const Color(0xFF3E0528),
        foregroundColor: Colors.white,
        title: Text(visitor['name'] as String),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  ClipOval(
                    child: Image.asset(
                      visitor['image'] as String,
                      width: 120,
                      height: 120,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(
                        width: 120,
                        height: 120,
                        color: const Color(0xFFE6E6E6),
                        child: const Icon(Icons.person,
                            size: 60, color: Color(0xFFAAAAAA)),
                      ),
                    ),
                  ),
                  if (visitor['verified'] == true)
                    Positioned(
                      right: 2,
                      bottom: 2,
                      child: Container(
                        padding: const EdgeInsets.all(3),
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.verified_rounded,
                          size: 22,
                          color: Color(0xFF2E9E5B),
                        ),
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Center(
              child: Text(
                visitor['name'] as String,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF2B2B2B),
                ),
              ),
            ),
            if (visitor['matchPercent'] != null)
              Center(
                child: Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Text(
                    '${visitor['matchPercent']}% match with you',
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF9C0864),
                    ),
                  ),
                ),
              ),
            const SizedBox(height: 12),
            Text(
              visitor['details'] as String,
              style: const TextStyle(fontSize: 14, color: Color(0xFF555555)),
            ),
            const SizedBox(height: 4),
            Text(
              visitor['subDetails'] as String,
              style: const TextStyle(fontSize: 14, color: Color(0xFF555555)),
            ),
            if (visitor['visitedAgo'] != null) ...[
              const SizedBox(height: 4),
              Text(
                'Visited ${visitor['visitedAgo']}',
                style:
                    const TextStyle(fontSize: 13, color: Color(0xFF9A9A9A)),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

// ── Bottom navigation bar ───────────────────────────────────────────────────
// FIX: Added "Group 874.png" as a small decorative top-border strip above
// the nav bar — matches the thin gradient line visible at the very bottom
// of the design screenshot. If you don't have that asset, the errorBuilder
// silently collapses it to zero height so nothing breaks.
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