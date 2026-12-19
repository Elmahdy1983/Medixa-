import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';

class AiBanner extends StatelessWidget {
  final VoidCallback onAsk;
  const AiBanner({super.key, required this.onAsk});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF0B3D91), Color(0xFF061B4A)],
        ),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: AppColors.accent.withOpacity(.35)),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(.35),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        children: [
          const _RobotBadge(),
          const SizedBox(width: 12),
          // FittedBox: العنوان يفضل 3 سطور زي التصميم، ولو المكان ضيق
          // يصغر لوحده بدل ما يتكسر لسطور كتير
          const Expanded(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: AlignmentDirectional.centerStart,
              child: Text(
                'هل تعاني من\nأعراض ولا تعرف\nالتحليل المناسب؟',
                style: TextStyle(
                    fontFamily: 'Cairo',
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                    height: 1.35),
              ),
            ),
          ),
          const SizedBox(width: 8),
          _AskButton(onTap: onAsk),
        ],
      ),
    );
  }
}

class _RobotBadge extends StatelessWidget {
  const _RobotBadge();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 52,
      height: 52,
      decoration: BoxDecoration(
        color: const Color(0xFF0A2A6B),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withOpacity(.2)),
      ),
      child: const Icon(Icons.smart_toy_outlined,
          size: 28, color: Colors.white),
    );
  }
}

class _AskButton extends StatelessWidget {
  final VoidCallback onTap;
  const _AskButton({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
        decoration: BoxDecoration(
          color: AppColors.accent,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: AppColors.accent.withOpacity(.5),
              blurRadius: 10,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: const Text('اسأل المساعد',
            style: TextStyle(
                color: Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.bold)),
      ),
    );
  }
}