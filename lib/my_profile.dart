import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'edit_profile.dart'; // NEW: for Edit Basic Info navigation
import 'edit_personal.dart'; // NEW: for Edit Personal Life navigation
import 'lifestyle.dart'; // NEW: for Lifestyle navigation

// ============================================================================
// MyProfileScreen — exact pixel copy of the design screenshot
// Sections: Header (close + title), Profile row (avatar + name + member id),
//           Renew Plan button, About Myself / Partner Preferences tab
//           switcher, About card (with expandable read more), Basic Details
//           grid (icon + label + value pairs), Edit Basic Info button,
//           Edit Personal Life button
// ============================================================================

class MyProfileScreen extends StatefulWidget {
  const MyProfileScreen({super.key});

  @override
  State<MyProfileScreen> createState() => _MyProfileScreenState();
}

class _MyProfileScreenState extends State<MyProfileScreen> {
  // 0 = About Myself, 1 = Partner Preferences
  int _selectedTab = 0;
  bool _isAboutExpanded = false;

  // ── Profile header data (replace with real user data later) ────────────
  final String _name = 'GLAD REBECCA S M';
  final String _memberId = '12334';

  // ── About Myself text (replace with real API data later) ───────────────
  final String _aboutShort =
      'My daughter\'s name is Glad Rebecca S M and she has completed her BE (ECE), we are roman catholics born and brought up in ooty, belonging to moderate class. We are tamilians and speak tamil/english at home. My daughter is well mannered,';
  final String _aboutFull =
      'My daughter\'s name is Glad Rebecca S M and she has completed her BE (ECE), we are roman catholics born and brought up in ooty, belonging to moderate class. We are tamilians and speak tamil/english at home. My daughter is well mannered, homely and family oriented. She currently works in a reputed private firm and is looking for a well settled, understanding life partner who values family and traditions equally.';

  // ── Basic details data — dynamic, driven by a list (replace with real
  //    API data later) ─────────────────────────────────────────────────
  final List<Map<String, dynamic>> _basicDetails = [
    {'icon': Icons.person_outline, 'label': 'Age', 'value': '29 Yr.'},
    {'icon': Icons.public, 'label': 'Grew up in', 'value': 'India'},
    {
      'icon': Icons.calendar_today_outlined,
      'label': 'Date of Birth',
      'value': '1994-11-08',
    },
    {'icon': Icons.bloodtype_outlined, 'label': 'Blood Group', 'value': 'A+'},
    {
      'icon': Icons.favorite_border,
      'label': 'Marital Status',
      'value': 'Never Married',
    },
    {'icon': Icons.accessible, 'label': 'Disability', 'value': '-'},
    {'icon': Icons.height, 'label': 'Height', 'value': '157 cms.'},
    {
      'icon': Icons.restaurant_outlined,
      'label': 'Dietary Preferences',
      'value': 'Non Veg',
    },
  ];

  // ── Partner preferences data — dynamic, driven by a list (replace with
  //    real API data later) ────────────────────────────────────────────
  final List<Map<String, dynamic>> _partnerPreferences = [
    {'icon': Icons.person_outline, 'label': 'Age', 'value': '26 - 32 Yr.'},
    {'icon': Icons.height, 'label': 'Height', 'value': '160 - 180 cms.'},
    {
      'icon': Icons.favorite_border,
      'label': 'Marital Status',
      'value': 'Never Married',
    },
    {
      'icon': Icons.school_outlined,
      'label': 'Education',
      'value': 'Graduate & above',
    },
    {'icon': Icons.work_outline, 'label': 'Occupation', 'value': 'Any'},
    {'icon': Icons.church_outlined, 'label': 'Religion', 'value': 'Christian'},
  ];

  // ── Button handlers ──────────────────────────────────────────────────
  void _onClose() {
    Navigator.pop(context);
  }

  void _onRenewPlan() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Redirecting to Renew Plan...'),
        backgroundColor: Color(0xFF3E0528),
      ),
    );
    // TODO: navigate to renew-plan screen / payment flow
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

  void _onTabTap(int index) {
    setState(() => _selectedTab = index);
  }

  void _onReadMoreTap() {
    setState(() => _isAboutExpanded = !_isAboutExpanded);
  }

  // NEW: Navigates to the Edit Profile screen to edit basic info.
  void _onEditBasicInfo() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const EditProfileScreen()),
    );
  }

  // NEW: Navigates to the Edit Personal screen to edit personal life info.
  void _onEditPersonalLife() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const EditPersonalScreen()),
    );
  }

  // NEW: Navigates directly to the Lifestyle screen.
  void _onLifestyleTap() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const LifestyleScreen()),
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
              // ── Header: close icon + title ──────────────────────────
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: _onClose,
                      child: const Icon(
                        Icons.close,
                        color: Color(0xFF2B2B2B),
                        size: 24,
                      ),
                    ),
                    const SizedBox(width: 14),
                    const Text(
                      'My Profile',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF2B2B2B),
                      ),
                    ),
                  ],
                ),
              ),

              // ── Scrollable content ───────────────────────────────────
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.only(bottom: 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      // ── Profile row ─────────────────────────────────
                      Padding(
                        padding: const EdgeInsets.fromLTRB(16, 8, 16, 18),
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
                                  Text(
                                    _name,
                                    style: const TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w800,
                                      color: Color(0xFF2B2B2B),
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    'Member ID : $_memberId',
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

                      // ── Renew Plan button ────────────────────────────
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
                      const SizedBox(height: 22),

                      // ── Tab switcher: About Myself / Partner Prefs ──
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: _TabSwitcher(
                          selectedIndex: _selectedTab,
                          onTap: _onTabTap,
                        ),
                      ),
                      const SizedBox(height: 18),

                      // ── Tab content ──────────────────────────────────
                      if (_selectedTab == 0) ...[
                        // About card
                        Padding(
                          padding:
                              const EdgeInsets.symmetric(horizontal: 16),
                          child: Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(
                                color: const Color(0xFFEEEEEE),
                              ),
                            ),
                            child: Column(
                              crossAxisAlignment:
                                  CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'About ${_titleCase(_name)}',
                                  style: const TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w800,
                                    color: Color(0xFF2B2B2B),
                                  ),
                                ),
                                const SizedBox(height: 8),
                                RichText(
                                  text: TextSpan(
                                    style: const TextStyle(
                                      fontSize: 12.5,
                                      color: Color(0xFF666666),
                                      height: 1.5,
                                    ),
                                    children: [
                                      TextSpan(
                                        text: _isAboutExpanded
                                            ? _aboutFull
                                            : _aboutShort,
                                      ),
                                      if (!_isAboutExpanded)
                                        TextSpan(
                                          text: ' read more',
                                          style: const TextStyle(
                                            color: Color(0xFF9C0864),
                                            fontWeight: FontWeight.w700,
                                          ),
                                          recognizer:
                                              TapGestureRecognizerHolder
                                                  .make(_onReadMoreTap),
                                        ),
                                      if (_isAboutExpanded)
                                        TextSpan(
                                          text: ' read less',
                                          style: const TextStyle(
                                            color: Color(0xFF9C0864),
                                            fontWeight: FontWeight.w700,
                                          ),
                                          recognizer:
                                              TapGestureRecognizerHolder
                                                  .make(_onReadMoreTap),
                                        ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),

                        // ── NEW: Lifestyle button ──────────────────────
                        // Catchy, eye-catching gradient banner-style
                        // button that navigates directly to lifestyle.dart.
                        Padding(
                          padding:
                              const EdgeInsets.symmetric(horizontal: 16),
                          child: Material(
                            color: Colors.transparent,
                            borderRadius: BorderRadius.circular(16),
                            child: InkWell(
                              borderRadius: BorderRadius.circular(16),
                              onTap: _onLifestyleTap,
                              child: Ink(
                                width: double.infinity,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 18,
                                  vertical: 16,
                                ),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(16),
                                  gradient: const LinearGradient(
                                    colors: [
                                      Color(0xFFFF8FB1),
                                      Color(0xFFE0559C),
                                      Color(0xFF9C0864),
                                    ],
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: const Color(0xFFE0559C)
                                          .withOpacity(0.4),
                                      blurRadius: 14,
                                      offset: const Offset(0, 6),
                                    ),
                                  ],
                                ),
                                child: Row(
                                  children: [
                                    Container(
                                      width: 40,
                                      height: 40,
                                      decoration: BoxDecoration(
                                        color: Colors.white.withOpacity(0.2),
                                        shape: BoxShape.circle,
                                      ),
                                      child: const Icon(
                                        Icons.spa_outlined,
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
                                            'Lifestyle',
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 15,
                                              fontWeight: FontWeight.w800,
                                            ),
                                          ),
                                          SizedBox(height: 2),
                                          Text(
                                            'Habits, hobbies & daily routine',
                                            style: TextStyle(
                                              color: Colors.white70,
                                              fontSize: 11.5,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    const Icon(
                                      Icons.arrow_forward_ios,
                                      color: Colors.white,
                                      size: 14,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),

                        // ── NEW: Edit Personal Life button ────────────
                        // Catchy, eye-catching gradient banner-style
                        // button placed right above Basic Details so
                        // it's the first thing the user notices, and
                        // navigates to edit_personal.dart.
                        Padding(
                          padding:
                              const EdgeInsets.symmetric(horizontal: 16),
                          child: Material(
                            color: Colors.transparent,
                            borderRadius: BorderRadius.circular(16),
                            child: InkWell(
                              borderRadius: BorderRadius.circular(16),
                              onTap: _onEditPersonalLife,
                              child: Ink(
                                width: double.infinity,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 18,
                                  vertical: 16,
                                ),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(16),
                                  gradient: const LinearGradient(
                                    colors: [
                                      Color(0xFFE0559C),
                                      Color(0xFF9C0864),
                                      Color(0xFF3E0528),
                                    ],
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: const Color(0xFF9C0864)
                                          .withOpacity(0.4),
                                      blurRadius: 14,
                                      offset: const Offset(0, 6),
                                    ),
                                  ],
                                ),
                                child: Row(
                                  children: [
                                    Container(
                                      width: 40,
                                      height: 40,
                                      decoration: BoxDecoration(
                                        color: Colors.white.withOpacity(0.2),
                                        shape: BoxShape.circle,
                                      ),
                                      child: const Icon(
                                        Icons.favorite,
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
                                            'Edit Personal Life',
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 15,
                                              fontWeight: FontWeight.w800,
                                            ),
                                          ),
                                          SizedBox(height: 2),
                                          Text(
                                            'Lifestyle, family, religion & more',
                                            style: TextStyle(
                                              color: Colors.white70,
                                              fontSize: 11.5,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    const Icon(
                                      Icons.arrow_forward_ios,
                                      color: Colors.white,
                                      size: 14,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),

                        // Basic Details card
                        Padding(
                          padding:
                              const EdgeInsets.symmetric(horizontal: 16),
                          child: _DetailsCard(
                            title: 'Basic Details',
                            details: _basicDetails,
                          ),
                        ),
                        const SizedBox(height: 16),

                        // ── Edit Basic Info button ────────────────────
                        // Navigates to edit_profile.dart so the user can
                        // edit the Basic Details shown above.
                        Padding(
                          padding:
                              const EdgeInsets.symmetric(horizontal: 16),
                          child: SizedBox(
                            width: double.infinity,
                            height: 46,
                            child: ElevatedButton(
                              onPressed: _onEditBasicInfo,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF9C0864),
                                foregroundColor: Colors.white,
                                elevation: 0,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                              child: const Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Icons.edit_outlined, size: 17),
                                  SizedBox(width: 8),
                                  Text(
                                    'Edit Basic Info',
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ] else ...[
                        // Partner Preferences card
                        Padding(
                          padding:
                              const EdgeInsets.symmetric(horizontal: 16),
                          child: _DetailsCard(
                            title: 'Partner Preferences',
                            details: _partnerPreferences,
                          ),
                        ),
                      ],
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

  String _titleCase(String input) {
    return input
        .toLowerCase()
        .split(' ')
        .map((word) => word.isEmpty
            ? word
            : '${word[0].toUpperCase()}${word.substring(1)}')
        .join(' ');
  }
}

// ── Tab switcher widget (About Myself / Partner Preferences) ──────────────
class _TabSwitcher extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onTap;

  const _TabSwitcher({required this.selectedIndex, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 48,
      child: Stack(
        children: [
          // Background pill holding "Partner Preferences"
          Container(
            width: double.infinity,
            height: 48,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(30),
              border: Border.all(color: const Color(0xFFF4D7E8), width: 1.4),
            ),
            child: Row(
              children: [
                const Spacer(flex: 5),
                Expanded(
                  flex: 6,
                  child: GestureDetector(
                    onTap: () => onTap(1),
                    behavior: HitTestBehavior.opaque,
                    child: Center(
                      child: Text(
                        'Partner Preferences',
                        style: TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w700,
                          color: selectedIndex == 1
                              ? const Color(0xFF9C0864)
                              : const Color(0xFF666666),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Foreground filled pill for "About Myself" — overlaps the
          // background pill on the left, matching the screenshot's
          // overlapping-tab look.
          Positioned(
            left: 0,
            top: 0,
            bottom: 0,
            child: GestureDetector(
              onTap: () => onTap(0),
              child: Container(
                width: MediaQuery.of(context).size.width * 0.42,
                decoration: BoxDecoration(
                  color: const Color(0xFFE0559C),
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF9C0864).withOpacity(0.35),
                      blurRadius: 8,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: const Center(
                  child: Text(
                    'About Myself',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Reusable details card (Basic Details / Partner Preferences) ───────────
class _DetailsCard extends StatelessWidget {
  final String title;
  final List<Map<String, dynamic>> details;

  const _DetailsCard({required this.title, required this.details});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFEEEEEE)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w800,
              color: Color(0xFF2B2B2B),
            ),
          ),
          const SizedBox(height: 14),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: details.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 18,
              crossAxisSpacing: 12,
              childAspectRatio: 2.6,
            ),
            itemBuilder: (context, index) {
              final item = details[index];
              return _DetailItem(
                icon: item['icon'] as IconData,
                label: item['label'] as String,
                value: item['value'] as String,
              );
            },
          ),
        ],
      ),
    );
  }
}

// ── Single icon + label + value item within the details grid ──────────────
class _DetailItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _DetailItem({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 34,
          height: 34,
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            color: Color(0xFF4A1830),
          ),
          child: Icon(icon, color: Colors.white, size: 17),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(
                  fontSize: 11,
                  color: Color(0xFF999999),
                ),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF2B2B2B),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// ── Small helper so "read more" / "read less" is tappable inside RichText ─
class TapGestureRecognizerHolder {
  static GestureRecognizer make(VoidCallback onTap) {
    return TapGestureRecognizer()..onTap = onTap;
  }
}