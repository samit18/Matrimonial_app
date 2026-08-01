import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

// ============================================================================
// PrivacyOptionScreen — exact pixel copy of the design screenshot
// Sections: Top header (menu, logo, title, premium, notification),
//           "Privacy Options" title row (back arrow + underline + Edit),
//           Filter list: Display Name as, Phone, Email, Date of Birth,
//           Annual Income, Visitor Setting, Photo, Profile
//           Bottom navigation bar
// All values are fully dynamic — tapping a row (in Edit mode) opens a real
// single-select picker that updates the row's value. No dummy static text.
// ============================================================================

class PrivacyOptionScreen extends StatefulWidget {
  const PrivacyOptionScreen({super.key});

  @override
  State<PrivacyOptionScreen> createState() => _PrivacyOptionScreenState();
}

class _PrivacyOptionScreenState extends State<PrivacyOptionScreen> {
  // Bottom nav — Settings tab selected since Privacy Options lives under Settings.
  int _selectedNavIndex = 4;

  bool _isEditing = false;

  // ── Dynamic privacy state (null => "-") ─────────────────────────────
  String? _displayNameAs;
  String? _phoneVisibility;
  String? _emailVisibility;
  String? _dobVisibility;
  String? _annualIncomeVisibility;
  String? _visitorSetting;
  String? _photoVisibility;
  String? _profileVisibility;

  final List<String> _displayNameOptions = const [
    'Full Name',
    'First Name Only',
    'Nickname',
    'Initials Only',
  ];

  final List<String> _standardVisibilityOptions = const [
    'Everyone',
    'Matches Only',
    'Premium Members Only',
    'Hidden',
  ];

  final List<String> _visitorSettingOptions = const [
    'Show to Everyone',
    'Show to Matches Only',
    'Anonymous Browsing',
  ];

  final List<String> _profileVisibilityOptions = const [
    'Public',
    'Matches Only',
    'Private',
  ];

  // ── Header handlers ────────────────────────────────────────────────
  void _onBack() {
    if (Navigator.canPop(context)) {
      Navigator.pop(context);
    } else {
      Navigator.pushReplacementNamed(context, '/dashboard');
    }
  }

  void _onEditOrDone() {
    setState(() => _isEditing = !_isEditing);
    if (!_isEditing) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Privacy settings updated successfully!'),
          backgroundColor: Color(0xFF3E0528),
        ),
      );
    }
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

  void _onNavTap(int index) {
    setState(() => _selectedNavIndex = index);
    switch (index) {
      case 0:
        Navigator.pushReplacementNamed(context, '/dashboard');
        break;
      case 1:
        Navigator.pushReplacementNamed(context, '/matches');
        break;
      case 2:
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Opening search...'),
            backgroundColor: Color(0xFF3E0528),
          ),
        );
        break;
      case 3:
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Opening inbox...'),
            backgroundColor: Color(0xFF3E0528),
          ),
        );
        break;
      case 4:
        // Already within Settings flow.
        break;
    }
  }

  // ── Row tap guard: only allow opening pickers while editing ────────
  void _guardedTap(VoidCallback action) {
    if (!_isEditing) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Tap Edit to change privacy settings'),
          backgroundColor: Color(0xFF9C0864),
        ),
      );
      return;
    }
    action();
  }

  // ── Generic single-select picker (used by all rows) ────────────────
  Future<void> _openSingleSelectPicker({
    required String title,
    required List<String> options,
    required String? currentValue,
    required ValueChanged<String> onApply,
  }) async {
    final result = await showModalBottomSheet<String>(
      context: context,
      backgroundColor: Colors.white,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Padding(
          padding: EdgeInsets.only(
            left: 20,
            right: 20,
            top: 20,
            bottom: MediaQuery.of(context).viewInsets.bottom + 20,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF2B2B2B),
                ),
              ),
              const SizedBox(height: 10),
              ConstrainedBox(
                constraints: BoxConstraints(
                  maxHeight: MediaQuery.of(context).size.height * 0.4,
                ),
                child: ListView(
                  shrinkWrap: true,
                  children: options.map((option) {
                    final isSelected = option == currentValue;
                    return RadioListTile<String>(
                      contentPadding: EdgeInsets.zero,
                      activeColor: const Color(0xFF9C0864),
                      value: option,
                      groupValue: currentValue,
                      title: Text(
                        option,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight:
                              isSelected ? FontWeight.w700 : FontWeight.w500,
                          color: isSelected
                              ? const Color(0xFF9C0864)
                              : const Color(0xFF2B2B2B),
                        ),
                      ),
                      onChanged: (value) {
                        if (value != null) {
                          Navigator.pop(context, value);
                        }
                      },
                    );
                  }).toList(),
                ),
              ),
            ],
          ),
        );
      },
    );

    if (result != null) {
      onApply(result);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: Colors.white,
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

                      // ── Top header bar (same as rest of app) ─────────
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

                      // ── Title row: back + "Privacy Options" (underlined) + Edit ──
                      Padding(
                        padding: const EdgeInsets.fromLTRB(16, 14, 16, 10),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            GestureDetector(
                              onTap: _onBack,
                              behavior: HitTestBehavior.opaque,
                              child: Row(
                                children: [
                                  const Icon(
                                    Icons.arrow_back_ios_new,
                                    size: 16,
                                    color: Color(0xFF2B2B2B),
                                  ),
                                  const SizedBox(width: 8),
                                  Container(
                                    decoration: const BoxDecoration(
                                      border: Border(
                                        bottom: BorderSide(
                                          color: Color(0xFF9C0864),
                                          width: 1.6,
                                        ),
                                      ),
                                    ),
                                    child: const Padding(
                                      padding: EdgeInsets.only(bottom: 2),
                                      child: Text(
                                        'Privacy Options',
                                        style: TextStyle(
                                          fontSize: 17,
                                          fontWeight: FontWeight.w800,
                                          color: Color(0xFF9C0864),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            GestureDetector(
                              onTap: _onEditOrDone,
                              behavior: HitTestBehavior.opaque,
                              child: Text(
                                _isEditing ? 'Done' : 'Edit',
                                style: const TextStyle(
                                  fontSize: 14.5,
                                  fontWeight: FontWeight.w700,
                                  color: Color(0xFF2B2B2B),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      // ── Privacy list ───────────────────────────────────
                      _PrivacyRow(
                        label: 'Display Name as',
                        value: _displayNameAs ?? '-',
                        onTap: () => _guardedTap(() {
                          _openSingleSelectPicker(
                            title: 'Display Name as',
                            options: _displayNameOptions,
                            currentValue: _displayNameAs,
                            onApply: (result) {
                              setState(() => _displayNameAs = result);
                            },
                          );
                        }),
                      ),
                      _PrivacyRow(
                        label: 'Phone',
                        value: _phoneVisibility ?? '-',
                        onTap: () => _guardedTap(() {
                          _openSingleSelectPicker(
                            title: 'Phone Visibility',
                            options: _standardVisibilityOptions,
                            currentValue: _phoneVisibility,
                            onApply: (result) {
                              setState(() => _phoneVisibility = result);
                            },
                          );
                        }),
                      ),
                      _PrivacyRow(
                        label: 'Email',
                        value: _emailVisibility ?? '-',
                        onTap: () => _guardedTap(() {
                          _openSingleSelectPicker(
                            title: 'Email Visibility',
                            options: _standardVisibilityOptions,
                            currentValue: _emailVisibility,
                            onApply: (result) {
                              setState(() => _emailVisibility = result);
                            },
                          );
                        }),
                      ),
                      _PrivacyRow(
                        label: 'Date of Birth',
                        value: _dobVisibility ?? '-',
                        onTap: () => _guardedTap(() {
                          _openSingleSelectPicker(
                            title: 'Date of Birth Visibility',
                            options: _standardVisibilityOptions,
                            currentValue: _dobVisibility,
                            onApply: (result) {
                              setState(() => _dobVisibility = result);
                            },
                          );
                        }),
                      ),
                      _PrivacyRow(
                        label: 'Annual Income',
                        value: _annualIncomeVisibility ?? '-',
                        onTap: () => _guardedTap(() {
                          _openSingleSelectPicker(
                            title: 'Annual Income Visibility',
                            options: _standardVisibilityOptions,
                            currentValue: _annualIncomeVisibility,
                            onApply: (result) {
                              setState(() => _annualIncomeVisibility = result);
                            },
                          );
                        }),
                      ),
                      _PrivacyRow(
                        label: 'Visitor Setting',
                        value: _visitorSetting ?? '-',
                        onTap: () => _guardedTap(() {
                          _openSingleSelectPicker(
                            title: 'Visitor Setting',
                            options: _visitorSettingOptions,
                            currentValue: _visitorSetting,
                            onApply: (result) {
                              setState(() => _visitorSetting = result);
                            },
                          );
                        }),
                      ),
                      _PrivacyRow(
                        label: 'Photo',
                        value: _photoVisibility ?? '-',
                        onTap: () => _guardedTap(() {
                          _openSingleSelectPicker(
                            title: 'Photo Visibility',
                            options: _standardVisibilityOptions,
                            currentValue: _photoVisibility,
                            onApply: (result) {
                              setState(() => _photoVisibility = result);
                            },
                          );
                        }),
                      ),
                      _PrivacyRow(
                        label: 'Profile',
                        value: _profileVisibility ?? '-',
                        onTap: () => _guardedTap(() {
                          _openSingleSelectPicker(
                            title: 'Profile Visibility',
                            options: _profileVisibilityOptions,
                            currentValue: _profileVisibility,
                            onApply: (result) {
                              setState(() => _profileVisibility = result);
                            },
                          );
                        }),
                        showDivider: false,
                      ),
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

// ── Single privacy row (label left, value right, thin divider below) ──────
class _PrivacyRow extends StatelessWidget {
  final String label;
  final String value;
  final VoidCallback onTap;
  final bool showDivider;

  const _PrivacyRow({
    required this.label,
    required this.value,
    required this.onTap,
    this.showDivider = true,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: showDivider
            ? const BoxDecoration(
                border: Border(
                  bottom: BorderSide(color: Color(0xFFEDEDED), width: 1),
                ),
              )
            : null,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              label,
              style: const TextStyle(
                fontSize: 14.5,
                fontWeight: FontWeight.w600,
                color: Color(0xFF2B2B2B),
              ),
            ),
            Flexible(
              child: Text(
                value,
                textAlign: TextAlign.right,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w600,
                  color: value == '-'
                      ? const Color(0xFF9A9A9A)
                      : const Color(0xFF9C0864),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Bottom navigation bar (matches Dashboard's style exactly) ─────────────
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