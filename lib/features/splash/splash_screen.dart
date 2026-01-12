import 'package:flutter/material.dart';
import '../../routes/app_routes.dart';

/// Splash screen matching the exact template design
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    print('Splash screen initialized');
    _navigateToHome();
  }

  Future<void> _navigateToHome() async {
    print('Starting navigation timer...');
    await Future.delayed(const Duration(seconds: 3));
    print('Navigation timer completed');
    if (mounted) {
      print('Navigating to home screen');
      Navigator.of(context).pushReplacementNamed(AppRoutes.home);
    } else {
      print('Widget not mounted, cannot navigate');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF1E9BD6), // Blue
              Color(0xFF1AA39A), // Teal/Cyan
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(flex: 2),

              // Logo container with WiFi icon
              Center(
                child: Container(
                  width: 220,
                  height: 220,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(48),
                    border: Border.all(
                      color: Colors.white.withValues(alpha: 0.3),
                      width: 1.5,
                    ),
                  ),
                  child: const Center(
                    child: Icon(
                      Icons.wifi_rounded,
                      size: 100,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 48),

              // App name
              const Text(
                'SHARIFY',
                style: TextStyle(
                  fontSize: 56,
                  fontWeight: FontWeight.w900,
                  color: Colors.white,
                  letterSpacing: 4,
                  fontFamily: 'sans-serif',
                ),
              ),

              const Spacer(flex: 3),

              // Tagline
              const Text(
                'FAST & SECURE',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w400,
                  color: Colors.white,
                  letterSpacing: 8,
                ),
              ),

              const SizedBox(height: 24),

              // Page indicators
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildDot(isActive: true),
                  const SizedBox(width: 12),
                  _buildDot(isActive: false),
                  const SizedBox(width: 12),
                  _buildDot(isActive: false),
                ],
              ),

              const SizedBox(height: 48),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDot({required bool isActive}) {
    return Container(
      width: isActive ? 12 : 10,
      height: isActive ? 12 : 10,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white.withValues(alpha: isActive ? 1.0 : 0.5),
      ),
    );
  }
}
