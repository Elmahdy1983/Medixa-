import 'dart:async';
import 'package:flutter/material.dart';
import '../../core/routes/app_routes.dart';
import '../../shared/widgets/app_logo.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  // ألوان الـ Figma للسبلاش
  static const _blue = Color(0xFF003884);
  static const _ringTrack = Color(0xFF8098C0);
  static const _grey = Color(0xFF8C8C8C);

  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer(const Duration(seconds: 5), () {
      if (mounted) {
        Navigator.pushReplacementNamed(context, AppRoutes.onboarding);
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SizedBox(
          width: double.infinity,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Spacer(flex: 3),
              const AppLogo(size: 110),
              const SizedBox(height: 18),
              const Text(
                'ميديكسا | Medixa',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: 'Cairo',
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: _blue,
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                'رحلتك مع التحاليل... أسهل وأذكى',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: _grey,
                ),
              ),
              const Spacer(flex: 3),
              const SizedBox(
                width: 38,
                height: 38,
                child: CircularProgressIndicator(
                  strokeWidth: 4,
                  color: _blue,
                  backgroundColor: _ringTrack,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'جاري التحميل...',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 12, color: _grey),
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}