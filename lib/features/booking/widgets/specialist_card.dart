import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../shared/widgets/app_card.dart';
import '../../../shared/widgets/status_tag.dart';
import '../data/specialist_model.dart';

class SpecialistCard extends StatelessWidget {
  final SpecialistModel specialist;
  final VoidCallback onCall;
  final VoidCallback onChat;

  const SpecialistCard({
    super.key,
    required this.specialist,
    required this.onCall,
    required this.onChat,
  });

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: const [
              Expanded(
                child: Text('أخصائي السحب المنزلي المعين',
                    style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textGrey)),
              ),
              SizedBox(width: 8),
              Flexible(child: StatusTag(text: 'فريق ميديكسا المتنقل')),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              const _Avatar(),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Wrap(
                      spacing: 6,
                      runSpacing: 4,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Text(specialist.name,
                            style: const TextStyle(
                                fontFamily: 'Cairo',
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: AppColors.textDark)),
                        const StatusTag(
                          text: 'معتمد ومعقم',
                          icon: Icons.check,
                          tone: TagTone.success,
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        // الدور بيتلف على كذا سطر زي التصميم
                        ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 56),
                          child: Text(specialist.role,
                              style: const TextStyle(
                                  fontSize: 13, color: AppColors.textGrey)),
                        ),
                        const SizedBox(width: 6),
                        const Icon(Icons.circle,
                            size: 3, color: Color(0xFFB8C2D6)),
                        const SizedBox(width: 6),
                        const Icon(Icons.star, size: 15, color: Colors.amber),
                        const SizedBox(width: 3),
                        Text('${specialist.rating}',
                            style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                                color: AppColors.textDark)),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              _CircleAction(icon: Icons.phone_outlined, onTap: onCall),
              const SizedBox(width: 8),
              _CircleAction(icon: Icons.chat_bubble_outline, onTap: onChat),
            ],
          ),
        ],
      ),
    );
  }
}

class _Avatar extends StatelessWidget {
  const _Avatar();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 54,
      height: 54,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Center(
            child: Container(
              padding: const EdgeInsets.all(2),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.accent, width: 2),
              ),
              child: const CircleAvatar(
                radius: 21,
                backgroundColor: Color(0xFF2563EB),
                child: Icon(Icons.person, size: 24, color: Colors.white),
              ),
            ),
          ),
          PositionedDirectional(
            bottom: 2,
            end: 2,
            child: Container(
              width: 13,
              height: 13,
              decoration: BoxDecoration(
                color: AppColors.success,
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 2),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CircleAction extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  const _CircleAction({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 38,
        height: 38,
        decoration: BoxDecoration(
          color: const Color(0xFFE6EEFF),
          shape: BoxShape.circle,
          border: Border.all(color: const Color(0xFFBCD2F7)),
        ),
        child: Icon(icon, size: 18, color: AppColors.accent),
      ),
    );
  }
}