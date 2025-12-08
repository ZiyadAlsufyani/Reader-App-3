import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:reader_app/services/analytics_service.dart';
import '../network/auth/login_form.dart';
import '../network/auth/auth_service.dart';
import '../screens/main_screen.dart';
import '../providers/user_provider.dart';
import 'package:reader_app/core/palette.dart';
import 'package:reader_app/widgets/auth/google_button.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [BookPalette.paper, BookPalette.paper2],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Column(
              children: [
                SizedBox(height: screenHeight * 0.04),
                // App Logo/Icon Section
                Container(
                  width: 70,
                  height: 70,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [BookPalette.forest, BookPalette.leather],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(18),
                    boxShadow: [
                      BoxShadow(
                        color: BookPalette.forest.withOpacity(0.35),
                        blurRadius: 15,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons.menu_book_rounded,
                    size: 35,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: screenHeight * 0.02),
                // Welcome Text
                Text(
                  'مرحباً بعودتك!',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: BookPalette.ink,
                    letterSpacing: 1.2,
                    shadows: [
                      Shadow(
                        color: Colors.black.withOpacity(0.08),
                        offset: const Offset(0, 2),
                        blurRadius: 4,
                      ),
                    ],
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: screenHeight * 0.008),
                Text(
                  'أدخل بياناتك للوصول إلى مكتبتك الرقمية',
                  style: TextStyle(
                    fontSize: 14,
                    color: BookPalette.ink.withOpacity(0.8),
                    height: 1.4,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: screenHeight * 0.03),
                // Login Form Card
                Container(
                  padding: const EdgeInsets.all(28),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 20,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  child: const LoginForm(),
                ),
                SizedBox(height: screenHeight * 0.02),
                // Social Login Section
                _buildSocialLoginSection(context),
                SizedBox(height: screenHeight * 0.02),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSocialLoginSection(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: Container(
                height: 1,
                color: BookPalette.ink.withOpacity(0.2),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                'أو',
                style: TextStyle(
                  color: Colors.white.withOpacity(0.8),
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            Expanded(
              child: Container(
                height: 1,
                color: BookPalette.ink.withOpacity(0.2),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
                child: GoogleButton(
                    height: 48,
                    borderRadius: 12,
                    onTap: () async {
                      try {
                        // Capture the provider before any await to avoid using BuildContext across async gaps.
                        final userProvider =
                            Provider.of<UserProvider>(context, listen: false);

                        await socialSignIn();

                        if (!context.mounted) return;

                        // Load analytics and user data
                        await AnalyticsService().trackLogin('google');
                        await userProvider.loadUser();

                        if (!context.mounted) return;

                        // Navigate to MainScreen
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const MainScreen()),
                        );
                      } catch (e) {
                        if (context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content:
                                  Text('خطأ في تسجيل الدخول: ${e.toString()}'),
                              backgroundColor: Colors.red,
                            ),
                          );
                        }
                      }
                    })),
            const SizedBox(width: 12),
            Expanded(
              child: _buildSocialButton(
                icon: Icons.code,
                label: 'GitHub',
                gradient: const LinearGradient(
                  colors: [Color(0xFF333333), Color(0xFF24292e)],
                ),
                onTap: () {
                  // TODO: Implement GitHub sign in
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('GitHub تسجيل الدخول قريباً')),
                  );
                },
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildSocialButton({
    required IconData icon,
    required String label,
    required LinearGradient gradient,
    required VoidCallback onTap,
  }) {
    return Container(
      height: 48,
      decoration: BoxDecoration(
        gradient: gradient,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 20,
                color: Colors.white,
              ),
              const SizedBox(width: 6),
              Text(
                label,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
