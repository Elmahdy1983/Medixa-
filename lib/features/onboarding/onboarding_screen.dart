import 'package:flutter/material.dart';
import '../../core/routes/app_routes.dart';
import 'data/onboarding_model.dart';
import 'widgets/onboarding_bottom_bar.dart';
import 'widgets/onboarding_page.dart';
import 'widgets/onboarding_top_bar.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final _controller = PageController();
  int _index = 0;

  void _goToLogin() =>
      Navigator.pushReplacementNamed(context, AppRoutes.login);

  void _next() {
    if (_index == onboardingPages.length - 1) {
      _goToLogin();
    } else {
      _controller.nextPage(
          duration: const Duration(milliseconds: 300), curve: Curves.easeInOut);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final total = onboardingPages.length;
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            OnboardingTopBar(
              current: _index,
              total: total,
              onSkip: _goToLogin,
            ),
            Expanded(
              child: PageView.builder(
                controller: _controller,
                itemCount: total,
                onPageChanged: (i) => setState(() => _index = i),
                itemBuilder: (_, i) => OnboardingPage(data: onboardingPages[i]),
              ),
            ),
            OnboardingBottomBar(current: _index, total: total, onNext: _next),
          ],
        ),
      ),
    );
  }
}