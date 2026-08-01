import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

import 'register.dart';   // 👈 RegisterScreen
import 'dashboard.dart';  // 👈 DashboardScreen

// ============================================================================
// RightMatch Screen — exact pixel copy of the design screenshot
// Social buttons: Google, Facebook, Apple — all open their login pages
// ============================================================================

class RightMatchScreen extends StatefulWidget {
  const RightMatchScreen({super.key});

  @override
  State<RightMatchScreen> createState() => _RightMatchScreenState();
}

class _RightMatchScreenState extends State<RightMatchScreen> {
  bool _obscurePassword = true;
  final _emailController    = TextEditingController();
  final _passwordController = TextEditingController();

  // 👇 Form key for validation
  final _formKey = GlobalKey<FormState>();

  // 👇 Tracks which social button is currently opening (for loading state)
  String? _loadingProvider;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  // ── URL launcher helper ──────────────────────────────────────────────────
  Future<void> _openUrl(String url, {required String provider}) async {
    setState(() => _loadingProvider = provider);

    final uri = Uri.parse(url);
    try {
      final launched = await launchUrl(uri, mode: LaunchMode.externalApplication);
      if (!launched && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Could not open $provider login'),
            backgroundColor: const Color(0xFF3E0528),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Could not open $provider login'),
            backgroundColor: const Color(0xFF3E0528),
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _loadingProvider = null);
    }
  }

  // ── Email validator ───────────────────────────────────────────────────────
  String? _validateEmail(String? value) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) {
      return 'Email is required';
    }
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegex.hasMatch(trimmed)) {
      return 'Enter a valid email';
    }
    return null;
  }

  // ── Password validator ────────────────────────────────────────────────────
  String? _validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password is required';
    }
    if (value.trim().isEmpty) {
      return 'Password cannot be only spaces';
    }
    if (value.length < 6) {
      return 'Password must be at least 6 characters';
    }
    return null;
  }

  // ── Forgot password ───────────────────────────────────────────────────────
  void _handleForgotPassword() {
    final forgotEmailController = TextEditingController(text: _emailController.text);
    final forgotFormKey = GlobalKey<FormState>();

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          title: const Text(
            'Reset Password',
            style: TextStyle(
              color: Color(0xFF4A1830),
              fontWeight: FontWeight.w800,
              fontSize: 17,
            ),
          ),
          content: Form(
            key: forgotFormKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Enter your registered email. We will send a password reset link.',
                  style: TextStyle(color: Color(0xFF888888), fontSize: 12.5),
                ),
                const SizedBox(height: 14),
                TextFormField(
                  controller: forgotEmailController,
                  keyboardType: TextInputType.emailAddress,
                  validator: _validateEmail,
                  style: const TextStyle(fontSize: 13.5, color: Color(0xFF333333)),
                  decoration: InputDecoration(
                    hintText: 'Enter your email',
                    hintStyle: const TextStyle(color: Color(0xFFBBBBBB), fontSize: 13.5),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: const BorderSide(color: Color(0xFFDDDDDD), width: 1.2),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: const BorderSide(color: Color(0xFF9C0864), width: 1.4),
                    ),
                    errorBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: const BorderSide(color: Colors.redAccent, width: 1.2),
                    ),
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Cancel', style: TextStyle(color: Color(0xFF888888))),
            ),
            TextButton(
              onPressed: () {
                if (forgotFormKey.currentState!.validate()) {
                  Navigator.pop(dialogContext);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Reset link sent to ${forgotEmailController.text.trim()}'),
                      backgroundColor: const Color(0xFF3E0528),
                    ),
                  );
                }
              },
              child: const Text(
                'Send Link',
                style: TextStyle(color: Color(0xFFB43984), fontWeight: FontWeight.w700),
              ),
            ),
          ],
        );
      },
    );
  }

  // ── Login handler ─────────────────────────────────────────────────────────
  void _handleLogin() {
    if (_formKey.currentState!.validate()) {
      // ✅ Form is valid — proceed with login logic
      final email = _emailController.text.trim();
      final password = _passwordController.text;

      // TODO: your login logic here (API call / auth, etc.)
      debugPrint('Logging in with email: $email, password: $password');

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Login successful!'),
          backgroundColor: Color(0xFF3E0528),
        ),
      );

      // 👇 Navigate to Dashboard screen after successful login
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const DashboardScreen(),
        ),
      );
    }
    // If invalid, TextFormField will automatically show error messages
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: Colors.black,
        resizeToAvoidBottomInset: true,
        body: Stack(
          children: [

            // ── 1. SAME COUPLE PHOTO (rectangle_15.png) ──────────────────
            Positioned.fill(
              child: Image.asset(
                'assets/rectangle_15.png',
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(color: Colors.black),
              ),
            ),

            // ── 2. WHITE CARD ─────────────────────────────────────────────
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: SingleChildScrollView(
                child: ClipRRect(
                  borderRadius: const BorderRadius.only(
                    topLeft:  Radius.circular(36),
                    topRight: Radius.circular(36),
                  ),
                  child: Container(
                    width: double.infinity,
                    color: Colors.white,
                    padding: const EdgeInsets.fromLTRB(22, 24, 22, 28),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [

                          // ── Logo + Heading ──────────────────────────────
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Image.asset(
                                'assets/group_8.png',
                                width: 44,
                                height: 44,
                                errorBuilder: (_, __, ___) =>
                                    const SizedBox(width: 44, height: 44),
                              ),
                              const SizedBox(width: 14),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    'Find your',
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.w800,
                                      color: Color(0xFF4A1830),
                                      height: 1.2,
                                    ),
                                  ),
                                  ShaderMask(
                                    blendMode: BlendMode.srcIn,
                                    shaderCallback: (bounds) =>
                                        const LinearGradient(
                                      colors: [
                                        Color(0xFF4A1830),
                                        Color(0xFF9C0864),
                                      ],
                                      begin: Alignment.centerLeft,
                                      end: Alignment.centerRight,
                                    ).createShader(bounds),
                                    child: const Text(
                                      'Right Match here',
                                      style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.w800,
                                        color: Colors.white,
                                        height: 1.2,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          const SizedBox(height: 22),

                          // ── Email field ──────────────────────────────────
                          _InputField(
                            controller: _emailController,
                            hint: 'Enter your email',
                            keyboardType: TextInputType.emailAddress,
                            validator: _validateEmail,
                          ),
                          const SizedBox(height: 12),

                          // ── Password field ───────────────────────────────
                          _PasswordField(
                            controller: _passwordController,
                            obscure: _obscurePassword,
                            onToggle: () => setState(
                              () => _obscurePassword = !_obscurePassword,
                            ),
                            validator: _validatePassword,
                          ),
                          const SizedBox(height: 6),

                          // ── Forgot password ──────────────────────────────
                          Align(
                            alignment: Alignment.centerRight,
                            child: TextButton(
                              onPressed: _handleForgotPassword,
                              style: TextButton.styleFrom(
                                padding: EdgeInsets.zero,
                                minimumSize: Size.zero,
                                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                              ),
                              child: const Text(
                                'Forgot password?',
                                style: TextStyle(
                                  color: Color(0xFF4A1830),
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 14),

                          // ── Login button (gradient) ──────────────────────
                          SizedBox(
                            width: double.infinity,
                            height: 50,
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
                                onPressed: _handleLogin,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.transparent,
                                  shadowColor: Colors.transparent,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                                child: const Text(
                                  'Login',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w700,
                                    letterSpacing: 0.3,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 20),

                          // ── Or Login with divider ────────────────────────
                          const Row(
                            children: [
                              Expanded(
                                child: Divider(
                                    color: Color(0xFFD9D9D9), thickness: 1),
                              ),
                              Padding(
                                padding: EdgeInsets.symmetric(horizontal: 10),
                                child: Text(
                                  'Or Login with',
                                  style: TextStyle(
                                    color: Color(0xFF888888),
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                              Expanded(
                                child: Divider(
                                    color: Color(0xFFD9D9D9), thickness: 1),
                              ),
                            ],
                          ),
                          const SizedBox(height: 18),

                          // ── Social buttons ───────────────────────────────
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [

                              // Google
                              _SocialButton(
                                isLoading: _loadingProvider == 'Google',
                                onTap: () => _openUrl(
                                  'https://accounts.google.com/signin',
                                  provider: 'Google',
                                ),
                                child: const Text(
                                  'G',
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.w700,
                                    color: Color(0xFF4285F4),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 20),

                              // Facebook
                              _SocialButton(
                                isLoading: _loadingProvider == 'Facebook',
                                onTap: () => _openUrl(
                                  'https://www.facebook.com/login',
                                  provider: 'Facebook',
                                ),
                                child: const Text(
                                  'f',
                                  style: TextStyle(
                                    fontSize: 22,
                                    fontWeight: FontWeight.w700,
                                    color: Color(0xFF1877F2),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 20),

                              // Apple
                              _SocialButton(
                                isLoading: _loadingProvider == 'Apple',
                                onTap: () => _openUrl(
                                  'https://appleid.apple.com/sign-in',
                                  provider: 'Apple',
                                ),
                                child: const Icon(
                                  Icons.apple,
                                  size: 26,
                                  color: Colors.black,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),

                          // ── Don't have an account? ───────────────────────
                          Center(
                            child: GestureDetector(
                              onTap: () {
                                // 👇 Navigate to Register screen
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => const RegisterScreen(),
                                  ),
                                );
                              },
                              child: RichText(
                                text: const TextSpan(
                                  style: TextStyle(
                                    fontSize: 12.5,
                                    color: Color(0xFF888888),
                                  ),
                                  children: [
                                    TextSpan(text: "Don't have an account ? "),
                                    TextSpan(
                                      text: 'Register Now',
                                      style: TextStyle(
                                        color: Color(0xFFB43984),
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 14),

                          // ── Copyright ────────────────────────────────────
                          Center(
                            child: RichText(
                              text: const TextSpan(
                                style: TextStyle(
                                  fontSize: 11,
                                  color: Color(0xFF999999),
                                ),
                                children: [
                                  TextSpan(text: '© Copyright 2025 - '),
                                  TextSpan(
                                    text: 'True Friend',
                                    style: TextStyle(
                                      decoration: TextDecoration.underline,
                                      color: Color(0xFF666666),
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  TextSpan(text: ' Matrimony.'),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}



// ── Reusable input field ──────────────────────────────────────────────────────
class _InputField extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final TextInputType keyboardType;
  final String? Function(String?)? validator;

  const _InputField({
    required this.controller,
    required this.hint,
    this.keyboardType = TextInputType.text,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      validator: validator,
      style: const TextStyle(fontSize: 13.5, color: Color(0xFF333333)),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle:
            const TextStyle(color: Color(0xFFBBBBBB), fontSize: 13.5),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        filled: true,
        fillColor: Colors.white,
        errorStyle: const TextStyle(fontSize: 11, height: 0.8),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide:
              const BorderSide(color: Color(0xFFDDDDDD), width: 1.2),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide:
              const BorderSide(color: Color(0xFF9C0864), width: 1.4),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: Colors.redAccent, width: 1.2),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: Colors.redAccent, width: 1.4),
        ),
      ),
    );
  }
}

// ── Password field with eye toggle ───────────────────────────────────────────
class _PasswordField extends StatelessWidget {
  final TextEditingController controller;
  final bool obscure;
  final VoidCallback onToggle;
  final String? Function(String?)? validator;

  const _PasswordField({
    required this.controller,
    required this.obscure,
    required this.onToggle,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      obscureText: obscure,
      validator: validator,
      style: const TextStyle(fontSize: 13.5, color: Color(0xFF333333)),
      decoration: InputDecoration(
        hintText: 'Enter your password',
        hintStyle:
            const TextStyle(color: Color(0xFFBBBBBB), fontSize: 13.5),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        filled: true,
        fillColor: Colors.white,
        errorStyle: const TextStyle(fontSize: 11, height: 0.8),
        suffixIcon: IconButton(
          icon: Icon(
            obscure
                ? Icons.visibility_off_outlined
                : Icons.visibility_outlined,
            color: const Color(0xFFAAAAAA),
            size: 20,
          ),
          onPressed: onToggle,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide:
              const BorderSide(color: Color(0xFFDDDDDD), width: 1.2),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide:
              const BorderSide(color: Color(0xFF9C0864), width: 1.4),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: Colors.redAccent, width: 1.2),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: Colors.redAccent, width: 1.4),
        ),
      ),
    );
  }
}

// ── Social login button container ─────────────────────────────────────────────
class _SocialButton extends StatelessWidget {
  final Widget child;
  final VoidCallback onTap;
  final bool isLoading;

  const _SocialButton({
    required this.child,
    required this.onTap,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(10),
      child: InkWell(
        onTap: isLoading ? null : onTap,
        borderRadius: BorderRadius.circular(10),
        child: Container(
          width: 58,
          height: 52,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: const Color(0xFFDDDDDD), width: 1.2),
          ),
          alignment: Alignment.center,
          child: isLoading
              ? const SizedBox(
                  width: 18,
                  height: 18,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: Color(0xFF9C0864),
                  ),
                )
              : child,
        ),
      ),
    );
  }
}