import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../data/chat_message_model.dart';

class ChatBubble extends StatelessWidget {
  final ChatMessage message;
  const ChatBubble({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    final isUser = message.isUser;
    final maxWidth = MediaQuery.of(context).size.width * 0.78;

    return Align(
      alignment: isUser
          ? AlignmentDirectional.centerEnd
          : AlignmentDirectional.centerStart,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: Column(
          crossAxisAlignment:
              isUser ? CrossAxisAlignment.end : CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: isUser ? AppColors.accent : AppColors.white,
                border: isUser ? null : Border.all(color: AppColors.border),
                borderRadius: BorderRadiusDirectional.only(
                  topStart: const Radius.circular(16),
                  topEnd: const Radius.circular(16),
                  bottomStart: Radius.circular(isUser ? 16 : 4),
                  bottomEnd: Radius.circular(isUser ? 4 : 16),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(message.text,
                      style: TextStyle(
                          fontSize: 14,
                          height: 1.7,
                          color: isUser ? Colors.white : AppColors.textDark)),
                  if (message.tests.isNotEmpty) ...[
                    const SizedBox(height: 10),
                    _TestsCard(tests: message.tests),
                  ],
                  if (message.footer != null) ...[
                    const SizedBox(height: 10),
                    Text(message.footer!,
                        style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                            color: AppColors.accent)),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 3),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(message.timeText,
                    style: const TextStyle(
                        fontSize: 10, color: AppColors.textGrey)),
                if (isUser) ...[
                  const SizedBox(width: 4),
                  const Icon(Icons.done_all,
                      size: 12, color: AppColors.accent),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _TestsCard extends StatelessWidget {
  final List<String> tests;
  const _TestsCard({required this.tests});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: AppColors.primaryLight,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: const [
              Icon(Icons.science_outlined, size: 14, color: AppColors.primary),
              SizedBox(width: 6),
              Expanded(
                child: Text('تحاليل شائعة ممكن تناقشها مع طبيبك:',
                    style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primary)),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              for (final t in tests)
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: Text(t,
                      style: const TextStyle(
                          fontSize: 11, color: AppColors.textDark)),
                ),
            ],
          ),
        ],
      ),
    );
  }
}