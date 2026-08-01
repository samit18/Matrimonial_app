import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'basic_info.dart'; // 👈 updated import

// ============================================================================
// LifestyleScreen — exact pixel copy of the design screenshot
// Sections: Header (back arrow + "Basic & Lifestyle" title), form card with
//           dynamic text fields (Profile Created for, Gender, Height, Blood
//           Group, Date of Birth, Marital Status), Disability checkbox group
//           (None / Physical), Submit + Cancel action buttons.
// ============================================================================

class LifestyleScreen extends StatefulWidget {
  const LifestyleScreen({super.key});

  @override
  State<LifestyleScreen> createState() => _LifestyleScreenState();
}

class _LifestyleScreenState extends State<LifestyleScreen> {
  final Map<String, TextEditingController> _controllers = {
    'Profile Created for': TextEditingController(),
    'Gender': TextEditingController(),
    'Height': TextEditingController(),
    'Blood Group': TextEditingController(),
    'Date of Birth': TextEditingController(),
    'Marital Status': TextEditingController(),
  };

  late final List<String> _fieldOrder = [
    'Profile Created for',
    'Gender',
    'Height',
  ];

  late final List<String> _fieldOrderAfterDisability = [
    'Blood Group',
    'Date of Birth',
    'Marital Status',
  ];

  final Map<String, bool> _disabilityOptions = {
    'None': false,
    'Physical': false,
  };

  @override
  void dispose() {
    for (final controller in _controllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  void _onBack() {
    Navigator.pop(context);
  }

  void _onDisabilityToggle(String option, bool? value) {
    setState(() {
      _disabilityOptions[option] = value ?? false;
    });
  }

  void _onSubmit() {
    final Map<String, String> formData = {
      for (final entry in _controllers.entries) entry.key: entry.value.text,
      'Disability': _disabilityOptions.entries
          .where((e) => e.value)
          .map((e) => e.key)
          .join(', '),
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

  // 👇 Navigates directly to basic_info.dart
  void _onEditInfo() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const BasicInfoScreen()),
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
                      'Basic & Lifestyle',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF2B2B2B),
                      ),
                    ),
                  ],
                ),
              ),

              // ── Attractive "Edit Info" gradient button ──────────────
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                child: GestureDetector(
                  onTap: _onEditInfo,
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF4A1830), Color(0xFF9C0864)],
                        begin: Alignment.centerLeft,
                        end: Alignment.centerRight,
                      ),
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFF9C0864).withOpacity(0.35),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.edit, color: Colors.white, size: 18),
                        SizedBox(width: 8),
                        Text(
                          'Edit Your Info',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 0.3,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              // ── Scrollable form ──────────────────────────────────────
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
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
                            for (final label in _fieldOrder) ...[
                              _FormFieldRow(
                                label: label,
                                controller: _controllers[label]!,
                              ),
                              const SizedBox(height: 16),
                            ],

                            _DisabilityFieldRow(
                              options: _disabilityOptions,
                              onToggle: _onDisabilityToggle,
                            ),
                            const SizedBox(height: 16),

                            for (final label
                                in _fieldOrderAfterDisability) ...[
                              _FormFieldRow(
                                label: label,
                                controller: _controllers[label]!,
                              ),
                              if (label !=
                                  _fieldOrderAfterDisability.last)
                                const SizedBox(height: 16),
                            ],
                          ],
                        ),
                      ),
                      const SizedBox(height: 20),

                      Row(
                        children: [
                          Expanded(
                            child: SizedBox(
                              height: 46,
                              child: ElevatedButton(
                                onPressed: _onSubmit,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor:
                                      const Color(0xFF3FA34D),
                                  foregroundColor: Colors.white,
                                  elevation: 0,
                                  shape: RoundedRectangleBorder(
                                    borderRadius:
                                        BorderRadius.circular(10),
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
                                  backgroundColor:
                                      const Color(0xFFF07C33),
                                  foregroundColor: Colors.white,
                                  elevation: 0,
                                  shape: RoundedRectangleBorder(
                                    borderRadius:
                                        BorderRadius.circular(10),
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

  const _FormFieldRow({required this.label, required this.controller});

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
            ),
          ),
        ),
      ],
    );
  }
}

// ── Disability row: label on the left, checkbox options on the right ──────
class _DisabilityFieldRow extends StatelessWidget {
  final Map<String, bool> options;
  final void Function(String option, bool? value) onToggle;

  const _DisabilityFieldRow({
    required this.options,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Expanded(
          flex: 5,
          child: Padding(
            padding: EdgeInsets.only(top: 8),
            child: Text(
              'Disability',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: Color(0xFF2B2B2B),
              ),
            ),
          ),
        ),
        Expanded(
          flex: 5,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: options.keys.map((option) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 2),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox(
                      width: 20,
                      height: 20,
                      child: Checkbox(
                        value: options[option],
                        onChanged: (value) => onToggle(option, value),
                        activeColor: const Color(0xFF9C0864),
                        materialTapTargetSize:
                            MaterialTapTargetSize.shrinkWrap,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(3),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      option,
                      style: const TextStyle(
                        fontSize: 12.5,
                        color: Color(0xFF2B2B2B),
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}