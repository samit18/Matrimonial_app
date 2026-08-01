import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

// ============================================================================
// BasicInfoScreen — exact pixel copy of the design screenshot
// Sections: Top nav (X close + "My Profile" + blue underline), Profile card
//           (avatar + edit badge + name + Member ID), "Renew Plan" gradient
//           button, Tabs (About Myself / Partner Preferences), back arrow +
//           "Edit Basic Information" heading, form card (Age, Height range
//           slider, Marital Status, Religion, Community, Mother Tongue),
//           Submit + Cancel action buttons.
// ============================================================================

class BasicInfoScreen extends StatefulWidget {
  const BasicInfoScreen({super.key});

  @override
  State<BasicInfoScreen> createState() => _BasicInfoScreenState();
}

class _BasicInfoScreenState extends State<BasicInfoScreen> {
  // ── Profile data — dynamic, replace with real API data later. ──────────
  final String _name = 'GLAD REBECCA S M';
  final String _memberId = '12334';

  // ── Tabs — dynamic list so adding/removing a tab only means editing
  //    this list. Index 1 ("Partner Preferences") matches the screenshot's
  //    selected state. ──────────────────────────────────────────────────
  final List<String> _tabs = ['About Myself', 'Partner Preferences'];
  int _selectedTabIndex = 1;

  // ── Text field controllers — dynamic, driven by a list. Each entry
  //    defines its own label + controller so adding/removing a field only
  //    means editing this list. ────────────────────────────────────────
  final Map<String, TextEditingController> _controllers = {
    'Age': TextEditingController(),
    'Marital Status': TextEditingController(),
    'Religion': TextEditingController(),
    'Community': TextEditingController(),
    'Mother Tongue': TextEditingController(),
  };

  late final List<String> _fieldOrderAfterHeight = [
    'Marital Status',
    'Religion',
    'Community',
    'Mother Tongue',
  ];

  // ── Height range — stored in total inches (4'5" = 53in, 7'0" = 84in).
  //    Current selection matches the screenshot: 4'5" – 5'5". ────────────
  static const double _heightMin = 53; // 4'5"
  static const double _heightMax = 84; // 7'0"
  RangeValues _heightRange = const RangeValues(53, 65); // 4'5" – 5'5"

  String _formatHeight(double totalInches) {
    final int feet = totalInches ~/ 12;
    final int inches = (totalInches % 12).round();
    return "$feet'$inches\"";
  }

  @override
  void dispose() {
    for (final controller in _controllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  // ── Handlers ─────────────────────────────────────────────────────────
  void _onClose() {
    Navigator.pop(context);
  }

  void _onBack() {
    Navigator.pop(context);
  }

  void _onRenewPlan() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Renew Plan tapped'),
        backgroundColor: Color(0xFF3E0528),
      ),
    );
  }

  void _onTabSelected(int index) {
    setState(() {
      _selectedTabIndex = index;
    });
  }

  void _onHeightChanged(RangeValues values) {
    setState(() {
      _heightRange = values;
    });
  }

  void _onSubmit() {
    final Map<String, String> formData = {
      for (final entry in _controllers.entries) entry.key: entry.value.text,
      'Height':
          '${_formatHeight(_heightRange.start)} - ${_formatHeight(_heightRange.end)}',
    };

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Submitted: ${formData.values.join(', ')}'),
        backgroundColor: const Color(0xFF3E0528),
      ),
    );
    // TODO: send formData to backend / API.
  }

  void _onCancel() {
    Navigator.pop(context);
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
              // ── Top nav: X close + "My Profile" + blue underline ────
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: _onClose,
                      child: const Icon(
                        Icons.close,
                        color: Color(0xFF2B2B2B),
                        size: 22,
                      ),
                    ),
                    const SizedBox(width: 14),
                    const Text(
                      'My Profile',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF2B2B2B),
                      ),
                    ),
                  ],
                ),
              ),
              Container(height: 2, color: const Color(0xFF2F6FE4)),

              // ── Scrollable body ──────────────────────────────────────
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // ── Profile row: avatar + name + Member ID ──────
                      Row(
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
                                  color: Color(0xFFF6C6D9),
                                ),
                                child: const Icon(
                                  Icons.person,
                                  color: Color(0xFFE0699A),
                                  size: 36,
                                ),
                              ),
                              Positioned(
                                right: -2,
                                bottom: -2,
                                child: Container(
                                  width: 22,
                                  height: 22,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: const Color(0xFF2F6FE4),
                                    border: Border.all(
                                      color: Colors.white,
                                      width: 2,
                                    ),
                                  ),
                                  child: const Icon(
                                    Icons.add,
                                    color: Colors.white,
                                    size: 14,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  _name,
                                  style: const TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w800,
                                    color: Color(0xFF2B2B2B),
                                    letterSpacing: 0.2,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  'Member ID : $_memberId',
                                  style: const TextStyle(
                                    fontSize: 12.5,
                                    color: Color(0xFF8A8A8A),
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),

                      // ── Renew Plan gradient button ──────────────────
                      GestureDetector(
                        onTap: _onRenewPlan,
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [Color(0xFF4A1830), Color(0xFF9C0864)],
                              begin: Alignment.centerLeft,
                              end: Alignment.centerRight,
                            ),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: const Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.account_balance_wallet_rounded,
                                color: Colors.white,
                                size: 18,
                              ),
                              SizedBox(width: 8),
                              Text(
                                'Renew Plan',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 18),

                      // ── Tabs: About Myself / Partner Preferences ────
                      Row(
                        children: List.generate(_tabs.length, (index) {
                          final bool isSelected = index == _selectedTabIndex;
                          return Expanded(
                            child: GestureDetector(
                              onTap: () => _onTabSelected(index),
                              child: Container(
                                margin: const EdgeInsets.symmetric(
                                  horizontal: 3,
                                ),
                                padding:
                                    const EdgeInsets.symmetric(vertical: 12),
                                decoration: BoxDecoration(
                                  color: isSelected
                                      ? const Color(0xFF9C0864)
                                      : Colors.white,
                                  borderRadius: BorderRadius.circular(24),
                                  border: Border.all(
                                    color: isSelected
                                        ? const Color(0xFF9C0864)
                                        : const Color(0xFFEDEDED),
                                  ),
                                ),
                                alignment: Alignment.center,
                                child: Text(
                                  _tabs[index],
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w700,
                                    color: isSelected
                                        ? Colors.white
                                        : const Color(0xFF2B2B2B),
                                  ),
                                ),
                              ),
                            ),
                          );
                        }),
                      ),
                      const SizedBox(height: 4),
                      Container(height: 1, color: const Color(0xFFEDEDED)),
                      const SizedBox(height: 18),

                      // ── Back arrow + "Edit Basic Information" ───────
                      Row(
                        children: [
                          GestureDetector(
                            onTap: _onBack,
                            child: const Icon(
                              Icons.arrow_back,
                              color: Color(0xFF2B2B2B),
                              size: 20,
                            ),
                          ),
                          const SizedBox(width: 10),
                          const Text(
                            'Edit Basic Information',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w800,
                              color: Color(0xFF2B2B2B),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),

                      // ── Form card ────────────────────────────────────
                      Container(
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
                            // Age
                            _FormFieldRow(
                              label: 'Age',
                              controller: _controllers['Age']!,
                              keyboardType: TextInputType.number,
                            ),
                            const SizedBox(height: 20),

                            // Height — range slider
                            _HeightRangeRow(
                              range: _heightRange,
                              min: _heightMin,
                              max: _heightMax,
                              onChanged: _onHeightChanged,
                              formatHeight: _formatHeight,
                            ),
                            const SizedBox(height: 20),

                            // Remaining dynamic text fields
                            for (final label in _fieldOrderAfterHeight) ...[
                              _FormFieldRow(
                                label: label,
                                controller: _controllers[label]!,
                              ),
                              if (label != _fieldOrderAfterHeight.last)
                                const SizedBox(height: 20),
                            ],
                          ],
                        ),
                      ),
                      const SizedBox(height: 20),

                      // ── Submit + Cancel buttons ─────────────────────
                      Row(
                        children: [
                          Expanded(
                            child: SizedBox(
                              height: 46,
                              child: ElevatedButton(
                                onPressed: _onSubmit,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFF3FA34D),
                                  foregroundColor: Colors.white,
                                  elevation: 0,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                                child: const Text(
                                  'Submit',
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: SizedBox(
                              height: 46,
                              child: ElevatedButton(
                                onPressed: _onCancel,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFFF07C33),
                                  foregroundColor: Colors.white,
                                  elevation: 0,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                                child: const Text(
                                  'Cancel',
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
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
}

// ── Single form row: label on the left, compact input box on the right ────
class _FormFieldRow extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final TextInputType? keyboardType;

  const _FormFieldRow({
    required this.label,
    required this.controller,
    this.keyboardType,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          flex: 5,
          child: Text(
            label,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: Color(0xFF2B2B2B),
            ),
          ),
        ),
        Expanded(
          flex: 5,
          child: SizedBox(
            height: 38,
            child: TextField(
              controller: controller,
              keyboardType: keyboardType,
              style: const TextStyle(fontSize: 13),
              decoration: InputDecoration(
                isDense: true,
                filled: true,
                fillColor: const Color(0xFFF0F0F3),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide.none,
                ),
              ),
            )
          ),
        ),
      ],
    );
  }
}

// ── Height row: label on the left, dual-thumb range slider on the right ───
class _HeightRangeRow extends StatelessWidget {
  final RangeValues range;
  final double min;
  final double max;
  final ValueChanged<RangeValues> onChanged;
  final String Function(double) formatHeight;

  const _HeightRangeRow({
    required this.range,
    required this.min,
    required this.max,
    required this.onChanged,
    required this.formatHeight,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        const Expanded(
          flex: 5,
          child: Text(
            'Height',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: Color(0xFF2B2B2B),
            ),
          ),
        ),
        Expanded(
          flex: 5,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SliderTheme(
                data: SliderTheme.of(context).copyWith(
                  activeTrackColor: const Color(0xFF2F6FE4),
                  inactiveTrackColor: const Color(0xFFE3E3E8),
                  thumbColor: const Color(0xFF2F6FE4),
                  overlayColor: const Color(0x1A2F6FE4),
                  trackHeight: 3,
                  rangeThumbShape: const RoundRangeSliderThumbShape(
                    enabledThumbRadius: 6,
                  ),
                  valueIndicatorColor: const Color(0xFF2F6FE4),
                  rangeValueIndicatorShape:
                      const PaddleRangeSliderValueIndicatorShape(),
                  valueIndicatorTextStyle: const TextStyle(
                    color: Colors.white,
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                child: RangeSlider(
                  min: min,
                  max: max,
                  values: range,
                  labels: RangeLabels(
                    formatHeight(range.start),
                    formatHeight(range.end),
                  ),
                  onChanged: onChanged,
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      formatHeight(min),
                      style: const TextStyle(
                        fontSize: 11,
                        color: Color(0xFF8A8A8A),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Text(
                      formatHeight(max),
                      style: const TextStyle(
                        fontSize: 11,
                        color: Color(0xFF8A8A8A),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}