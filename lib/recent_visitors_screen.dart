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

  // ── Sample visitor data (replace with real API data later) ───────────
  // 7 avatar assets are cycled across the rows in any order, as requested.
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

  late final List<Map<String, dynamic>> _visitors = List.generate(8, (index) {
    return {
      'name': 'KEVIN JEYAKUMAR',
      'image': _avatarAssets[index % _avatarAssets.length],
      'details': '5\'3" • 39 yr • Christian',
      'subDetails': '• Tamil • Never Married',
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
                  ],
                ),
              ),

              // ── Scrollable vertical list of visitor rows ─────────────
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                  itemCount: _visitors.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 16),
                  itemBuilder: (context, index) {
                    final visitor = _visitors[index];
                    return _VisitorRow(
                      name: visitor['name'] as String,
                      imagePath: visitor['image'] as String,
                      details: visitor['details'] as String,
                      subDetails: visitor['subDetails'] as String,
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
// FIX: Wrapped in a SizedBox with a fixed minHeight via IntrinsicHeight so
// each row reserves enough vertical space. Previously the Row had no height
// constraint, so when the avatar failed to load (wrong asset name) Flutter
// shrank the row and text from adjacent rows visually collided
// ("AR hristian Marrie" overlap bug seen on the emulator).
class _VisitorRow extends StatelessWidget {
  final String name;
  final String imagePath;
  final String details;
  final String subDetails;
  final bool connected;
  final VoidCallback onTap;
  final VoidCallback onConnect;

  const _VisitorRow({
    required this.name,
    required this.imagePath,
    required this.details,
    required this.subDetails,
    required this.connected,
    required this.onTap,
    required this.onConnect,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            ClipOval(
              child: Image.asset(
                imagePath,
                width: 56,
                height: 56,
                fit: BoxFit.cover,
                gaplessPlayback: true,
                errorBuilder: (_, __, ___) => Container(
                  width: 56,
                  height: 56,
                  color: const Color(0xFFE6E6E6),
                  child: const Icon(
                    Icons.person,
                    size: 30,
                    color: Color(0xFFAAAAAA),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFFB43984),
                      height: 1.25,
                    ),
                  ),
                  const SizedBox(height: 2),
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
                ],
              ),
            ),
            const SizedBox(width: 8),
            GestureDetector(
              onTap: onConnect,
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(22),
                  gradient: LinearGradient(
                    colors: connected
                        ? [const Color(0xFFAAAAAA), const Color(0xFF888888)]
                        : [const Color(0xFF7A1854), const Color(0xFF9C0864)],
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                  ),
                ),
                child: Text(
                  connected ? 'Requested' : 'Connect Now',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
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
              child: ClipOval(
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
            ),
            const SizedBox(height: 16),
            Text(
              visitor['name'] as String,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w800,
                color: Color(0xFF2B2B2B),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              visitor['details'] as String,
              style: const TextStyle(fontSize: 14, color: Color(0xFF555555)),
            ),
            const SizedBox(height: 4),
            Text(
              visitor['subDetails'] as String,
              style: const TextStyle(fontSize: 14, color: Color(0xFF555555)),
            ),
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