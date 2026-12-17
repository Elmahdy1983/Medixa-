import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../shared/widgets/app_card.dart';
import '../../../shared/widgets/status_tag.dart';
import '../data/archive_item_model.dart';
import 'pdf_button.dart';

class ArchiveTile extends StatelessWidget {
  final ArchiveItem item;
  final VoidCallback onOpen;
  final VoidCallback onDownload;

  const ArchiveTile({
    super.key,
    required this.item,
    required this.onOpen,
    required this.onDownload,
  });

  StatusTag get _statusTag {
    switch (item.status) {
      case ArchiveStatus.ready:
        return const StatusTag(text: 'جاهز', tone: TagTone.success);
      case ArchiveStatus.review:
        return const StatusTag(text: 'للمراجعة', tone: TagTone.warning);
      case ArchiveStatus.approved:
        return const StatusTag(text: 'معتمد', tone: TagTone.success);
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onOpen,
      child: AppCard(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            _IconBox(style: item.iconStyle),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Wrap(
                    spacing: 8,
                    runSpacing: 4,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Text(item.title,
                          style: const TextStyle(
                              fontFamily: 'Cairo',
                              fontSize: 15.5,
                              fontWeight: FontWeight.bold,
                              color: AppColors.textDark)),
                      _statusTag,
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(item.details,
                      style: const TextStyle(
                          fontSize: 12.5,
                          height: 1.5,
                          color: AppColors.textGrey)),
                ],
              ),
            ),
            const SizedBox(width: 8),
            PdfButton(label: 'PDF', compact: true, onTap: onDownload),
            const SizedBox(width: 4),
            // في الـ RTL الأيقونة دي بتنقلب وبتشاور ناحية الشمال
            const Icon(Icons.chevron_right,
                size: 22, color: AppColors.textGrey),
          ],
        ),
      ),
    );
  }
}

class _IconBox extends StatelessWidget {
  final ArchiveIconStyle style;
  const _IconBox({required this.style});

  @override
  Widget build(BuildContext context) {
    final Color background;
    final Color foreground;
    final IconData icon;

    switch (style) {
      case ArchiveIconStyle.blue:
        background = const Color(0xFFE6EEFF);
        foreground = AppColors.accent;
        icon = Icons.science_outlined;
        break;
      case ArchiveIconStyle.amber:
        background = AppColors.warningLight;
        foreground = AppColors.warning;
        icon = Icons.science_outlined;
        break;
      case ArchiveIconStyle.grey:
        background = const Color(0xFFEEF1F6);
        foreground = const Color(0xFF55627C);
        icon = Icons.description_outlined;
        break;
    }

    return Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(13),
      ),
      child: Icon(icon, size: 22, color: foreground),
    );
  }
}