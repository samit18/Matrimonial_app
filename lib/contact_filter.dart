import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

// ============================================================================
// ContactFilterScreen — exact pixel copy of the design screenshot
// Sections: Top header (menu, logo, title, premium, notification),
//           "Contact Filters" title row (back arrow + underline + Edit),
//           Filter list: Age, Height, Religion, Community, Mother Tongue
//           Bottom navigation bar
// All filter values are fully dynamic — tapping a row (in Edit mode) opens
// a real picker (range slider / multi-select) that updates the row's value.
// ============================================================================

class ContactFilterScreen extends StatefulWidget {
  const ContactFilterScreen({super.key});

  @override
  State<ContactFilterScreen> createState() => _ContactFilterScreenState();
}

class _ContactFilterScreenState extends State<ContactFilterScreen> {
  // Bottom nav — Settings tab selected since Contact Filter lives under Settings.
  int _selectedNavIndex = 4;

  bool _isEditing = false;

  // ── Dynamic filter state ────────────────────────────────────────────
  RangeValues? _ageRange; // null => "-"
  RangeValues? _heightRange; // null => "-" (stored in cm internally)

  final List<String> _religionOptions = const [
    'Hindu',
    'Muslim',
    'Christian',
    'Sikh',
    'Buddhist',
    'Jain',
    'Other',
  ];
  final List<String> _communityOptions = const [
    'Brahmin',
    'Rajput',
    'Agarwal',
    'Yadav',
    'Kayastha',
    'Other',
  ];
  final List<String> _motherTongueOptions = const [
    'Hindi',
    'English',
    'Punjabi',
    'Bengali',
    'Marathi',
    'Gujarati',
    'Tamil',
    'Telugu',
  ];

  Set<String> _selectedReligion = {}; // empty => "Open to all"
  Set<String> _selectedCommunity = {}; // empty => "Open to all"
  Set<String> _selectedMotherTongue = {}; // empty => "Open to all"

  // ── ADDED: dynamic count of active filters, drives the header badge ────
  int get _activeFilterCount {
    int count = 0;
    if (_ageRange != null) count++;
    if (_heightRange != null) count++;
    if (_selectedReligion.isNotEmpty) count++;
    if (_selectedCommunity.isNotEmpty) count++;
    if (_selectedMotherTongue.isNotEmpty) count++;
    return count;
  }

  // ── ADDED: clear every filter back to defaults ──────────────────────
  void _onResetAll() {
    setState(() {
      _ageRange = null;
      _heightRange = null;
      _selectedReligion = {};
      _selectedCommunity = {};
      _selectedMotherTongue = {};
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('All filters reset'),
        backgroundColor: Color(0xFF3E0528),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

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
          content: Text('Filters updated successfully!'),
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
          content: Text('Tap Edit to change filters'),
          backgroundColor: Color(0xFF9C0864),
        ),
      );
      return;
    }
    action();
  }

  // ── Age range picker ────────────────────────────────────────────────
  Future<void> _openAgePicker() async {
    RangeValues current = _ageRange ?? const RangeValues(21, 35);
    final result = await showModalBottomSheet<RangeValues>(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setSheetState) {
            return Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Age Range',
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF2B2B2B),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    '${current.start.round()} - ${current.end.round()} yrs',
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF9C0864),
                    ),
                  ),
                  RangeSlider(
                    values: current,
                    min: 18,
                    max: 60,
                    divisions: 42,
                    activeColor: const Color(0xFF9C0864),
                    inactiveColor: const Color(0xFFF1F1F3),
                    labels: RangeLabels(
                      '${current.start.round()}',
                      '${current.end.round()}',
                    ),
                    onChanged: (values) {
                      setSheetState(() => current = values);
                    },
                  ),
                  const SizedBox(height: 8),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF9C0864),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: () => Navigator.pop(context, current),
                      child: const Text(
                        'Apply',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );

    if (result != null) {
      setState(() => _ageRange = result);
    }
  }

  // ── Height range picker (values stored in cm, displayed in ft/in) ──
  String _cmToFeetInches(double cm) {
    final totalInches = cm / 2.54;
    final feet = (totalInches ~/ 12);
    final inches = (totalInches % 12).round();
    return "$feet'$inches\"";
  }

  Future<void> _openHeightPicker() async {
    RangeValues current = _heightRange ?? const RangeValues(150, 175);
    final result = await showModalBottomSheet<RangeValues>(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setSheetState) {
            return Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Height Range',
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF2B2B2B),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    '${_cmToFeetInches(current.start)} - ${_cmToFeetInches(current.end)}',
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF9C0864),
                    ),
                  ),
                  RangeSlider(
                    values: current,
                    min: 120,
                    max: 210,
                    divisions: 90,
                    activeColor: const Color(0xFF9C0864),
                    inactiveColor: const Color(0xFFF1F1F3),
                    labels: RangeLabels(
                      _cmToFeetInches(current.start),
                      _cmToFeetInches(current.end),
                    ),
                    onChanged: (values) {
                      setSheetState(() => current = values);
                    },
                  ),
                  const SizedBox(height: 8),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF9C0864),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: () => Navigator.pop(context, current),
                      child: const Text(
                        'Apply',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );

    if (result != null) {
      setState(() => _heightRange = result);
    }
  }

  // ── Generic multi-select picker (Religion / Community / Mother Tongue) ──
  Future<void> _openMultiSelectPicker({
    required String title,
    required List<String> options,
    required Set<String> currentSelection,
    required ValueChanged<Set<String>> onApply,
  }) async {
    Set<String> tempSelection = {...currentSelection};

    final result = await showModalBottomSheet<Set<String>>(
      context: context,
      backgroundColor: Colors.white,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setSheetState) {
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
                  const SizedBox(height: 4),
                  Text(
                    tempSelection.isEmpty
                        ? 'Open to all'
                        : '${tempSelection.length} selected',
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF9C0864),
                    ),
                  ),
                  const SizedBox(height: 8),
                  CheckboxListTile(
                    contentPadding: EdgeInsets.zero,
                    controlAffinity: ListTileControlAffinity.leading,
                    activeColor: const Color(0xFF9C0864),
                    title: const Text(
                      'Open to all',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                      ),
                    ),
                    value: tempSelection.isEmpty,
                    onChanged: (checked) {
                      if (checked == true) {
                        setSheetState(() => tempSelection.clear());
                      }
                    },
                  ),
                  const Divider(height: 1),
                  ConstrainedBox(
                    constraints: BoxConstraints(
                      maxHeight: MediaQuery.of(context).size.height * 0.35,
                    ),
                    child: ListView(
                      shrinkWrap: true,
                      children: options.map((option) {
                        return CheckboxListTile(
                          contentPadding: EdgeInsets.zero,
                          controlAffinity: ListTileControlAffinity.leading,
                          activeColor: const Color(0xFF9C0864),
                          title: Text(
                            option,
                            style: const TextStyle(fontSize: 14),
                          ),
                          value: tempSelection.contains(option),
                          onChanged: (checked) {
                            setSheetState(() {
                              if (checked == true) {
                                tempSelection.add(option);
                              } else {
                                tempSelection.remove(option);
                              }
                            });
                          },
                        );
                      }).toList(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF9C0864),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: () => Navigator.pop(context, tempSelection),
                      child: const Text(
                        'Apply',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );

    if (result != null) {
      onApply(result);
    }
  }

  // ── Row value formatters ────────────────────────────────────────────
  String get _ageValueText {
    if (_ageRange == null) return '-';
    return '${_ageRange!.start.round()} - ${_ageRange!.end.round()} yrs';
  }

  String get _heightValueText {
    if (_heightRange == null) return '-';
    return '${_cmToFeetInches(_heightRange!.start)} - ${_cmToFeetInches(_heightRange!.end)}';
  }

  String get _religionValueText =>
      _selectedReligion.isEmpty ? 'Open to all' : _selectedReligion.join(', ');

  String get _communityValueText => _selectedCommunity.isEmpty
      ? 'Open to all'
      : _selectedCommunity.join(', ');

  String get _motherTongueValueText => _selectedMotherTongue.isEmpty
      ? 'Open to all'
      : _selectedMotherTongue.join(', ');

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

                      // ── Title row: back + "Contact Filters" (underlined) + Edit ──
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
                                        'Contact Filters',
                                        style: TextStyle(
                                          fontSize: 17,
                                          fontWeight: FontWeight.w800,
                                          color: Color(0xFF9C0864),
                                        ),
                                      ),
                                    ),
                                  ),
                                  // ── ADDED: live active-filter count badge
                                  if (_activeFilterCount > 0) ...[
                                    const SizedBox(width: 8),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 7,
                                        vertical: 2,
                                      ),
                                      decoration: BoxDecoration(
                                        gradient: const LinearGradient(
                                          colors: [
                                            Color(0xFF3E0528),
                                            Color(0xFF9C0864),
                                          ],
                                        ),
                                        borderRadius:
                                            BorderRadius.circular(20),
                                      ),
                                      child: Text(
                                        '$_activeFilterCount',
                                        style: const TextStyle(
                                          fontSize: 10.5,
                                          fontWeight: FontWeight.w800,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ),
                                  ],
                                ],
                              ),
                            ),
                            // ── ADDED: animated Edit/Done pill button ──
                            GestureDetector(
                              onTap: _onEditOrDone,
                              behavior: HitTestBehavior.opaque,
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 250),
                                curve: Curves.easeOut,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 14,
                                  vertical: 7,
                                ),
                                decoration: BoxDecoration(
                                  gradient: _isEditing
                                      ? const LinearGradient(
                                          colors: [
                                            Color(0xFF3E0528),
                                            Color(0xFF9C0864),
                                          ],
                                        )
                                      : null,
                                  color: _isEditing
                                      ? null
                                      : const Color(0xFF9C0864)
                                          .withOpacity(0.08),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: AnimatedSwitcher(
                                  duration:
                                      const Duration(milliseconds: 200),
                                  child: Row(
                                    key: ValueKey(_isEditing),
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(
                                        _isEditing
                                            ? Icons.check_rounded
                                            : Icons.tune_rounded,
                                        size: 14,
                                        color: _isEditing
                                            ? Colors.white
                                            : const Color(0xFF9C0864),
                                      ),
                                      const SizedBox(width: 5),
                                      Text(
                                        _isEditing ? 'Done' : 'Edit',
                                        style: TextStyle(
                                          fontSize: 13,
                                          fontWeight: FontWeight.w700,
                                          color: _isEditing
                                              ? Colors.white
                                              : const Color(0xFF9C0864),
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

                      // ── ADDED: helper strip — mode hint + reset action ──
                      Padding(
                        padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                        child: Row(
                          children: [
                            Icon(
                              _isEditing
                                  ? Icons.touch_app_rounded
                                  : Icons.info_outline_rounded,
                              size: 13,
                              color: const Color(0xFF9A9A9A),
                            ),
                            const SizedBox(width: 5),
                            Expanded(
                              child: Text(
                                _isEditing
                                    ? 'Tap any filter below to change it'
                                    : 'Tap Edit to customize your matches',
                                style: const TextStyle(
                                  fontSize: 11.5,
                                  fontWeight: FontWeight.w500,
                                  color: Color(0xFF9A9A9A),
                                ),
                              ),
                            ),
                            if (_isEditing && _activeFilterCount > 0)
                              GestureDetector(
                                onTap: _onResetAll,
                                behavior: HitTestBehavior.opaque,
                                child: const Text(
                                  'Reset all',
                                  style: TextStyle(
                                    fontSize: 11.5,
                                    fontWeight: FontWeight.w700,
                                    color: Color(0xFF9C0864),
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),

                      // ── Filter list ───────────────────────────────────
                      _FilterRow(
                        label: 'Age',
                        value: _ageValueText,
                        icon: Icons.cake_outlined,
                        isEditing: _isEditing,
                        onTap: () => _guardedTap(_openAgePicker),
                      ),
                      _FilterRow(
                        label: 'Height',
                        value: _heightValueText,
                        icon: Icons.height_rounded,
                        isEditing: _isEditing,
                        onTap: () => _guardedTap(_openHeightPicker),
                      ),
                      _FilterRow(
                        label: 'Religion',
                        value: _religionValueText,
                        icon: Icons.diversity_3_rounded,
                        isEditing: _isEditing,
                        chips: _selectedReligion.toList(),
                        onTap: () => _guardedTap(() {
                          _openMultiSelectPicker(
                            title: 'Religion',
                            options: _religionOptions,
                            currentSelection: _selectedReligion,
                            onApply: (result) {
                              setState(() => _selectedReligion = result);
                            },
                          );
                        }),
                      ),
                      _FilterRow(
                        label: 'Community',
                        value: _communityValueText,
                        icon: Icons.groups_2_rounded,
                        isEditing: _isEditing,
                        chips: _selectedCommunity.toList(),
                        onTap: () => _guardedTap(() {
                          _openMultiSelectPicker(
                            title: 'Community',
                            options: _communityOptions,
                            currentSelection: _selectedCommunity,
                            onApply: (result) {
                              setState(() => _selectedCommunity = result);
                            },
                          );
                        }),
                      ),
                      _FilterRow(
                        label: 'Mother Tongue',
                        value: _motherTongueValueText,
                        icon: Icons.translate_rounded,
                        isEditing: _isEditing,
                        chips: _selectedMotherTongue.toList(),
                        onTap: () => _guardedTap(() {
                          _openMultiSelectPicker(
                            title: 'Mother Tongue',
                            options: _motherTongueOptions,
                            currentSelection: _selectedMotherTongue,
                            onApply: (result) {
                              setState(() => _selectedMotherTongue = result);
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

// ── Single filter row — card style, icon, chip tags, tap ripple ───────────
class _FilterRow extends StatelessWidget {
  final String label;
  final String value;
  final VoidCallback onTap;
  final bool showDivider;
  // ── ADDED: icon per filter + editing state + optional chip tags ────────
  final IconData icon;
  final bool isEditing;
  final List<String>? chips;

  const _FilterRow({
    required this.label,
    required this.value,
    required this.onTap,
    required this.icon,
    required this.isEditing,
    this.chips,
    this.showDivider = true,
  });

  bool get _isActive => value != '-' && value != 'Open to all';

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 10),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(14),
          splashColor: const Color(0xFF9C0864).withOpacity(0.06),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
            decoration: BoxDecoration(
              color: _isActive
                  ? const Color(0xFF9C0864).withOpacity(0.045)
                  : const Color(0xFFF8F8FA),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: _isActive
                    ? const Color(0xFF9C0864).withOpacity(0.25)
                    : Colors.transparent,
                width: 1.1,
              ),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  width: 34,
                  height: 34,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: _isActive
                        ? const LinearGradient(
                            colors: [
                              Color(0xFF3E0528),
                              Color(0xFF9C0864),
                            ],
                          )
                        : null,
                    color: _isActive ? null : Colors.white,
                    border: _isActive
                        ? null
                        : Border.all(color: const Color(0xFFE4E4E8)),
                  ),
                  alignment: Alignment.center,
                  child: Icon(
                    icon,
                    size: 17,
                    color: _isActive ? Colors.white : const Color(0xFF9C0864),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        label,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF2B2B2B),
                        ),
                      ),
                      const SizedBox(height: 4),
                      // ── ADDED: chip tags for multi-select filters ──────
                      if (chips != null && chips!.isNotEmpty)
                        Wrap(
                          spacing: 6,
                          runSpacing: 6,
                          children: [
                            ...chips!.take(3).map(
                                  (c) => Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 8,
                                      vertical: 3,
                                    ),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFF9C0864)
                                          .withOpacity(0.1),
                                      borderRadius:
                                          BorderRadius.circular(20),
                                    ),
                                    child: Text(
                                      c,
                                      style: const TextStyle(
                                        fontSize: 11,
                                        fontWeight: FontWeight.w700,
                                        color: Color(0xFF9C0864),
                                      ),
                                    ),
                                  ),
                                ),
                            if (chips!.length > 3)
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 3,
                                ),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFEDEDED),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Text(
                                  '+${chips!.length - 3} more',
                                  style: const TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w700,
                                    color: Color(0xFF6A6A6A),
                                  ),
                                ),
                              ),
                          ],
                        )
                      else
                        Text(
                          value,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w600,
                            color: _isActive
                                ? const Color(0xFF9C0864)
                                : const Color(0xFF9A9A9A),
                          ),
                        ),
                    ],
                  ),
                ),
                const SizedBox(width: 6),
                Icon(
                  isEditing
                      ? Icons.chevron_right_rounded
                      : Icons.lock_outline_rounded,
                  size: isEditing ? 20 : 14,
                  color: isEditing
                      ? const Color(0xFF9C0864)
                      : const Color(0xFFC9C9C9),
                ),
              ],
            ),
          ),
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