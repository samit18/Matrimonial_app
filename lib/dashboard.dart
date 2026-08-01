import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:matrimony_app/matches.dart';
import 'package:matrimony_app/premiummatches.dart';
import 'matches_screen.dart';
import 'premium_matches_screen.dart';
import 'recent_visitors_screen.dart';
import 'accepted_invitation.dart';
import 'pending_invitation.dart';
import 'photo_viewer.dart';
import 'my_profile.dart'; // NEW: for My Profile navigation
import 'renew.dart'; // NEW: for Renew Plan navigation
import 'account_setting.dart'; // NEW: for Account Settings navigation

// ============================================================================
// DashboardScreen — exact pixel copy of the design screenshot
// Sections: Header, Profile card, Renew Plan, Edit/Verify buttons,
//           Account Settings button, My Profile button, Recent Visitors
//           button, Accepted Invitations button, Pending Invitations
//           button, Photo Viewer button, My Matches (horizontal scroll),
//           Premium Matches (horizontal scroll), Bottom navigation bar
// ============================================================================

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _selectedNavIndex = 0;

  // NEW: Dynamic profile fields — replace the hardcoded Text values.
  // Update these (e.g. from an API response / user model) instead of
  // editing the widget tree directly.
  String _profileName = 'GLAD REBECCA S M';
  String _memberId = '12334';
  String _planName = 'Free Plan';

  // ── Sample match data (replace with real API data later) ────────────────
  final List<Map<String, String>> _myMatches = [
    {
      'name': 'KEVIN',
      'image': 'assets/frame_133.png',
      'details': '5\'3" • 39 yr • Christian • Tamil',
      'status': 'Never Married • Kanniyakumari •\nTamil Nadu',
    },
    {
      'name': 'KEVIN',
      'image': 'assets/frame_134.png',
      'details': '5\'3" • 39 yr • Christian • Ta...',
      'status': 'Never Married • Kanniyak...\nTamil Nadu',
    },
  ];

  final List<Map<String, String>> _premiumMatches = [
    {
      'name': 'KEVIN',
      'image': 'assets/frame_133.png',
      'details': '5\'3" • 39 yr • Christian • Tamil',
      'status': 'Never Married • Kanniyakumari •\nTamil Nadu',
    },
    {
      'name': 'KEVIN',
      'image': 'assets/frame_134.png',
      'details': '5\'3" • 39 yr • Christian • Ta...',
      'status': 'Never Married • Kanniyak...\nTamil Nadu',
    },
  ];

  // ── Button handlers ───────────────────────────────────────────────────
  // UPDATED: now navigates to the Renew Plan screen instead of just
  // showing a SnackBar.
  void _onRenewPlan() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const RenewScreen()),
    );
  }

  void _onEditProfile() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Opening Edit Profile...'),
        backgroundColor: Color(0xFF3E0528),
      ),
    );
    // TODO: navigate to edit-profile screen
  }

  void _onVerifyProfile() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Opening Verify Profile...'),
        backgroundColor: Color(0xFF3E0528),
      ),
    );
    // TODO: navigate to verify-profile screen
  }

  // NEW: Navigates to the Account Settings screen.
  void _onAccountSetting() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const AccountSettingScreen()),
    );
  }

  // NEW: Navigates to the My Profile screen.
  void _onMyProfile() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const MyProfileScreen()),
    );
  }

  void _onConnectNow(String name) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Connection request sent to $name!'),
        backgroundColor: const Color(0xFF3E0528),
      ),
    );
    // TODO: trigger connect-now API call
  }

  void _onViewAllMatches() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const MatchesScreen()),
    );
  }

  void _onViewAllPremiumMatches() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const PremiumMatchesScreen()),
    );
  }

  void _onRecentVisitors() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const RecentVisitorsScreen()),
    );
  }

  // NEW: Navigates to the Accepted Invitations screen.
  void _onAcceptedInvitations() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const AcceptedInvitationScreen()),
    );
  }

  // NEW: Navigates to the Pending Invitations screen.
  void _onPendingInvitations() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const PendingInvitationScreen()),
    );
  }

  // FIXED: Navigates to the Photo Viewer screen (was wrongly pointing to
  // PhotoAlbumScreen before — now correctly opens PhotoViewerScreen).
  void _onPhotoViewer() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const PhotoViewerScreen()),
    );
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

  void _onEditAvatarTap() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Change profile photo...'),
        backgroundColor: Color(0xFF3E0528),
      ),
    );
    // TODO: open image picker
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
              // ── Scrollable content ──────────────────────────────────
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      // ── Top header bar ───────────────────────────────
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
                                crossAxisAlignment:
                                    CrossAxisAlignment.start,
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

                      // ── Profile section ──────────────────────────────
                      Padding(
                        padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Stack(
                              clipBehavior: Clip.none,
                              children: [
                                Container(
                                  width: 64,
                                  height: 64,
                                  decoration: const BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: Color(0xFFF6D9E8),
                                  ),
                                  child: const Icon(
                                    Icons.person,
                                    color: Color(0xFFE89BC4),
                                    size: 38,
                                  ),
                                ),
                                Positioned(
                                  bottom: -2,
                                  right: -2,
                                  child: GestureDetector(
                                    onTap: _onEditAvatarTap,
                                    child: Container(
                                      width: 24,
                                      height: 24,
                                      decoration: const BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: Color(0xFF3E0528),
                                      ),
                                      child: const Icon(
                                        Icons.add,
                                        color: Colors.white,
                                        size: 16,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                children: [
                                  // UPDATED: now driven by _profileName
                                  Text(
                                    _profileName,
                                    style: const TextStyle(
                                      fontSize: 14.5,
                                      fontWeight: FontWeight.w800,
                                      color: Color(0xFF2B2B2B),
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  // UPDATED: now driven by _memberId
                                  Text(
                                    'Member ID : $_memberId',
                                    style: const TextStyle(
                                      fontSize: 12.5,
                                      color: Color(0xFF777777),
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  // UPDATED: now driven by _planName
                                  Text(
                                    'Plan : $_planName',
                                    style: const TextStyle(
                                      fontSize: 12.5,
                                      color: Color(0xFF777777),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),

                      // ── Renew Plan button ─────────────────────────────
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: SizedBox(
                          width: double.infinity,
                          height: 48,
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              gradient: const LinearGradient(
                                colors: [
                                  Color(0xFF3E0528),
                                  Color(0xFF9C0864),
                                ],
                                begin: Alignment.centerLeft,
                                end: Alignment.centerRight,
                              ),
                            ),
                            child: ElevatedButton(
                              onPressed: _onRenewPlan,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.transparent,
                                shadowColor: Colors.transparent,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: const [
                                  Icon(
                                    Icons.card_giftcard,
                                    color: Colors.white,
                                    size: 18,
                                  ),
                                  SizedBox(width: 8),
                                  Text(
                                    'Renew Plan',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 15,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),

                      // ── Edit Profile / Verify Profile buttons ────────
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Row(
                          children: [
                            Expanded(
                              child: SizedBox(
                                height: 44,
                                child: ElevatedButton(
                                  onPressed: _onEditProfile,
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor:
                                        const Color(0xFFF4D7E8),
                                    foregroundColor:
                                        const Color(0xFF7A1854),
                                    elevation: 0,
                                    shape: RoundedRectangleBorder(
                                      borderRadius:
                                          BorderRadius.circular(10),
                                    ),
                                  ),
                                  child: const Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.center,
                                    children: [
                                      Icon(Icons.edit_outlined, size: 16),
                                      SizedBox(width: 6),
                                      Text(
                                        'Edit Profile',
                                        style: TextStyle(
                                          fontSize: 13,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: SizedBox(
                                height: 44,
                                child: ElevatedButton(
                                  onPressed: _onVerifyProfile,
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor:
                                        const Color(0xFF9C0864),
                                    foregroundColor: Colors.white,
                                    elevation: 0,
                                    shape: RoundedRectangleBorder(
                                      borderRadius:
                                          BorderRadius.circular(10),
                                    ),
                                  ),
                                  child: const Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.center,
                                    children: [
                                      Icon(
                                        Icons.verified_outlined,
                                        size: 16,
                                      ),
                                      SizedBox(width: 6),
                                      Text(
                                        'Verify Profile',
                                        style: TextStyle(
                                          fontSize: 13,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 8),

                      // ── Account Settings button (NEW — small, catchy) ─
                      // Compact pill-style button with a subtle gradient
                      // border look, sits right below Edit/Verify Profile.
                      // Tapping opens account_setting.dart directly.
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: GestureDetector(
                          onTap: _onAccountSetting,
                          child: Container(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 10,
                            ),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(30),
                              color: const Color(0xFFFDF1F8),
                              border: Border.all(
                                color: const Color(0xFF9C0864),
                                width: 1,
                              ),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: const [
                                Icon(
                                  Icons.settings_suggest_outlined,
                                  size: 16,
                                  color: Color(0xFF9C0864),
                                ),
                                SizedBox(width: 6),
                                Text(
                                  'Account Settings',
                                  style: TextStyle(
                                    fontSize: 12.5,
                                    fontWeight: FontWeight.w700,
                                    color: Color(0xFF9C0864),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),

                      // ── My Profile button (NEW — catchy gradient CTA) ─
                      // Distinct from the plain white cards below so it
                      // pops visually and invites a tap to view the
                      // full profile.
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: GestureDetector(
                          onTap: _onMyProfile,
                          child: Container(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 14,
                            ),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(14),
                              gradient: const LinearGradient(
                                colors: [
                                  Color(0xFF4A1830),
                                  Color(0xFF9C0864),
                                ],
                                begin: Alignment.centerLeft,
                                end: Alignment.centerRight,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: const Color(0xFF9C0864)
                                      .withOpacity(0.35),
                                  blurRadius: 10,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: Row(
                              children: [
                                Container(
                                  width: 36,
                                  height: 36,
                                  decoration: const BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: Colors.white24,
                                  ),
                                  child: const Icon(
                                    Icons.account_circle_outlined,
                                    color: Colors.white,
                                    size: 20,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                const Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'My Profile',
                                        style: TextStyle(
                                          fontSize: 14.5,
                                          fontWeight: FontWeight.w800,
                                          color: Colors.white,
                                        ),
                                      ),
                                      SizedBox(height: 2),
                                      Text(
                                        'View & manage your full profile',
                                        style: TextStyle(
                                          fontSize: 11,
                                          color: Colors.white70,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const Icon(
                                  Icons.arrow_forward_ios,
                                  size: 14,
                                  color: Colors.white,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),

                      // ── Recent Visitors button ───────────────────────
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: GestureDetector(
                          onTap: _onRecentVisitors,
                          child: Container(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 12,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(10),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.05),
                                  blurRadius: 6,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            child: Row(
                              children: [
                                Container(
                                  width: 32,
                                  height: 32,
                                  decoration: const BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: Color(0xFFF4D7E8),
                                  ),
                                  child: const Icon(
                                    Icons.visibility_outlined,
                                    color: Color(0xFF9C0864),
                                    size: 18,
                                  ),
                                ),
                                const SizedBox(width: 10),
                                const Expanded(
                                  child: Text(
                                    'Recent Visitors',
                                    style: TextStyle(
                                      fontSize: 13.5,
                                      fontWeight: FontWeight.w700,
                                      color: Color(0xFF2B2B2B),
                                    ),
                                  ),
                                ),
                                const Icon(
                                  Icons.chevron_right,
                                  size: 18,
                                  color: Color(0xFF888888),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),

                      // ── Accepted Invitations button ──────────────────
                      // Same visual style as the "Recent Visitors" card
                      // above, so it fits the existing design language.
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: GestureDetector(
                          onTap: _onAcceptedInvitations,
                          child: Container(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 12,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(10),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.05),
                                  blurRadius: 6,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            child: Row(
                              children: [
                                Container(
                                  width: 32,
                                  height: 32,
                                  decoration: const BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: Color(0xFFF4D7E8),
                                  ),
                                  child: const Icon(
                                    Icons.favorite_border,
                                    color: Color(0xFF9C0864),
                                    size: 18,
                                  ),
                                ),
                                const SizedBox(width: 10),
                                const Expanded(
                                  child: Text(
                                    'Accepted Invitations',
                                    style: TextStyle(
                                      fontSize: 13.5,
                                      fontWeight: FontWeight.w700,
                                      color: Color(0xFF2B2B2B),
                                    ),
                                  ),
                                ),
                                const Icon(
                                  Icons.chevron_right,
                                  size: 18,
                                  color: Color(0xFF888888),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),

                      // ── Pending Invitations button ───────────────────
                      // Same visual style as the "Accepted Invitations"
                      // card above, so it fits the existing design language.
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: GestureDetector(
                          onTap: _onPendingInvitations,
                          child: Container(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 12,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(10),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.05),
                                  blurRadius: 6,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            child: Row(
                              children: [
                                Container(
                                  width: 32,
                                  height: 32,
                                  decoration: const BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: Color(0xFFF4D7E8),
                                  ),
                                  child: const Icon(
                                    Icons.hourglass_empty,
                                    color: Color(0xFF9C0864),
                                    size: 18,
                                  ),
                                ),
                                const SizedBox(width: 10),
                                const Expanded(
                                  child: Text(
                                    'Pending Invitations',
                                    style: TextStyle(
                                      fontSize: 13.5,
                                      fontWeight: FontWeight.w700,
                                      color: Color(0xFF2B2B2B),
                                    ),
                                  ),
                                ),
                                const Icon(
                                  Icons.chevron_right,
                                  size: 18,
                                  color: Color(0xFF888888),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),

                      // ── Photo Viewer button ──────────────────────────
                      // Same visual style as the "Pending Invitations"
                      // card above, so it fits the existing design language.
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: GestureDetector(
                          onTap: _onPhotoViewer,
                          child: Container(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 12,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(10),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.05),
                                  blurRadius: 6,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            child: Row(
                              children: [
                                Container(
                                  width: 32,
                                  height: 32,
                                  decoration: const BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: Color(0xFFF4D7E8),
                                  ),
                                  child: const Icon(
                                    Icons.photo_library_outlined,
                                    color: Color(0xFF9C0864),
                                    size: 18,
                                  ),
                                ),
                                const SizedBox(width: 10),
                                const Expanded(
                                  child: Text(
                                    'Photo Viewer',
                                    style: TextStyle(
                                      fontSize: 13.5,
                                      fontWeight: FontWeight.w700,
                                      color: Color(0xFF2B2B2B),
                                    ),
                                  ),
                                ),
                                const Icon(
                                  Icons.chevron_right,
                                  size: 18,
                                  color: Color(0xFF888888),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),

                      // ── My Matches section ────────────────────────────
                      _SectionHeader(
                        title: 'My Matches',
                        onViewAll: _onViewAllMatches,
                      ),
                      const SizedBox(height: 12),
                      // FIX: increased from 260 -> 280 so the card's image +
                      // name + details + status (2 lines) + Connect button
                      // all fit without triggering a bottom overflow, even
                      // with slightly larger system font scaling.
                      SizedBox(
                        height: 280,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          itemCount: _myMatches.length,
                          itemBuilder: (context, index) {
                            final match = _myMatches[index];
                            return Padding(
                              padding: const EdgeInsets.only(right: 12),
                              child: _MatchCard(
                                name: match['name']!,
                                imagePath: match['image']!,
                                details: match['details']!,
                                status: match['status']!,
                                onConnect: () =>
                                    _onConnectNow(match['name']!),
                              ),
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 20),

                      // ── Premium Matches section ──────────────────────
                      _SectionHeader(
                        title: 'Premium Matches',
                        onViewAll: _onViewAllPremiumMatches,
                      ),
                      const SizedBox(height: 12),
                      // FIX: same height adjustment as above (260 -> 280)
                      // to remove the overflow warning for premium cards.
                      SizedBox(
                        height: 280,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          itemCount: _premiumMatches.length,
                          itemBuilder: (context, index) {
                            final match = _premiumMatches[index];
                            return Padding(
                              padding: const EdgeInsets.only(right: 12),
                              child: _MatchCard(
                                name: match['name']!,
                                imagePath: match['image']!,
                                details: match['details']!,
                                status: match['status']!,
                                onConnect: () =>
                                    _onConnectNow(match['name']!),
                                isPremium: true,
                              ),
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 12),
                    ],
                  ),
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

// ── Section header with "View All" ────────────────────────────────────────
class _SectionHeader extends StatelessWidget {
  final String title;
  final VoidCallback onViewAll;

  const _SectionHeader({required this.title, required this.onViewAll});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w800,
              color: Color(0xFF2B2B2B),
            ),
          ),
          GestureDetector(
            onTap: onViewAll,
            child: Row(
              children: const [
                Text(
                  'View All',
                  style: TextStyle(
                    fontSize: 12.5,
                    color: Color(0xFF888888),
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Icon(
                  Icons.chevron_right,
                  size: 16,
                  color: Color(0xFF888888),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ── Match card (photo, name, details, connect button) ─────────────────────
class _MatchCard extends StatelessWidget {
  final String name;
  final String imagePath;
  final String details;
  final String status;
  final VoidCallback onConnect;
  final bool isPremium;

  const _MatchCard({
    required this.name,
    required this.imagePath,
    required this.details,
    required this.status,
    required this.onConnect,
    this.isPremium = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 168,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(14),
              topRight: Radius.circular(14),
            ),
            child: AspectRatio(
              aspectRatio: 1.25,
              child: Image.asset(
                imagePath,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  color: const Color(0xFFE6E6E6),
                  child: const Icon(
                    Icons.person,
                    size: 40,
                    color: Color(0xFFAAAAAA),
                  ),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(10, 8, 10, 10),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFFB43984),
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  details,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 10.5,
                    color: Color(0xFF555555),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  status,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 10.5,
                    color: Color(0xFF555555),
                    height: 1.25,
                  ),
                ),
                const SizedBox(height: 8),
                SizedBox(
                  width: double.infinity,
                  height: 32,
                  child: OutlinedButton(
                    onPressed: onConnect,
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: Color(0xFFCCCCCC)),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      padding: EdgeInsets.zero,
                    ),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.person_add_alt_outlined,
                          size: 13,
                          color: Color(0xFF555555),
                        ),
                        SizedBox(width: 5),
                        Text(
                          'Connect Now',
                          style: TextStyle(
                            fontSize: 11,
                            color: Color(0xFF555555),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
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