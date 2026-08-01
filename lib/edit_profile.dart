import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

// ============================================================================
// EditProfileScreen — exact pixel copy of the design screenshot
// Sections: Header (close + title), Profile row (avatar + name + member id),
//           Renew Plan button, About Myself / Partner Preferences tab
//           switcher, "Edit Basic Information" back-row, editable form card
//           (Profile Created for, Gender, Height, Disability, Blood Group,
//           Date of Birth, Marital Status), Submit / Cancel buttons
// ============================================================================

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  // ── Profile header data (replace with real user data later) ────────────
  final String _name = 'GLAD REBECCA S M';
  final String _memberId = '12334';

  final _formKey = GlobalKey<FormState>();

  // ── Form controllers — pre-filled with existing basic details
  //    (replace with real API data later) ────────────────────────────────
  late final TextEditingController _profileCreatedForController;
  late final TextEditingController _genderController;
  late final TextEditingController _heightController;
  late final TextEditingController _bloodGroupController;
  late final TextEditingController _dobController;
  late final TextEditingController _maritalStatusController;

  bool _isDisabilityNone = true;
  bool _isDisabilityPhysical = false;

  @override
  void initState() {
    super.initState();
    _profileCreatedForController = TextEditingController(text: 'Parent');
    _genderController = TextEditingController(text: 'Female');
    _heightController = TextEditingController(text: '157 cms.');
    _bloodGroupController = TextEditingController(text: 'A+');
    _dobController = TextEditingController(text: '1994-11-08');
    _maritalStatusController = TextEditingController(text: 'Never Married');
  }

  @override
  void dispose() {
    _profileCreatedForController.dispose();
    _genderController.dispose();
    _heightController.dispose();
    _bloodGroupController.dispose();
    _dobController.dispose();
    _maritalStatusController.dispose();
    super.dispose();
  }

  // ── Button handlers ──────────────────────────────────────────────────
  void _onClose() {
    Navigator.pop(context);
  }

  void _onBack() {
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

  void _onDisabilityNoneTap() {
    setState(() {
      _isDisabilityNone = true;
      _isDisabilityPhysical = false;
    });
  }

  void _onDisabilityPhysicalTap() {
    setState(() {
      _isDisabilityNone = false;
      _isDisabilityPhysical = true;
    });
  }

  // Functional date picker for Date of Birth field.
  Future<void> _onDobTap() async {
    final pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime(1994, 11, 8),
      firstDate: DateTime(1950),
      lastDate: DateTime.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(primary: Color(0xFF9C0864)),
          ),
          child: child!,
        );
      },
    );
    if (pickedDate != null) {
      final formatted =
          '${pickedDate.year.toString().padLeft(4, '0')}-${pickedDate.month.toString().padLeft(2, '0')}-${pickedDate.day.toString().padLeft(2, '0')}';
      setState(() => _dobController.text = formatted);
    }
  }

  // Submits the form and returns the updated data to the previous screen.
  void _onSubmit() {
    if (_formKey.currentState?.validate() ?? false) {
      final updatedData = {
        'profileCreatedFor': _profileCreatedForController.text,
        'gender': _genderController.text,
        'height': _heightController.text,
        'disability': _isDisabilityNone ? 'None' : 'Physical',
        'bloodGroup': _bloodGroupController.text,
        'dateOfBirth': _dobController.text,
        'maritalStatus': _maritalStatusController.text,
      };
      // TODO: send updatedData to backend API
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Profile updated successfully!'),
          backgroundColor: Color(0xFF3E0528),
        ),
      );
      Navigator.pop(context, updatedData);
    }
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
                          onNavigateBackToProfile: () => Navigator.pop(context),
                        ),
                      ),
                      const SizedBox(height: 18),

                      // ── Back + "Edit Basic Information" heading ─────
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Row(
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
                                fontSize: 15,
                                fontWeight: FontWeight.w800,
                                color: Color(0xFF2B2B2B),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 14),

                      // ── Form card ────────────────────────────────────
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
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
                          child: Form(
                            key: _formKey,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _FieldRow(
                                  label: 'Profile Created for',
                                  controller: _profileCreatedForController,
                                ),
                                const SizedBox(height: 16),
                                _FieldRow(
                                  label: 'Gender',
                                  controller: _genderController,
                                ),
                                const SizedBox(height: 16),
                                _FieldRow(
                                  label: 'Height',
                                  controller: _heightController,
                                ),
                                const SizedBox(height: 16),
                                _DisabilityRow(
                                  isNoneSelected: _isDisabilityNone,
                                  isPhysicalSelected: _isDisabilityPhysical,
                                  onNoneTap: _onDisabilityNoneTap,
                                  onPhysicalTap: _onDisabilityPhysicalTap,
                                ),
                                const SizedBox(height: 16),
                                _FieldRow(
                                  label: 'Blood Group',
                                  controller: _bloodGroupController,
                                ),
                                const SizedBox(height: 16),
                                _FieldRow(
                                  label: 'Date of Birth',
                                  controller: _dobController,
                                  readOnly: true,
                                  onTap: _onDobTap,
                                ),
                                const SizedBox(height: 16),
                                _FieldRow(
                                  label: 'Marital Status',
                                  controller: _maritalStatusController,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),

                      // ── Submit / Cancel buttons ──────────────────────
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Row(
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
                                      fontSize: 14.5,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: SizedBox(
                                height: 46,
                                child: ElevatedButton(
                                  onPressed: _onCancel,
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor:
                                        const Color(0xFFFF7A3D),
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
                                      fontSize: 14.5,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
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

// ── Tab switcher widget (About Myself / Partner Preferences) ──────────────
// Matches the look of the tab switcher on MyProfileScreen. Tapping
// "Partner Preferences" here navigates back to MyProfileScreen since this
// edit form belongs under the "About Myself" context.
class _TabSwitcher extends StatelessWidget {
  final VoidCallback onNavigateBackToProfile;

  const _TabSwitcher({required this.onNavigateBackToProfile});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 48,
      child: Stack(
        children: [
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
                    onTap: onNavigateBackToProfile,
                    behavior: HitTestBehavior.opaque,
                    child: const Center(
                      child: Text(
                        'Partner Preferences',
                        style: TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF666666),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            left: 0,
            top: 0,
            bottom: 0,
            child: GestureDetector(
              onTap: onNavigateBackToProfile,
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

// ── Reusable label + text field row used across the form ──────────────────
class _FieldRow extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final bool readOnly;
  final VoidCallback? onTap;

  const _FieldRow({
    required this.label,
    required this.controller,
    this.readOnly = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SizedBox(
          width: 130,
          child: Text(
            label,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: Color(0xFF2B2B2B),
            ),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: TextFormField(
            controller: controller,
            readOnly: readOnly,
            onTap: onTap,
            style: const TextStyle(fontSize: 13, color: Color(0xFF2B2B2B)),
            decoration: InputDecoration(
              isDense: true,
              filled: true,
              fillColor: const Color(0xFFF1F1F5),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 12,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

// ── Disability row: label + "None" / "Physical" checkboxes ────────────────
// Mutually exclusive selection (checking one unchecks the other).
class _DisabilityRow extends StatelessWidget {
  final bool isNoneSelected;
  final bool isPhysicalSelected;
  final VoidCallback onNoneTap;
  final VoidCallback onPhysicalTap;

  const _DisabilityRow({
    required this.isNoneSelected,
    required this.isPhysicalSelected,
    required this.onNoneTap,
    required this.onPhysicalTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(
          width: 130,
          child: Text(
            'Disability',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: Color(0xFF2B2B2B),
            ),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _CheckboxOption(
                label: 'None',
                isSelected: isNoneSelected,
                onTap: onNoneTap,
              ),
              const SizedBox(height: 4),
              _CheckboxOption(
                label: 'Physical',
                isSelected: isPhysicalSelected,
                onTap: onPhysicalTap,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// ── Single checkbox + label option ─────────────────────────────────────────
class _CheckboxOption extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _CheckboxOption({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            width: 20,
            height: 20,
            child: Checkbox(
              value: isSelected,
              onChanged: (_) => onTap(),
              activeColor: const Color(0xFF9C0864),
              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
              visualDensity: VisualDensity.compact,
            ),
          ),
          const SizedBox(width: 6),
          Text(
            label,
            style: const TextStyle(fontSize: 13, color: Color(0xFF2B2B2B)),
          ),
        ],
      ),
    );
  }
}