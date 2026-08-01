import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:matrimony_app/matches.dart';
import 'package:matrimony_app/premiummatches.dart';
import 'rightmatch.dart';
import 'register.dart';
import 'dashboard.dart';
import 'matches_screen.dart';
import 'premium_matches_screen.dart';
import 'recent_visitors_screen.dart';
import 'accepted_invitation.dart';
import 'pending_invitation.dart';
import 'photo_viewer.dart';
import 'display_option.dart';
import 'my_order.dart';
import 'photo_album.dart';
import 'my_profile.dart'; // NEW: for My Profile route
import 'edit_profile.dart'; // NEW: for Edit Profile route
import 'edit_personal.dart'; // NEW: for Edit Personal Life route
import 'lifestyle.dart'; // NEW: for Lifestyle route
import 'basic_info.dart'; // NEW: for Basic Info route
import 'renew.dart'; // NEW: for Renew Plan route
import 'TFM_ex.dart'; // NEW: for TFM Executive plan route
import 'TFM_classic.dart'; // NEW: for TFM Classic plan route
import 'TFM_premium.dart'; // NEW: for TFM Premium plan route
import 'account_setting.dart'; // NEW: for Account Settings route
import 'contact_filter.dart'; // NEW: for Contact Filter route
import 'Privacy_option.dart'; // NEW: for Privacy Option route

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Find Your Best Friend',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(fontFamily: 'Roboto', useMaterial3: true),
      initialRoute: '/',
      routes: {
        '/': (context) => const OnboardingScreen(),
        '/rightmatch': (context) => const RightMatchScreen(),
        '/register': (context) => const RegisterScreen(),
        '/dashboard': (context) => const DashboardScreen(),
        '/matches': (context) => const MatchesScreen(),
        '/premiummatches': (context) => const PremiumMatchesScreen(),
        '/recentvisitors': (context) => const RecentVisitorsScreen(),
        '/acceptedinvitations': (context) => const AcceptedInvitationScreen(),
        '/pendinginvitations': (context) => const PendingInvitationScreen(),
        '/photoviewer': (context) => const PhotoViewerScreen(),
        '/displayoption': (context) => const DisplayOptionScreen(),
        '/myorder': (context) => const MyOrderScreen(),
        '/photoalbum': (context) => const PhotoAlbumScreen(),
        '/myprofile': (context) => const MyProfileScreen(), // NEW
        '/editprofile': (context) => const EditProfileScreen(), // NEW
        '/editpersonal': (context) => const EditPersonalScreen(), // NEW
        '/lifestyle': (context) => const LifestyleScreen(), // NEW
        '/basicinfo': (context) => const BasicInfoScreen(), // NEW
        '/renew': (context) => const RenewScreen(), // NEW: Renew Plan route
        '/tfmex': (context) => const TFMExScreen(), // NEW: TFM Executive plan route
        '/tfmclassic': (context) => const TFMClassicScreen(), // NEW: TFM Classic plan route
        '/tfmpremium': (context) => const TFMPremiumScreen(), // NEW: TFM Premium plan route
        '/accountsetting': (context) => const AccountSettingScreen(), // NEW: Account Settings route
        '/contactfilter': (context) => const ContactFilterScreen(), // NEW: Contact Filter route
        '/privacyoption': (context) => const PrivacyOptionScreen(), // NEW: Privacy Option route
      },
    );
  }
}

class AppColors {
  static const Color headingDark  = Color(0xFF4A1830);
  static const Color headingLight = Color(0xFF9C2E63);
  static const Color subText      = Color(0xFFA8748F);
  static const Color accent       = Color(0xFF4A1830);
}

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: Colors.black,
        body: Stack(
          children: [

            // ── 1. COUPLE PHOTO — full screen background ─────────────────
            Positioned.fill(
              child: Image.asset(
                'assets/rectangle_15.png',
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(color: Colors.black),
              ),
            ),

            // ── 2. BOTTOM WHITE CARD — auto-sizes to content, no overflow─
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: ClipRRect(
                borderRadius: const BorderRadius.only(
                  topLeft:  Radius.circular(36),
                  topRight: Radius.circular(36),
                ),
                child: Container(
                  width: double.infinity,
                  color: Colors.white,
                  padding: const EdgeInsets.fromLTRB(24, 22, 24, 28),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      // Logo
                      Image.asset(
                        'assets/group_8.png',
                        width: 44,
                        height: 44,
                        errorBuilder: (_, __, ___) =>
                            const SizedBox(width: 44, height: 44),
                      ),
                      const SizedBox(height: 14),

                      // Heading — gradient left to right
                      ShaderMask(
                        blendMode: BlendMode.srcIn,
                        shaderCallback: (bounds) => const LinearGradient(
                          colors: [
                            AppColors.headingDark,
                            AppColors.headingLight,
                          ],
                          begin: Alignment.centerLeft,
                          end: Alignment.centerRight,
                        ).createShader(bounds),
                        child: const Text(
                          'Find Your Best\nFriend With US',
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w800,
                            height: 1.25,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),

                      // Subtext
                      const Text(
                        "Let's find your life partner\nto enjoy every moment of your life",
                        style: TextStyle(
                          fontSize: 12.5,
                          color: AppColors.subText,
                          height: 1.5,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 20),

                      // Get Started button — navigates to RightMatchScreen
                      Align(
                        alignment: Alignment.centerRight,
                        child: GestureDetector(
                          onTap: () => Navigator.pushNamed(
                            context,
                            '/rightmatch',
                          ),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 28,
                              vertical: 12,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(40),
                              border: Border.all(
                                color: AppColors.accent,
                                width: 1.4,
                              ),
                            ),
                            child: const Text(
                              'Get Started',
                              style: TextStyle(
                                color: AppColors.accent,
                                fontWeight: FontWeight.w600,
                                fontSize: 14,
                              ),
                            ),
                          ),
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
    );
  }
}