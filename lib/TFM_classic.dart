import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

// ============================================================================
// TFMClassicScreen — TFM-CLASSIC plan detail page
// Fully dynamic: title / validity / contacts / feature list are all
// driven by data (PlanFeature model), not hardcoded per row.
// ============================================================================

class PlanFeature {
  final String text;
  final bool included;
  final bool highlighted; // true = shown as blue underlined text

  const PlanFeature({
    required this.text,
    required this.included,
    this.highlighted = false,
  });
}

class TFMClassicScreen extends StatefulWidget {
  final String planTitle;
  final String validity;
  final String contactsToView;
  final List<PlanFeature> features;
  final VoidCallback? onGetStarted;

  const TFMClassicScreen({
    super.key,
    this.planTitle = 'TFM-CLASSIC',
    this.validity = '6 Months - Validity',
    this.contactsToView = 'No. of contacts to view - 50',
    this.features = const [
      PlanFeature(
        text: 'Visibility of your profile to all',
        included: true,
        highlighted: true,
      ),
      PlanFeature(text: 'Browse profiles at TFM premises', included: false),
      PlanFeature(
          text: 'Seek contacts of shortlisted profile', included: false),
      PlanFeature(text: 'Featured Profile (premium)', included: false),
      PlanFeature(
        text: 'Personal guidance to browse profiles at TFM premises',
        included: true,
      ),
      PlanFeature(text: 'Send Personalized Messages', included: true),
      PlanFeature(text: 'Cupid Matchmaking', included: false),
      PlanFeature(
        text: 'Hand-Picked profiles by True Friend Matrimony',
        included: false,
      ),
      PlanFeature(
        text: 'Provide space for meeting the bride/groom',
        included: false,
      ),
      PlanFeature(text: 'Market tagging', included: true),
      PlanFeature(text: 'Prominent display', included: true),
      PlanFeature(text: 'Prayer assurance', included: true),
      PlanFeature(
          text: 'Get instant SMS on your contact views', included: true),
      PlanFeature(text: 'Personalised Matrimony Service', included: false),
      PlanFeature(text: 'Carry Forward', included: true),
    ],
    this.onGetStarted,
  });

  @override
  State<TFMClassicScreen> createState() => _TFMClassicScreenState();
}

class _TFMClassicScreenState extends State<TFMClassicScreen> {
  int _selectedNavIndex = 0;

  // ── Button handlers ───────────────────────────────────────────────────
  void _onBack() {
    Navigator.pop(context);
  }

  void _onGetStarted() {
    if (widget.onGetStarted != null) {
      widget.onGetStarted!();
      return;
    }
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Getting started with ${widget.planTitle}...'),
        backgroundColor: const Color(0xFF3E0528),
      ),
    );
    // TODO: navigate to payment / registration confirmation screen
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

              // ── Scrollable plan detail card ──────────────────────────
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
                  child: _PlanDetailCard(
                    title: widget.planTitle,
                    validity: widget.validity,
                    contacts: widget.contactsToView,
                    features: widget.features,
                    onGetStarted: _onGetStarted,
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

// ── Plan detail card (title, validity, contacts, feature list, CTA) ───────
class _PlanDetailCard extends StatelessWidget {
  final String title;
  final String validity;
  final String contacts;
  final List<PlanFeature> features;
  final VoidCallback onGetStarted;

  const _PlanDetailCard({
    required this.title,
    required this.validity,
    required this.contacts,
    required this.features,
    required this.onGetStarted,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(20, 22, 20, 22),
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
              fontSize: 17,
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
          const SizedBox(height: 18),

          // ── Dynamic feature list ─────────────────────────────────────
          Column(
            children: List.generate(features.length, (index) {
              final feature = features[index];
              return Padding(
                padding: EdgeInsets.only(
                  bottom: index == features.length - 1 ? 0 : 12,
                ),
                child: _FeatureRow(feature: feature),
              );
            }),
          ),

          const SizedBox(height: 20),

          // ── Get Started button ───────────────────────────────────────
          SizedBox(
            width: double.infinity,
            height: 48,
            child: ElevatedButton(
              onPressed: onGetStarted,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFF4D7E8),
                foregroundColor: const Color(0xFF7A1854),
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(24),
                ),
              ),
              child: const Text(
                'Get Started',
                style: TextStyle(
                  fontSize: 14.5,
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

// ── Single feature row (check / cross + label) ─────────────────────────────
class _FeatureRow extends StatelessWidget {
  final PlanFeature feature;

  const _FeatureRow({required this.feature});

  @override
  Widget build(BuildContext context) {
    final Color badgeColor =
        feature.included ? const Color(0xFF43A047) : const Color(0xFFE05252);
    final IconData icon = feature.included ? Icons.check : Icons.close;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 18,
          height: 18,
          margin: const EdgeInsets.only(top: 1),
          decoration: BoxDecoration(
            color: badgeColor,
            shape: BoxShape.circle,
          ),
          child: Icon(
            icon,
            size: 12,
            color: Colors.white,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            feature.text,
            style: feature.highlighted
                ? const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: Color(0xFF1A73E8),
                    decoration: TextDecoration.underline,
                    decorationColor: Color(0xFF1A73E8),
                    height: 1.3,
                  )
                : const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: Color(0xFF2B2B2B),
                    height: 1.3,
                  ),
          ),
        ),
      ],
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
          final Color color = isSelected
              ? const Color(0xFF2B2B2B)
              : const Color(0xFF9C0864);

          return GestureDetector(
            onTap: () => onTap(index),
            behavior: HitTestBehavior.opaque,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  item.icon,
                  size: 20,
                  color: color,
                ),
                const SizedBox(height: 3),
                Text(
                  item.label,
                  style: TextStyle(
                    fontSize: 9.5,
                    fontWeight:
                        isSelected ? FontWeight.w700 : FontWeight.w500,
                    color: isSelected
                        ? const Color(0xFF2B2B2B)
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