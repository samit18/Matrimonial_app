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
import 'search_screen.dart'; // NEW: for Search route (bottom nav)
import 'inbox_screen.dart'; // NEW: for Inbox route (bottom nav)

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
        '/search': (context) => const SearchScreen(), // NEW: Search route (bottom nav)
        '/inbox': (context) => const InboxScreen(), // NEW: Inbox route (bottom nav)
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
            // CHANGED: rectangle_15.png was black at the top, replaced with
            // first.jpg as requested.
            Positioned.fill(
              child: Image.asset(
                'assets/first.jpg',
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Color(0xFF3E0528),
                        Color(0xFF9C0864),
                      ],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                  ),
                  alignment: Alignment.center,
                  child: Icon(
                    Icons.favorite_rounded,
                    size: 90,
                    color: Colors.white.withOpacity(0.14),
                  ),
                ),
              ),
            ),

            // ── ADDED: soft gradient scrim so the photo blends smoothly
            // into the white card below instead of a hard cut — this is
            // what gives the "premium" catchy look instead of a flat image.
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Colors.black.withOpacity(0.25),
                      Colors.transparent,
                      Colors.transparent,
                      Colors.black.withOpacity(0.55),
                    ],
                    stops: const [0.0, 0.25, 0.55, 1.0],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
              ),
            ),

            // ── ADDED: small branded badge floating near the top, so the
            // upper area reads as designed rather than empty/black.
            Positioned(
              top: 18,
              left: 0,
              right: 0,
              child: SafeArea(
                bottom: false,
                child: Center(
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.16),
                      borderRadius: BorderRadius.circular(30),
                      border: Border.all(
                        color: Colors.white.withOpacity(0.35),
                        width: 1,
                      ),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.favorite_rounded,
                          size: 14,
                          color: Colors.white,
                        ),
                        SizedBox(width: 6),
                        Text(
                          'TRUE FRIEND MATRIMONY',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                            letterSpacing: 0.8,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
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
                              // ── ADDED: subtle gradient + shadow so the
                              // CTA pops instead of looking like a flat
                              // outline button.
                              gradient: const LinearGradient(
                                colors: [
                                  Color(0xFF3E0528),
                                  Color(0xFF9C0864),
                                ],
                              ),
                              borderRadius: BorderRadius.circular(40),
                              boxShadow: [
                                BoxShadow(
                                  color: const Color(0xFF9C0864)
                                      .withOpacity(0.35),
                                  blurRadius: 12,
                                  offset: const Offset(0, 5),
                                ),
                              ],
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: const [
                                Text(
                                  'Get Started',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 14,
                                  ),
                                ),
                                SizedBox(width: 6),
                                Icon(
                                  Icons.arrow_forward_rounded,
                                  color: Colors.white,
                                  size: 16,
                                ),
                              ],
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