import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'TFM_ex.dart'; // <-- import for TFM Executive plan page
import 'TFM_classic.dart'; // <-- import for TFM Classic plan page
import 'TFM_premium.dart'; // <-- import for TFM Premium plan page

// ============================================================================
// RenewScreen — exact pixel copy of the design screenshot
// Sections: Header (back arrow + "Renew Plan" title), 4 Plan cards
//           (TFM-EXECUTIVE, TFM-CLASSIC, TFM-PREMIUM, TFM-SUPREME),
//           Bottom navigation bar
// ============================================================================

class RenewScreen extends StatefulWidget {
  const RenewScreen({super.key});

  @override
  State<RenewScreen> createState() => _RenewScreenState();
}

class _RenewScreenState extends State<RenewScreen> {
  int _selectedNavIndex = 0;

  // ── Plan data ─────────────────────────────────────────────────────────
  final List<Map<String, String>> _plans = [
    {
      'title': 'TFM-EXECUTIVE',
      'validity': '6 Months - Validity',
      'contacts': 'No. of contacts to view - 20',
    },
    {
      'title': 'TFM-CLASSIC',
      'validity': '6 Months - Validity',
      'contacts': 'No. of contacts to view - 50',
    },
    {
      'title': 'TFM-PREMIUM',
      'validity': '6 Months - Validity',
      'contacts': 'No. of contacts to view - 100',
    },
    {
      'title': 'TFM-SUPREME',
      'validity': '6 Months - Validity',
      'contacts': 'No. of contacts to view - 150',
    },
  ];

  // ── Button handlers ───────────────────────────────────────────────────
  void _onBack() {
    Navigator.pop(context);
  }

  void _onViewPlan(String title) {
    if (title == 'TFM-EXECUTIVE') {
      // Navigate to TFM Executive plan page
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const TFMExScreen()),
      );
      return;
    }

    if (title == 'TFM-CLASSIC') {
      // Navigate to TFM Classic plan page
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const TFMClassicScreen()),
      );
      return;
    }

    if (title == 'TFM-PREMIUM') {
      // Navigate to TFM Premium plan page
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const TFMPremiumScreen()),
      );
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Viewing $title...'),
        backgroundColor: const Color(0xFF3E0528),
      ),
    );
    // TODO: navigate to plan-detail / payment screen
  }

  void _onNavTap(int index) {
    setState(() => _selectedNavIndex = index);
    // TODO: navigate to respective screen (Home/Matches/Search/Inbox/Settings)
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
              // ── Top header bar ───────────────────────────────────────
              Padding(
                padding: const EdgeInsets.fromLTRB(8, 12, 16, 8),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: _onBack,
                      child: const Padding(
                        padding: EdgeInsets.all(8.0),
                        child: Icon(
                          Icons.arrow_back,
                          color: Color(0xFF2B2B2B),
                          size: 24,
                        ),
                      ),
                    ),
                    const SizedBox(width: 4),
                    const Text(
                      'Renew Plan',
                      style: TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF2B2B2B),
                      ),
                    ),
                  ],
                ),
              ),

              // ── Scrollable plan list ──────────────────────────────────
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
                  child: Column(
                    children: _plans
                        .map(
                          (plan) => Padding(
                            padding: const EdgeInsets.only(bottom: 16),
                            child: _PlanCard(
                              title: plan['title']!,
                              validity: plan['validity']!,
                              contacts: plan['contacts']!,
                              onViewPlan: () => _onViewPlan(plan['title']!),
                            ),
                          ),
                        )
                        .toList(),
                  ),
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

// ── Plan card (title, validity, contacts, View Plan button) ───────────────
class _PlanCard extends StatelessWidget {
  final String title;
  final String validity;
  final String contacts;
  final VoidCallback onViewPlan;

  const _PlanCard({
    required this.title,
    required this.validity,
    required this.contacts,
    required this.onViewPlan,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFEDEDED)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w800,
              color: Color(0xFF4A1830),
              letterSpacing: 0.3,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            validity,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.w600,
              color: Color(0xFF9C0864),
            ),
          ),
          const SizedBox(height: 2),
          Text(
            contacts,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.w600,
              color: Color(0xFF9C0864),
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            height: 46,
            child: ElevatedButton(
              onPressed: onViewPlan,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFF4D7E8),
                foregroundColor: const Color(0xFF7A1854),
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(24),
                ),
              ),
              child: const Text(
                'View Plan',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                ),
              ),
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