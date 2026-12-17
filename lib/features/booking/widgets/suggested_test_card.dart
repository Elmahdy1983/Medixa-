import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../data/test_model.dart';

class SuggestedTestCard extends StatelessWidget {
  final TestModel test;
  final bool added;
  final VoidCallback onToggle;

  const SuggestedTestCard({
    super.key,
    required this.test,
    required this.added,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    final metabolic = test.fastingNote != null;
    final barColor = metabolic ? const Color(0xFF7FA8F5) : AppColors.accent;

    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.border),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(.05),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(17),
        child: IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(width: 4, color: barColor),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Align(
                        alignment: Alignment.topCenter,
                        child: _IconBox(metabolic: metabolic),
                      ),
                      const SizedBox(width: 12),
                      Expanded(child: _Info(test: test)),
                      const SizedBox(width: 10),
                      Align(
                        alignment: Alignment.center,
                        child: _AddButton(added: added, onTap: onToggle),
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

class _IconBox extends StatelessWidget {
  final bool metabolic;
  const _IconBox({required this.metabolic});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 46,
      height: 46,
      decoration: BoxDecoration(
        color: metabolic ? const Color(0xFFE0F7F3) : const Color(0xFFE6EEFF),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Icon(
        metabolic ? Icons.water_drop_outlined : Icons.science_outlined,
        size: 24,
        color: metabolic ? const Color(0xFF14B8A6) : AppColors.accent,
      ),
    );
  }
}

class _Info extends StatelessWidget {
  final TestModel test;
  const _Info({required this.test});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Text(test.displayName,
                  style: const TextStyle(
                      fontFamily: 'Cairo',
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textDark)),
            ),
            if (test.badge != null) ...[
              const SizedBox(width: 8),
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 72),
                child: _Badge(text: test.badge!),
              ),
            ],
          ],
        ),
        if (test.description != null) ...[
          const SizedBox(height: 6),
          Text(test.description!,
              style: const TextStyle(
                  fontSize: 13, height: 1.6, color: AppColors.textGrey)),
        ],
      ],
    );
  }
}

class _Badge extends StatelessWidget {
  final String text;
  const _Badge({required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: const Color(0xFFECEFF5),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: const TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.bold,
            color: Color(0xFF55627C)),
      ),
    );
  }
}

class _AddButton extends StatelessWidget {
  final bool added;
  final VoidCallback onTap;
  const _AddButton({required this.added, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 9),
        decoration: BoxDecoration(
          color: added ? AppColors.accent : const Color(0xFFE6EEFF),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: added ? AppColors.accent : const Color(0xFFBCD2F7),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(added ? Icons.check : Icons.add,
                size: 15, color: added ? Colors.white : AppColors.accent),
            const SizedBox(width: 4),
            Text(added ? 'تمت الإضافة' : 'إضافة',
                style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: added ? Colors.white : AppColors.accent)),
          ],
        ),
      ),
    );
  }
}