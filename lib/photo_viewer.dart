import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'display_option.dart';
import 'photo_album.dart';

// ============================================================================
// PhotoViewerScreen — exact pixel copy of the "Photo Album" design screenshot
// Sections: Header (logo strip), Back + title row, Note/info banner,
//           Photo grid (Add-photo tile + 5 profile photos, selectable),
//           Bottom navigation bar
// ============================================================================

class PhotoViewerScreen extends StatefulWidget {
  const PhotoViewerScreen({super.key});

  @override
  State<PhotoViewerScreen> createState() => _PhotoViewerScreenState();
}

class _PhotoViewerScreenState extends State<PhotoViewerScreen> {
  int _selectedNavIndex = 0;

  // ── Selected photo index (the one shown with the blue border + camera
  // badge, like "Rectangle 198.png" + "Group 847.png" in the screenshot).
  // Dynamic — tapping any photo in _photos makes it the selected one.
  int _selectedPhotoIndex = 0;

  // ── Sample photo-album data (replace with real gallery/API data later) ──
  // Each entry is dynamic — driven entirely from this list, not hardcoded
  // anywhere in the grid below. Order matches the screenshot exactly.
  final List<String> _photos = [
    'assets/Rectangle 198.png',
    'assets/Rectangle 196.png',
    'assets/Rectangle 199.png',
    'assets/Rectangle 197.png',
    'assets/Rectangle 195.png',
  ];

  // ── Button handlers ───────────────────────────────────────────────────
  void _onBack() {
    Navigator.pop(context);
  }

  void _onSettingsTap() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Opening photo settings...'),
        backgroundColor: Color(0xFF3E0528),
      ),
    );
    // TODO: open photo-album settings
  }

  // ── NEW: navigate directly to DisplayOptionScreen (display_option.dart)
  void _onDisplayOptionTap() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const DisplayOptionScreen()),
    );
  }

  // ── NEW: navigate directly to PhotoAlbumScreen (photo_album.dart)
  void _onPhotoAlbumTap() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const PhotoAlbumScreen()),
    );
  }

  void _onAddPhoto() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Opening gallery to upload a photo...'),
        backgroundColor: Color(0xFF3E0528),
      ),
    );
    // TODO: open image picker, then insert the result into _photos
  }

  void _onSelectPhoto(int index) {
    setState(() => _selectedPhotoIndex = index);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Photo ${index + 1} set as profile photo'),
        backgroundColor: const Color(0xFF3E0528),
      ),
    );
    // TODO: call set-profile-photo API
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

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: const Color(0xFFF7F7F9),
        body: SafeArea(
          child: Column(
            children: [
              // ── Top header bar (logo strip) ──────────────────────────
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

              // ── Back + title + photo-album + settings + display-option row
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
                        'Photo Album',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF2B2B2B),
                        ),
                      ),
                    ),

                    // ── NEW BUTTON: goes directly to PhotoAlbumScreen ──
                    GestureDetector(
                      onTap: _onPhotoAlbumTap,
                      child: const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 4),
                        child: Icon(
                          Icons.collections_outlined,
                          color: Color(0xFF9C0864),
                          size: 22,
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),

                    // ── NEW BUTTON: goes directly to DisplayOptionScreen ──
                    GestureDetector(
                      onTap: _onDisplayOptionTap,
                      child: const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 4),
                        child: Icon(
                          Icons.grid_view_rounded,
                          color: Color(0xFF9C0864),
                          size: 22,
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),

                    GestureDetector(
                      onTap: _onSettingsTap,
                      child: const Icon(
                        Icons.settings_outlined,
                        color: Color(0xFF2B2B2B),
                        size: 22,
                      ),
                    ),
                  ],
                ),
              ),

              // ── Scrollable content ────────────────────────────────────
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // ── Note / info banner ────────────────────────────
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFBE3E3),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Note:',
                              style: TextStyle(
                                fontSize: 12.5,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFFB23B3B),
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              '1. You can upload recent photography for your '
                              'profile photography must be less than 2 MB '
                              'and in jpg, jpeg and png format.',
                              style: TextStyle(
                                fontSize: 11.5,
                                color: Color(0xFF8A4A4A),
                                height: 1.4,
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              '2. Resolutions are, maximum 800 * 1200 and '
                              'minimum 300 * 300 then file size is minimum '
                              '10Kb',
                              style: TextStyle(
                                fontSize: 11.5,
                                color: Color(0xFF8A4A4A),
                                height: 1.4,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),

                      // ── Photo grid: Add-photo tile + photo list ────────
                      GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: _photos.length + 1,
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 3,
                          mainAxisSpacing: 10,
                          crossAxisSpacing: 10,
                          childAspectRatio: 1.05,
                        ),
                        itemBuilder: (context, index) {
                          if (index == 0) {
                            return _AddPhotoTile(onTap: _onAddPhoto);
                          }
                          final photoIndex = index - 1;
                          return _PhotoTile(
                            imagePath: _photos[photoIndex],
                            isSelected: photoIndex == _selectedPhotoIndex,
                            onTap: () => _onSelectPhoto(photoIndex),
                          );
                        },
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

// ── "Add photo" tile — dashed border, camera-add icon ──────────────────────
class _AddPhotoTile extends StatelessWidget {
  final VoidCallback onTap;

  const _AddPhotoTile({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: DottedBorderBox(
        child: Container(
          decoration: BoxDecoration(
            color: const Color(0xFFF2F2F2),
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Center(
            child: Icon(
              Icons.add_a_photo_outlined,
              color: Color(0xFF9C0864),
              size: 26,
            ),
          ),
        ),
      ),
    );
  }
}

// ── Simple dashed-border wrapper (no external package dependency) ─────────
class DottedBorderBox extends StatelessWidget {
  final Widget child;

  const DottedBorderBox({required this.child, super.key});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _DashedBorderPainter(
        color: const Color(0xFFCCCCCC),
        borderRadius: 12,
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: child,
      ),
    );
  }
}

class _DashedBorderPainter extends CustomPainter {
  final Color color;
  final double borderRadius;

  _DashedBorderPainter({required this.color, required this.borderRadius});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1.4
      ..style = PaintingStyle.stroke;

    final rrect = RRect.fromRectAndRadius(
      Rect.fromLTWH(0, 0, size.width, size.height),
      Radius.circular(borderRadius),
    );

    final path = Path()..addRRect(rrect);
    final dashedPath = _dashPath(path, dashLength: 5, gapLength: 4);
    canvas.drawPath(dashedPath, paint);
  }

  Path _dashPath(Path source,
      {required double dashLength, required double gapLength}) {
    final dest = Path();
    for (final metric in source.computeMetrics()) {
      double distance = 0;
      bool draw = true;
      while (distance < metric.length) {
        final length = draw ? dashLength : gapLength;
        final next = distance + length;
        if (draw) {
          dest.addPath(
            metric.extractPath(distance, next.clamp(0, metric.length)),
            Offset.zero,
          );
        }
        distance = next;
        draw = !draw;
      }
    }
    return dest;
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// ── Photo tile — shown selected with blue border + camera badge,
//    matching "Rectangle 198.png" + "Group 847.png" from the screenshot ───
class _PhotoTile extends StatelessWidget {
  final String imagePath;
  final bool isSelected;
  final VoidCallback onTap;

  const _PhotoTile({
    required this.imagePath,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: isSelected
              ? Border.all(color: const Color(0xFF4FA8E8), width: 2.5)
              : null,
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: Stack(
            fit: StackFit.expand,
            children: [
              Image.asset(
                imagePath,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  color: const Color(0xFFE6E6E6),
                  child: const Icon(
                    Icons.person,
                    size: 36,
                    color: Color(0xFFAAAAAA),
                  ),
                ),
              ),

              // Camera badge overlay (Group 847.png), only on selected tile
              if (isSelected)
                Positioned(
                  bottom: 6,
                  right: 6,
                  child: Container(
                    width: 22,
                    height: 22,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: Color(0xFF4FA8E8),
                    ),
                    child: const Icon(
                      Icons.photo_camera,
                      color: Colors.white,
                      size: 13,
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