import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'contact_filter.dart'; // <-- ADDED: import for Contact Filter screen
import 'Privacy_option.dart'; // <-- ADDED: import for Privacy Option screen

// ============================================================================
// AccountSettingScreen — exact pixel copy of the design screenshot
// Sections: Top header (menu, logo, title, premium, notification),
//           Account row (back arrow + "Account" + "Edit"/"Save" toggle),
//           Email field, Password field (with show/hide),
//           Contact Filter button,
//           Privacy Options button,
//           Bottom navigation bar
// ============================================================================

class AccountSettingScreen extends StatefulWidget {
  const AccountSettingScreen({super.key});

  @override
  State<AccountSettingScreen> createState() => _AccountSettingScreenState();
}

class _AccountSettingScreenState extends State<AccountSettingScreen> {
  // Bottom nav — Settings tab is selected since we're on Account Settings.
  int _selectedNavIndex = 4;

  bool _isEditing = false;
  bool _obscurePassword = true;

  final TextEditingController _emailController =
      TextEditingController(text: 'glad.rebecca@gmail.com');
  final TextEditingController _passwordController =
      TextEditingController(text: 'password123');

  // ── ADDED: live-validation state, drives dynamic UI feedback ───────────
  bool _emailTouched = false;
  bool _passwordTouched = false;

  @override
  void initState() {
    super.initState();
    // Rebuild on every keystroke so email/password indicators stay dynamic.
    _emailController.addListener(_onFieldChanged);
    _passwordController.addListener(_onFieldChanged);
  }

  void _onFieldChanged() {
    setState(() {});
  }

  @override
  void dispose() {
    _emailController.removeListener(_onFieldChanged);
    _passwordController.removeListener(_onFieldChanged);
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  // ── ADDED: dynamic derived values (no hardcoded/dummy text) ────────────
  bool get _isEmailValid {
    final email = _emailController.text.trim();
    return email.contains('@') &&
        email.contains('.') &&
        email.indexOf('@') > 0 &&
        email.indexOf('@') < email.lastIndexOf('.');
  }

  double get _passwordStrength {
    final pass = _passwordController.text;
    if (pass.isEmpty) return 0;
    double score = 0;
    if (pass.length >= 6) score += 0.34;
    if (pass.length >= 10) score += 0.16;
    if (RegExp(r'[0-9]').hasMatch(pass)) score += 0.25;
    if (RegExp(r'[A-Z]').hasMatch(pass) || RegExp(r'[!@#\$%^&*]').hasMatch(pass)) {
      score += 0.25;
    }
    return score.clamp(0, 1);
  }

  String get _passwordStrengthLabel {
    final s = _passwordStrength;
    if (s == 0) return '';
    if (s < 0.4) return 'Weak';
    if (s < 0.75) return 'Medium';
    return 'Strong';
  }

  Color get _passwordStrengthColor {
    final s = _passwordStrength;
    if (s < 0.4) return const Color(0xFFD64545);
    if (s < 0.75) return const Color(0xFFCB8A1E);
    return const Color(0xFF2E9E5B);
  }

  String get _initials {
    final email = _emailController.text.trim();
    if (email.isEmpty) return '?';
    final namePart = email.split('@').first;
    final parts = namePart.split(RegExp(r'[._]'));
    if (parts.length >= 2 && parts[0].isNotEmpty && parts[1].isNotEmpty) {
      return (parts[0][0] + parts[1][0]).toUpperCase();
    }
    return namePart.substring(0, namePart.length >= 2 ? 2 : 1).toUpperCase();
  }

  // ── Button handlers ───────────────────────────────────────────────────
  void _onBack() {
    if (Navigator.canPop(context)) {
      Navigator.pop(context);
    } else {
      Navigator.pushReplacementNamed(context, '/dashboard');
    }
  }

  void _onEditOrSave() {
    if (_isEditing) {
      // Currently editing -> validate and save.
      setState(() {
        _emailTouched = true;
        _passwordTouched = true;
      });

      final email = _emailController.text.trim();
      final password = _passwordController.text.trim();

      if (!_isEmailValid) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Please enter a valid email address'),
            backgroundColor: Color(0xFF9C0864),
          ),
        );
        return;
      }

      if (password.isEmpty || password.length < 6) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Password must be at least 6 characters'),
            backgroundColor: Color(0xFF9C0864),
          ),
        );
        return;
      }

      // TODO: call API to persist email/password changes
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Account details saved successfully!'),
          backgroundColor: const Color(0xFF3E0528),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      );
      setState(() {
        _isEditing = false;
        _emailTouched = false;
        _passwordTouched = false;
      });
    } else {
      setState(() => _isEditing = true);
    }
  }

  void _onTogglePasswordVisibility() {
    setState(() => _obscurePassword = !_obscurePassword);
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

  // ── ADDED: Contact Filter button handler ──────────────────────────────
  void _onContactFilterTap() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const ContactFilterScreen()),
    );
  }

  // ── ADDED: Privacy Options button handler ──────────────────────────────
  void _onPrivacyOptionsTap() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const PrivacyOptionScreen()),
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
        // Already on Account Settings (part of Settings tab).
        break;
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

                      // ── Top header bar (same as Dashboard) ───────────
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

                      // ── Account row: back arrow + title + Edit/Save ──
                      Padding(
                        padding: const EdgeInsets.fromLTRB(16, 14, 16, 6),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            GestureDetector(
                              onTap: _onBack,
                              behavior: HitTestBehavior.opaque,
                              child: const Row(
                                children: [
                                  Icon(
                                    Icons.arrow_back_ios_new,
                                    size: 16,
                                    color: Color(0xFF2B2B2B),
                                  ),
                                  SizedBox(width: 8),
                                  Text(
                                    'Account',
                                    style: TextStyle(
                                      fontSize: 17,
                                      fontWeight: FontWeight.w800,
                                      color: Color(0xFF2B2B2B),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            // ── ADDED: animated Edit/Save pill button ──
                            GestureDetector(
                              onTap: _onEditOrSave,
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
                                  duration: const Duration(milliseconds: 200),
                                  child: Row(
                                    key: ValueKey(_isEditing),
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(
                                        _isEditing
                                            ? Icons.check_rounded
                                            : Icons.edit_outlined,
                                        size: 14,
                                        color: _isEditing
                                            ? Colors.white
                                            : const Color(0xFF9C0864),
                                      ),
                                      const SizedBox(width: 5),
                                      Text(
                                        _isEditing ? 'Save' : 'Edit',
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

                      // ── ADDED: dynamic profile summary strip ─────────
                      Padding(
                        padding: const EdgeInsets.fromLTRB(16, 10, 16, 4),
                        child: Container(
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                const Color(0xFF3E0528).withOpacity(0.06),
                                const Color(0xFF9C0864).withOpacity(0.06),
                              ],
                              begin: Alignment.centerLeft,
                              end: Alignment.centerRight,
                            ),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: 46,
                                height: 46,
                                decoration: const BoxDecoration(
                                  shape: BoxShape.circle,
                                  gradient: LinearGradient(
                                    colors: [
                                      Color(0xFF3E0528),
                                      Color(0xFF9C0864),
                                    ],
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                  ),
                                ),
                                alignment: Alignment.center,
                                child: Text(
                                  _initials,
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w800,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      _emailController.text.trim().isEmpty
                                          ? 'Your account'
                                          : _emailController.text.trim(),
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w700,
                                        color: Color(0xFF2B2B2B),
                                      ),
                                    ),
                                    const SizedBox(height: 3),
                                    Row(
                                      children: [
                                        Icon(
                                          _isEmailValid
                                              ? Icons.verified_rounded
                                              : Icons.error_outline_rounded,
                                          size: 13,
                                          color: _isEmailValid
                                              ? const Color(0xFF2E9E5B)
                                              : const Color(0xFFCB8A1E),
                                        ),
                                        const SizedBox(width: 4),
                                        Text(
                                          _isEmailValid
                                              ? 'Verified email'
                                              : 'Needs a valid email',
                                          style: TextStyle(
                                            fontSize: 11,
                                            fontWeight: FontWeight.w600,
                                            color: _isEmailValid
                                                ? const Color(0xFF2E9E5B)
                                                : const Color(0xFFCB8A1E),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 14),

                      // ── Email field ───────────────────────────────────
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Email',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF2B2B2B),
                              ),
                            ),
                            const SizedBox(height: 8),
                            // ── ADDED: animated border + shadow + live icon
                            AnimatedContainer(
                              duration: const Duration(milliseconds: 200),
                              decoration: BoxDecoration(
                                color: const Color(0xFFF7F7F9),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: _isEditing
                                      ? (_isEmailValid
                                          ? const Color(0xFF9C0864)
                                              .withOpacity(0.5)
                                          : const Color(0xFFCB8A1E)
                                              .withOpacity(0.6))
                                      : Colors.transparent,
                                  width: 1.3,
                                ),
                                boxShadow: _isEditing
                                    ? [
                                        BoxShadow(
                                          color: const Color(0xFF9C0864)
                                              .withOpacity(0.08),
                                          blurRadius: 8,
                                          offset: const Offset(0, 3),
                                        ),
                                      ]
                                    : [],
                              ),
                              child: TextField(
                                controller: _emailController,
                                enabled: _isEditing,
                                keyboardType: TextInputType.emailAddress,
                                style: const TextStyle(
                                  fontSize: 13.5,
                                  color: Color(0xFF2B2B2B),
                                ),
                                onChanged: (_) =>
                                    setState(() => _emailTouched = true),
                                decoration: InputDecoration(
                                  border: InputBorder.none,
                                  contentPadding: const EdgeInsets.symmetric(
                                    horizontal: 14,
                                    vertical: 14,
                                  ),
                                  prefixIcon: Icon(
                                    Icons.mail_outline_rounded,
                                    size: 18,
                                    color: _isEditing
                                        ? const Color(0xFF9C0864)
                                        : const Color(0xFFAAAAAA),
                                  ),
                                  suffixIcon: (_isEditing &&
                                          _emailController.text
                                              .trim()
                                              .isNotEmpty)
                                      ? Icon(
                                          _isEmailValid
                                              ? Icons.check_circle_rounded
                                              : Icons.error_outline_rounded,
                                          size: 18,
                                          color: _isEmailValid
                                              ? const Color(0xFF2E9E5B)
                                              : const Color(0xFFCB8A1E),
                                        )
                                      : null,
                                ),
                              ),
                            ),
                            // ── ADDED: inline dynamic validation message ──
                            if (_isEditing &&
                                _emailTouched &&
                                !_isEmailValid &&
                                _emailController.text.trim().isNotEmpty)
                              Padding(
                                padding: const EdgeInsets.only(
                                    top: 6, left: 4),
                                child: Text(
                                  'Enter a valid email address',
                                  style: TextStyle(
                                    fontSize: 11,
                                    color: const Color(0xFFCB8A1E),
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 18),

                      // ── Password field ───────────────────────────────
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Password',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF2B2B2B),
                              ),
                            ),
                            const SizedBox(height: 8),
                            AnimatedContainer(
                              duration: const Duration(milliseconds: 200),
                              decoration: BoxDecoration(
                                color: const Color(0xFFF7F7F9),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: _isEditing
                                      ? const Color(0xFF9C0864)
                                          .withOpacity(0.5)
                                      : Colors.transparent,
                                  width: 1.3,
                                ),
                                boxShadow: _isEditing
                                    ? [
                                        BoxShadow(
                                          color: const Color(0xFF9C0864)
                                              .withOpacity(0.08),
                                          blurRadius: 8,
                                          offset: const Offset(0, 3),
                                        ),
                                      ]
                                    : [],
                              ),
                              child: TextField(
                                controller: _passwordController,
                                enabled: _isEditing,
                                obscureText: _obscurePassword,
                                style: const TextStyle(
                                  fontSize: 13.5,
                                  color: Color(0xFF2B2B2B),
                                ),
                                onChanged: (_) =>
                                    setState(() => _passwordTouched = true),
                                decoration: InputDecoration(
                                  border: InputBorder.none,
                                  contentPadding: const EdgeInsets.symmetric(
                                    horizontal: 14,
                                    vertical: 14,
                                  ),
                                  prefixIcon: Icon(
                                    Icons.lock_outline_rounded,
                                    size: 18,
                                    color: _isEditing
                                        ? const Color(0xFF9C0864)
                                        : const Color(0xFFAAAAAA),
                                  ),
                                  suffixIcon: GestureDetector(
                                    onTap: _onTogglePasswordVisibility,
                                    child: Icon(
                                      _obscurePassword
                                          ? Icons.visibility_off_outlined
                                          : Icons.visibility_outlined,
                                      size: 19,
                                      color: const Color(0xFF888888),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            // ── ADDED: live password strength meter ──────
                            if (_isEditing &&
                                _passwordController.text.isNotEmpty)
                              Padding(
                                padding: const EdgeInsets.only(
                                    top: 8, left: 4, right: 4),
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: ClipRRect(
                                        borderRadius:
                                            BorderRadius.circular(4),
                                        child: LinearProgressIndicator(
                                          value: _passwordStrength,
                                          minHeight: 5,
                                          backgroundColor:
                                              const Color(0xFFE8E8EC),
                                          valueColor:
                                              AlwaysStoppedAnimation<Color>(
                                            _passwordStrengthColor,
                                          ),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    Text(
                                      _passwordStrengthLabel,
                                      style: TextStyle(
                                        fontSize: 10.5,
                                        fontWeight: FontWeight.w700,
                                        color: _passwordStrengthColor,
                                      ),
                                    ),
                                  ],
                                ),
                              )
                            else if (_isEditing &&
                                _passwordTouched &&
                                _passwordController.text.isEmpty)
                              const Padding(
                                padding: EdgeInsets.only(top: 6, left: 4),
                                child: Text(
                                  'Password must be at least 6 characters',
                                  style: TextStyle(
                                    fontSize: 11,
                                    color: Color(0xFFCB8A1E),
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),

                      // ── Contact Filter catchy button ──────────────────
                      const SizedBox(height: 26),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Material(
                          color: Colors.transparent,
                          child: InkWell(
                            onTap: _onContactFilterTap,
                            borderRadius: BorderRadius.circular(12),
                            splashColor: Colors.white24,
                            child: Container(
                              width: double.infinity,
                              padding:
                                  const EdgeInsets.symmetric(vertical: 15),
                              decoration: BoxDecoration(
                                gradient: const LinearGradient(
                                  colors: [
                                    Color(0xFF3E0528),
                                    Color(0xFF9C0864),
                                  ],
                                  begin: Alignment.centerLeft,
                                  end: Alignment.centerRight,
                                ),
                                borderRadius: BorderRadius.circular(12),
                                boxShadow: [
                                  BoxShadow(
                                    color: const Color(0xFF9C0864)
                                        .withOpacity(0.35),
                                    blurRadius: 10,
                                    offset: const Offset(0, 4),
                                  ),
                                ],
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: const [
                                  Icon(
                                    Icons.filter_alt_rounded,
                                    size: 19,
                                    color: Colors.white,
                                  ),
                                  SizedBox(width: 8),
                                  Text(
                                    'Contact Filter',
                                    style: TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w700,
                                      color: Colors.white,
                                      letterSpacing: 0.3,
                                    ),
                                  ),
                                  Spacer(),
                                  Icon(
                                    Icons.arrow_forward_ios_rounded,
                                    size: 14,
                                    color: Colors.white70,
                                  ),
                                  SizedBox(width: 2),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),

                      // ── Privacy Options catchy button ─────────────────
                      const SizedBox(height: 14),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Material(
                          color: Colors.transparent,
                          child: InkWell(
                            onTap: _onPrivacyOptionsTap,
                            borderRadius: BorderRadius.circular(12),
                            splashColor:
                                const Color(0xFF9C0864).withOpacity(0.08),
                            child: Container(
                              width: double.infinity,
                              padding:
                                  const EdgeInsets.symmetric(vertical: 15),
                              decoration: BoxDecoration(
                                color: const Color(0xFF9C0864)
                                    .withOpacity(0.04),
                                border: Border.all(
                                  color: const Color(0xFF9C0864),
                                  width: 1.4,
                                ),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: const [
                                  Icon(
                                    Icons.privacy_tip_outlined,
                                    size: 19,
                                    color: Color(0xFF9C0864),
                                  ),
                                  SizedBox(width: 8),
                                  Text(
                                    'Privacy Options',
                                    style: TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w700,
                                      color: Color(0xFF9C0864),
                                      letterSpacing: 0.3,
                                    ),
                                  ),
                                  Spacer(),
                                  Icon(
                                    Icons.arrow_forward_ios_rounded,
                                    size: 14,
                                    color: Color(0xFF9C0864),
                                  ),
                                  SizedBox(width: 2),
                                ],
                              ),
                            ),
                          ),
                        ),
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