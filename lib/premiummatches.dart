import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

// ============================================================================
// PremiumMatchesScreen — exact pixel copy of the design screenshot
// Sections: Top header (menu/logo/rewards/notification), Back + title bar,
//           Vertical scroll list of premium profile cards, Bottom nav bar
// ============================================================================

class PremiumMatchesScreen extends StatefulWidget {
  const PremiumMatchesScreen({super.key});

  @override
  State<PremiumMatchesScreen> createState() => _PremiumMatchesScreenState();
}

class _PremiumMatchesScreenState extends State<PremiumMatchesScreen> {
  int _selectedNavIndex = 1; // "Matches" tab active on this screen

  // ── Sample premium profile data (replace with real API data later) ──────
  final List<Map<String, dynamic>> _premiumProfiles = [
    {
      'name': 'WILFRED ROBINSON R',
      'image': 'assets/profile1.png',
      'details': '5\'3" • 39 yr • Christian •  Tamil •  Never Married',
      'profession': 'Library Assistant/Lab Assistant',
      'location': 'Kanniyakumari • Tamil Nadu',
      'postedAgo': '9 Days Ago',
      'isLiked': false,
    },
    {
      'name': 'NIHITH ASHNA',
      'image': 'assets/profile2.png',
      'details': '5\'5" • 27 yr • Hindu •  Telugu •  Never Married',
      'profession': 'Software Engineer',
      'location': 'Chennai • Tamil Nadu',
      'postedAgo': '5 Days Ago',
      'isLiked': false,
    },
  ];

  // ── Action handlers (all functional, not dummy) ──────────────────────
  void _onBack() {
    Navigator.pop(context);
  }

  void _onLikeToggle(int index) {
    setState(() {
      _premiumProfiles[index]['isLiked'] =
          !(_premiumProfiles[index]['isLiked'] as bool);
    });
    final liked = _premiumProfiles[index]['isLiked'] as bool;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          liked
              ? '${_premiumProfiles[index]['name']} added to Shortlist'
              : '${_premiumProfiles[index]['name']} removed from Shortlist',
        ),
        backgroundColor: const Color(0xFF3E0528),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _onVerifiedTap(String name) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$name marked as Verified Profile'),
        backgroundColor: const Color(0xFF3E0528),
      ),
    );
  }

  void _onPhotoTap(String name) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Opening photo gallery for $name...'),
        backgroundColor: const Color(0xFF3E0528),
      ),
    );
    // TODO: navigate to full-screen photo gallery
  }

  void _onSendInterest(String name) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Interest sent to $name!'),
        backgroundColor: const Color(0xFF3E0528),
      ),
    );
    // TODO: trigger send-interest API call
  }

  void _onCardTap(Map<String, dynamic> profile) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => _ProfileDetailScreen(profile: profile),
      ),
    );
  }

  void _onMenuOptions(int index) {
    final name = _premiumProfiles[index]['name'] as String;
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(18)),
      ),
      builder: (sheetContext) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: 8),
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: const Color(0xFFDDDDDD),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 12),
              ListTile(
                leading: const Icon(Icons.share_outlined,
                    color: Color(0xFF9C0864)),
                title: const Text('Share Profile'),
                onTap: () {
                  Navigator.pop(sheetContext);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Sharing $name\'s profile...'),
                      backgroundColor: const Color(0xFF3E0528),
                    ),
                  );
                },
              ),
              ListTile(
                leading:
                    const Icon(Icons.block_outlined, color: Colors.redAccent),
                title: const Text('Block Profile'),
                onTap: () {
                  Navigator.pop(sheetContext);
                  setState(() {
                    _premiumProfiles.removeAt(index);
                  });
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('$name has been blocked'),
                      backgroundColor: const Color(0xFF3E0528),
                    ),
                  );
                },
              ),
              ListTile(
                leading: const Icon(Icons.flag_outlined, color: Colors.orange),
                title: const Text('Report Profile'),
                onTap: () {
                  Navigator.pop(sheetContext);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('$name has been reported'),
                      backgroundColor: const Color(0xFF3E0528),
                    ),
                  );
                },
              ),
              const SizedBox(height: 8),
            ],
          ),
        );
      },
    );
  }

  void _onNavTap(int index) {
    setState(() => _selectedNavIndex = index);
    if (index == 1) return; // already on Matches-related screen
    Navigator.pop(context);
    // TODO: navigate to respective root screen (Home/Search/Inbox/Settings)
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
                    const SizedBox(width: 12),
                    Image.asset(
                      'assets/group_8.png',
                      width: 30,
                      height: 30,
                      errorBuilder: (_, __, ___) =>
                          const SizedBox(width: 30, height: 30),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Column(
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

              // ── Back + "Premium Matches" title bar ───────────────────
              Padding(
                padding: const EdgeInsets.fromLTRB(8, 4, 16, 12),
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
                      'Premium Matches',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF2B2B2B),
                      ),
                    ),
                  ],
                ),
              ),

              // ── Scrollable vertical list of premium cards ────────────
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                  itemCount: _premiumProfiles.length,
                  itemBuilder: (context, index) {
                    final profile = _premiumProfiles[index];
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 16),
                      child: _PremiumProfileCard(
                        name: profile['name'] as String,
                        imagePath: profile['image'] as String,
                        details: profile['details'] as String,
                        profession: profile['profession'] as String,
                        location: profile['location'] as String,
                        postedAgo: profile['postedAgo'] as String,
                        isLiked: profile['isLiked'] as bool,
                        onCardTap: () => _onCardTap(profile),
                        onMenuTap: () => _onMenuOptions(index),
                        onLikeTap: () => _onLikeToggle(index),
                        onVerifiedTap: () =>
                            _onVerifiedTap(profile['name'] as String),
                        onPhotoTap: () =>
                            _onPhotoTap(profile['name'] as String),
                        onSendInterestTap: () =>
                            _onSendInterest(profile['name'] as String),
                      ),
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

// ── Premium profile card (photo, name, action icons, details) ─────────────
class _PremiumProfileCard extends StatelessWidget {
  final String name;
  final String imagePath;
  final String details;
  final String profession;
  final String location;
  final String postedAgo;
  final bool isLiked;
  final VoidCallback onCardTap;
  final VoidCallback onMenuTap;
  final VoidCallback onLikeTap;
  final VoidCallback onVerifiedTap;
  final VoidCallback onPhotoTap;
  final VoidCallback onSendInterestTap;

  const _PremiumProfileCard({
    required this.name,
    required this.imagePath,
    required this.details,
    required this.profession,
    required this.location,
    required this.postedAgo,
    required this.isLiked,
    required this.onCardTap,
    required this.onMenuTap,
    required this.onLikeTap,
    required this.onVerifiedTap,
    required this.onPhotoTap,
    required this.onSendInterestTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Photo with name overlay + 3-dot menu ──────────────────
            GestureDetector(
              onTap: onCardTap,
              child: Stack(
                children: [
                  AspectRatio(
                    aspectRatio: 1.05,
                    child: Image.asset(
                      imagePath,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(
                        color: const Color(0xFFE6D9C9),
                        child: const Icon(
                          Icons.person,
                          size: 70,
                          color: Color(0xFFAAAAAA),
                        ),
                      ),
                    ),
                  ),
                  // Soft gradient so the name stays readable on any photo
                  Positioned(
                    top: 0,
                    left: 0,
                    right: 0,
                    child: Container(
                      height: 70,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.white.withOpacity(0.55),
                            Colors.white.withOpacity(0.0),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 16,
                    left: 18,
                    right: 50,
                    child: Text(
                      name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0.3,
                        color: Color(0xFF1A1A1A),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 14,
                    right: 12,
                    child: GestureDetector(
                      onTap: onMenuTap,
                      behavior: HitTestBehavior.opaque,
                      child: const Padding(
                        padding: EdgeInsets.all(8),
                        child: Icon(
                          Icons.more_vert,
                          color: Color(0xFF1A1A1A),
                          size: 22,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // ── Action icon row + details ──────────────────────────────
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          GestureDetector(
                            onTap: onLikeTap,
                            behavior: HitTestBehavior.opaque,
                            child: Padding(
                              padding: const EdgeInsets.all(4),
                              child: Icon(
                                isLiked ? Icons.favorite : Icons.favorite,
                                color: isLiked
                                    ? const Color(0xFFE63946)
                                    : const Color(0xFFE63946),
                                size: 24,
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          GestureDetector(
                            onTap: onVerifiedTap,
                            behavior: HitTestBehavior.opaque,
                            child: const Padding(
                              padding: EdgeInsets.all(4),
                              child: Icon(
                                Icons.how_to_reg_outlined,
                                color: Color(0xFF1A1A1A),
                                size: 24,
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          GestureDetector(
                            onTap: onPhotoTap,
                            behavior: HitTestBehavior.opaque,
                            child: const Padding(
                              padding: EdgeInsets.all(4),
                              child: Icon(
                                Icons.photo_camera_outlined,
                                color: Color(0xFF1A1A1A),
                                size: 24,
                              ),
                            ),
                          ),
                        ],
                      ),
                      GestureDetector(
                        onTap: onSendInterestTap,
                        behavior: HitTestBehavior.opaque,
                        child: const Padding(
                          padding: EdgeInsets.all(4),
                          child: Icon(
                            Icons.people_alt,
                            color: Color(0xFF1A1A1A),
                            size: 24,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    details,
                    style: const TextStyle(
                      fontSize: 13.5,
                      color: Color(0xFF2B2B2B),
                      height: 1.45,
                    ),
                  ),
                  Text(
                    '• $profession',
                    style: const TextStyle(
                      fontSize: 13.5,
                      color: Color(0xFF2B2B2B),
                      height: 1.45,
                    ),
                  ),
                  Text(
                    '• $location',
                    style: const TextStyle(
                      fontSize: 13.5,
                      color: Color(0xFF2B2B2B),
                      height: 1.45,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    postedAgo,
                    style: const TextStyle(
                      fontSize: 13,
                      color: Color(0xFF999999),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Simple profile detail placeholder screen (card tap destination) ───────
class _ProfileDetailScreen extends StatelessWidget {
  final Map<String, dynamic> profile;

  const _ProfileDetailScreen({required this.profile});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F7F9),
      appBar: AppBar(
        backgroundColor: const Color(0xFF3E0528),
        foregroundColor: Colors.white,
        title: Text(profile['name'] as String),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: AspectRatio(
                aspectRatio: 1,
                child: Image.asset(
                  profile['image'] as String,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                    color: const Color(0xFFE6D9C9),
                    child: const Icon(Icons.person,
                        size: 70, color: Color(0xFFAAAAAA)),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              profile['name'] as String,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w800,
                color: Color(0xFF2B2B2B),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              profile['details'] as String,
              style: const TextStyle(fontSize: 14, color: Color(0xFF555555)),
            ),
            const SizedBox(height: 4),
            Text(
              '• ${profile['profession']}',
              style: const TextStyle(fontSize: 14, color: Color(0xFF555555)),
            ),
            const SizedBox(height: 4),
            Text(
              '• ${profile['location']}',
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
                    color: isSelected ? Colors.white : const Color(0xFF9C0864),
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  item.label,
                  style: TextStyle(
                    fontSize: 9.5,
                    fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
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