import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'my_order.dart';

// ============================================================================
// DisplayOptionScreen — exact pixel copy of the "Choose display option"
// design screenshot
// Sections: Header (logo strip), Back + title row,
//           Selectable options card (Visible to All Members /
//           Visible to Members I Like and to All Premium Members),
//           Bottom navigation bar (Group 874.png)
// ============================================================================

class DisplayOptionScreen extends StatefulWidget {
  const DisplayOptionScreen({super.key});

  @override
  State<DisplayOptionScreen> createState() => _DisplayOptionScreenState();
}

class _DisplayOptionScreenState extends State<DisplayOptionScreen> {
  int _selectedNavIndex = 0;

  // ── Selected display option index — dynamic, drives the checkmark ──────
  // 0 = Visible to All Members
  // 1 = Visible to Members I Like and to All Premium Members
  int _selectedOptionIndex = 0;

  // ── Display option data — now fetched dynamically (simulated API call) ─
  // instead of a hard-coded dummy list. Replace _fetchDisplayOptions() body
  // with your real API/repository call whenever it's ready.
  late Future<List<String>> _optionsFuture;

  @override
  void initState() {
    super.initState();
    _optionsFuture = _fetchDisplayOptions();
  }

  Future<List<String>> _fetchDisplayOptions() async {
    // TODO: replace with real API call, e.g.:
    // final response = await ApiService.getDisplayOptions();
    // _selectedOptionIndex = response.selectedIndex;
    // return response.options;
    await Future.delayed(const Duration(milliseconds: 400));
    return const [
      'Visible to All Members',
      'Visible to Members I Like and to\nAll Premium Members',
    ];
  }

  // ── Button handlers ───────────────────────────────────────────────────
  void _onBack() {
    Navigator.pop(context);
  }

  // ── NEW: navigate directly to MyOrderScreen (my_order.dart)
  void _onMyOrderTap() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const MyOrderScreen()),
    );
  }

  void _onSelectOption(int index, List<String> options) {
    setState(() => _selectedOptionIndex = index);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
            'Display option updated: ${options[index].replaceAll('\n', ' ')}'),
        backgroundColor: const Color(0xFF3E0528),
      ),
    );
    // TODO: call update-display-option API
  }

  void _onNavTap(int index) {
    setState(() => _selectedNavIndex = index);

    switch (index) {
      case 0:
        Navigator.pushNamedAndRemoveUntil(
            context, '/dashboard', (route) => false);
        break;
      case 1:
        Navigator.pushNamed(context, '/matches');
        break;
      case 2:
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Opening search...'),
            backgroundColor: Color(0xFF3E0528),
          ),
        );
        // TODO: navigate to Search screen
        break;
      case 3:
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Opening inbox...'),
            backgroundColor: Color(0xFF3E0528),
          ),
        );
        // TODO: navigate to Inbox screen
        break;
      case 4:
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Opening settings...'),
            backgroundColor: Color(0xFF3E0528),
          ),
        );
        // TODO: navigate to Settings screen
        break;
    }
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
        backgroundColor: Colors.white,
        // Prevents keyboard / small-screen height changes from pushing
        // the bottom nav into overflow.
        resizeToAvoidBottomInset: false,
        body: SafeArea(
          child: Column(
            children: [
              // ── Top header bar (Group 867.png strip) ──────────────────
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
                    Flexible(
                      child: Image.asset(
                        'assets/Group 867.png',
                        height: 34,
                        errorBuilder: (_, __, ___) => Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Image.asset(
                              'assets/group_8.png',
                              width: 30,
                              height: 30,
                              errorBuilder: (_, __, ___) =>
                                  const SizedBox(width: 30, height: 30),
                            ),
                            const SizedBox(width: 8),
                            Flexible(
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.start,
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
                                      overflow: TextOverflow.ellipsis,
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
                                    overflow: TextOverflow.ellipsis,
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
                          ],
                        ),
                      ),
                    ),
                    const Spacer(),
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

              // ── Back + title + my-order row ───────────────────────────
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
                        'Choose display option',
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 16.5,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF2B2B2B),
                        ),
                      ),
                    ),

                    // ── NEW BUTTON: goes directly to MyOrderScreen ────────
                    GestureDetector(
                      onTap: _onMyOrderTap,
                      child: const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 4),
                        child: Icon(
                          Icons.receipt_long_outlined,
                          color: Color(0xFF9C0864),
                          size: 22,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // ── Scrollable content — now backed by a real Future so the
              // options list, selection and even the empty/error state are
              // dynamic instead of a hard-coded dummy list ─────────────────
              Expanded(
                child: FutureBuilder<List<String>>(
                  future: _optionsFuture,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(
                        child: CircularProgressIndicator(
                          color: Color(0xFF9C0864),
                        ),
                      );
                    }

                    if (snapshot.hasError || !snapshot.hasData) {
                      return Center(
                        child: Padding(
                          padding: const EdgeInsets.all(24),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(Icons.error_outline,
                                  color: Color(0xFF9C0864), size: 32),
                              const SizedBox(height: 8),
                              const Text(
                                'Could not load display options',
                                textAlign: TextAlign.center,
                                style: TextStyle(color: Color(0xFF2B2B2B)),
                              ),
                              const SizedBox(height: 12),
                              TextButton(
                                onPressed: () {
                                  setState(() {
                                    _optionsFuture = _fetchDisplayOptions();
                                  });
                                },
                                child: const Text('Retry'),
                              ),
                            ],
                          ),
                        ),
                      );
                    }

                    final options = snapshot.data!;

                    return SingleChildScrollView(
                      padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Padding(
                            padding: EdgeInsets.only(bottom: 10, left: 2),
                            child: Text(
                              'Choose who can see your profile',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                color: Color(0xFF8A8A8A),
                              ),
                            ),
                          ),
                          Container(
                            width: double.infinity,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: const Color(0xFFE3E3E3),
                                width: 1,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: const Color(0xFF9C0864)
                                      .withOpacity(0.06),
                                  blurRadius: 12,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: Column(
                              children: List.generate(options.length, (index) {
                                final isSelected =
                                    index == _selectedOptionIndex;
                                final isLast = index == options.length - 1;
                                return Column(
                                  children: [
                                    _DisplayOptionRow(
                                      label: options[index],
                                      isSelected: isSelected,
                                      onTap: () =>
                                          _onSelectOption(index, options),
                                    ),
                                    if (!isLast)
                                      const Divider(
                                        height: 1,
                                        thickness: 1,
                                        color: Color(0xFFEDEDED),
                                        indent: 14,
                                        endIndent: 14,
                                      ),
                                  ],
                                );
                              }),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),

              // ── Bottom navigation bar (Group 874.png) ─────────────────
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

// ── Single selectable display-option row ───────────────────────────────────
class _DisplayOptionRow extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _DisplayOptionRow({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        decoration: BoxDecoration(
          color: isSelected
              ? const Color(0xFF9C0864).withOpacity(0.05)
              : Colors.transparent,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Text(
                label,
                style: TextStyle(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w500,
                  color: isSelected
                      ? const Color(0xFF2B2B2B)
                      : const Color(0xFFB0B0B0),
                  height: 1.35,
                ),
              ),
            ),
            if (isSelected)
              Padding(
                padding: const EdgeInsets.only(left: 8, top: 1),
                child: Container(
                  padding: const EdgeInsets.all(3),
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                      colors: [Color(0xFF3E0528), Color(0xFF9C0864)],
                    ),
                  ),
                  child: const Icon(
                    Icons.check,
                    size: 12,
                    color: Colors.white,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

// ── Bottom navigation bar — uses Group 874.png as the background strip ────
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
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/Group 874.png'),
          fit: BoxFit.cover,
        ),
      ),
      // Fixed, slightly reduced height + tighter padding so the icon +
      // label combo never exceeds the available vertical space (this was
      // the source of the "BOTTOM OVERFLOWED BY x PIXELS" error).
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 6),
      child: SafeArea(
        top: false,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: List.generate(_items.length, (index) {
            final item = _items[index];
            final isSelected = index == selectedIndex;
            return Expanded(
              child: GestureDetector(
                onTap: () => onTap(index),
                behavior: HitTestBehavior.opaque,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      padding: const EdgeInsets.all(9),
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
                        size: 19,
                        color: isSelected
                            ? Colors.white
                            : const Color(0xFF9C0864),
                      ),
                    ),
                    const SizedBox(height: 2),
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        item.label,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 9,
                          fontWeight:
                              isSelected ? FontWeight.w700 : FontWeight.w500,
                          color: isSelected
                              ? const Color(0xFF7A1854)
                              : const Color(0xFF999999),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}

class _NavItem {
  final IconData icon;
  final String label;

  const _NavItem({required this.icon, required this.label});
}