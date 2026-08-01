import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

// ============================================================================
// EditPersonalScreen — exact pixel copy of the design screenshot
// Sections: Header (back arrow + "Edit Personal Profile" title),
//           Dynamic list of personal-profile sections (icon + label + arrow),
//           each item is data-driven (not hardcoded UI) and tappable.
// ============================================================================

class EditPersonalScreen extends StatefulWidget {
  const EditPersonalScreen({super.key});

  @override
  State<EditPersonalScreen> createState() => _EditPersonalScreenState();
}

class _EditPersonalScreenState extends State<EditPersonalScreen> {
  // ── Menu items — dynamic, driven by a list (replace routes with real
  //    screens later). Each item has its own icon, label and tap action,
  //    so adding/removing a section only means editing this list. ────────
  late final List<Map<String, dynamic>> _personalSections = [
    {
      'icon': Icons.person_outline,
      'label': 'Basic & Lifestyle',
      'onTap': () => _onSectionTap('Basic & Lifestyle'),
    },
    {
      'icon': Icons.church_outlined,
      'label': 'Religious & Background',
      'onTap': () => _onSectionTap('Religious & Background'),
    },
    {
      'icon': Icons.diversity_3_outlined,
      'label': 'Family details',
      'onTap': () => _onSectionTap('Family details'),
    },
    {
      'icon': Icons.school_outlined,
      'label': 'Education & Career',
      'onTap': () => _onSectionTap('Education & Career'),
    },
    {
      'icon': Icons.location_on_outlined,
      'label': 'Location',
      'onTap': () => _onSectionTap('Location'),
    },
    {
      'icon': Icons.contact_page_outlined,
      'label': 'My Contact details',
      'onTap': () => _onSectionTap('My Contact details'),
    },
  ];

  // ── Handlers ─────────────────────────────────────────────────────────
  void _onBack() {
    Navigator.pop(context);
  }

  // NEW: Central handler for every menu item tap. Replace the body of
  // this method with real navigation (Navigator.push to the respective
  // edit screen) once those screens are built.
  void _onSectionTap(String section) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Opening $section...'),
        backgroundColor: const Color(0xFF3E0528),
      ),
    );
    // TODO: Navigator.push(context, MaterialPageRoute(builder: (context) => ...));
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
              // ── Header: back arrow + title ──────────────────────────
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: _onBack,
                      child: const Icon(
                        Icons.arrow_back,
                        color: Color(0xFF2B2B2B),
                        size: 22,
                      ),
                    ),
                    const SizedBox(width: 14),
                    const Text(
                      'Edit Personal Profile',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF2B2B2B),
                      ),
                    ),
                  ],
                ),
              ),

              // ── Scrollable list ──────────────────────────────────────
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                  child: _PersonalSectionsCard(sections: _personalSections),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ── Card holding the dynamic list of personal-profile sections ────────────
class _PersonalSectionsCard extends StatelessWidget {
  final List<Map<String, dynamic>> sections;

  const _PersonalSectionsCard({required this.sections});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFEEEEEE)),
      ),
      child: Column(
        children: List.generate(sections.length, (index) {
          final item = sections[index];
          final bool isLast = index == sections.length - 1;
          return Column(
            children: [
              _PersonalSectionTile(
                icon: item['icon'] as IconData,
                label: item['label'] as String,
                onTap: item['onTap'] as VoidCallback,
              ),
              if (!isLast)
                const Divider(
                  height: 1,
                  thickness: 1,
                  color: Color(0xFFF0F0F0),
                  indent: 16,
                  endIndent: 16,
                ),
            ],
          );
        }),
      ),
    );
  }
}

// ── Single tappable row: icon + label + chevron ────────────────────────────
class _PersonalSectionTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _PersonalSectionTile({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            Icon(icon, color: const Color(0xFF9C0864), size: 20),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                label,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF2B2B2B),
                ),
              ),
            ),
            const Icon(
              Icons.chevron_right,
              color: Color(0xFFB0B0B0),
              size: 20,
            ),
          ],
        ),
      ),
    );
  }
}