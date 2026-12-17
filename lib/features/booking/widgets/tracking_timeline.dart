import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../shared/widgets/app_card.dart';
import '../../../shared/widgets/status_tag.dart';
import '../data/tracking_step_model.dart';
import 'dot_tag.dart';

class TrackingTimeline extends StatelessWidget {
  final List<TrackingStep> steps;

  /// بيتنفذ لما المستخدم يدوس "تحميل الآن" في آخر خطوة
  final VoidCallback? onDownload;

  const TrackingTimeline({super.key, required this.steps, this.onDownload});

  bool get _ready => steps.isNotEmpty &&
      steps.last.state == TrackingStepState.done;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: const Color(0xFFE6EEFF),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(Icons.assignment_outlined,
                    size: 19, color: AppColors.accent),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text('مسار التنفيذ حتى النتيجة',
                        style: TextStyle(
                            fontFamily: 'Cairo',
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            color: AppColors.textDark)),
                    SizedBox(height: 2),
                    Text('تحديث لحظي لخطوات الفحص المخبري',
                        style:
                            TextStyle(fontSize: 12, color: AppColors.textGrey)),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              DotTag(
                text: 'جاهز للتحميل',
                tone: _ready ? TagTone.success : TagTone.neutral,
              ),
            ],
          ),
          const SizedBox(height: 16),
          for (var i = 0; i < steps.length; i++)
            _StepRow(
              step: steps[i],
              isLast: i == steps.length - 1,
              onDownload: onDownload,
            ),
        ],
      ),
    );
  }
}

class _StepRow extends StatelessWidget {
  final TrackingStep step;
  final bool isLast;
  final VoidCallback? onDownload;

  const _StepRow({
    required this.step,
    required this.isLast,
    required this.onDownload,
  });

  @override
  Widget build(BuildContext context) {
    final lineColor = step.state == TrackingStepState.done
        ? AppColors.success
        : AppColors.border;

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: 28,
            child: Column(
              children: [
                _Node(step: step),
                if (!isLast)
                  Expanded(
                    child: Container(
                      width: 2,
                      margin: const EdgeInsets.symmetric(vertical: 4),
                      color: lineColor,
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: isLast ? 0 : 16),
              child: _StepContent(step: step, onDownload: onDownload),
            ),
          ),
        ],
      ),
    );
  }
}

class _Node extends StatelessWidget {
  final TrackingStep step;
  const _Node({required this.step});

  Widget _circle({required Color fill, Color? border, required Widget child}) {
    return Container(
      width: 24,
      height: 24,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: fill,
        border: border == null ? null : Border.all(color: border),
      ),
      child: Center(child: child),
    );
  }

  @override
  Widget build(BuildContext context) {
    final done = step.state == TrackingStepState.done;

    if (step.isFinal) {
      if (done) {
        return _circle(
          fill: AppColors.success,
          child: const Icon(Icons.file_download_outlined,
              size: 14, color: Colors.white),
        );
      }
      return _circle(
        fill: AppColors.success.withOpacity(.12),
        child: Icon(Icons.file_download_outlined,
            size: 14, color: AppColors.success.withOpacity(.7)),
      );
    }

    switch (step.state) {
      case TrackingStepState.done:
        return _circle(
          fill: AppColors.success,
          child: const Icon(Icons.check, size: 14, color: Colors.white),
        );
      case TrackingStepState.active:
        return Container(
          width: 28,
          height: 28,
          decoration: BoxDecoration(
            color: AppColors.accent.withOpacity(.2),
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Container(
              width: 14,
              height: 14,
              decoration: const BoxDecoration(
                color: AppColors.accent,
                shape: BoxShape.circle,
              ),
            ),
          ),
        );
      case TrackingStepState.pending:
        return _circle(
          fill: const Color(0xFFEEF1F6),
          border: AppColors.border,
          child: const Icon(Icons.circle, size: 6, color: AppColors.textGrey),
        );
    }
  }
}

class _StepContent extends StatelessWidget {
  final TrackingStep step;
  final VoidCallback? onDownload;

  const _StepContent({required this.step, required this.onDownload});

  Widget _timeWidget(bool isActive) {
    final done = step.state == TrackingStepState.done;

    if (step.isFinal && done) {
      return GestureDetector(
        onTap: onDownload,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: AppColors.success,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Text(step.time,
              style: const TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.bold,
                  color: Colors.white)),
        ),
      );
    }
    if (isActive) return StatusTag(text: step.time, tone: TagTone.info);
    if (step.isFinal) return StatusTag(text: step.time, tone: TagTone.success);
    return Text(step.time,
        style: const TextStyle(fontSize: 12, color: AppColors.textGrey));
  }

  @override
  Widget build(BuildContext context) {
    final isActive = step.state == TrackingStepState.active;
    final isPending =
        step.state == TrackingStepState.pending && !step.isFinal;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Wrap(
                spacing: 6,
                runSpacing: 4,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Text(step.title,
                      style: TextStyle(
                          fontFamily: 'Cairo',
                          fontSize: 15,
                          fontWeight:
                              isPending ? FontWeight.w600 : FontWeight.bold,
                          color: isPending
                              ? const Color(0xFF6B7690)
                              : AppColors.textDark)),
                  if (step.tag != null && isActive)
                    _SolidTag(text: step.tag!)
                  else if (step.tag != null)
                    StatusTag(text: step.tag!, tone: TagTone.neutral),
                ],
              ),
            ),
            const SizedBox(width: 8),
            _timeWidget(isActive),
          ],
        ),
        const SizedBox(height: 6),
        if (isActive)
          _BodyBox(
            text: step.body,
            background: AppColors.primaryLight,
            borderColor: const Color(0xFFBCD2F7),
            color: AppColors.primary,
          )
        else if (step.isFinal)
          _BodyBox(
            text: step.body,
            background: AppColors.success.withOpacity(.08),
            borderColor: AppColors.success.withOpacity(.2),
            color: AppColors.textGrey,
          )
        else
          Text(step.body,
              style: const TextStyle(
                  fontSize: 13, height: 1.7, color: AppColors.textGrey)),
      ],
    );
  }
}

class _SolidTag extends StatelessWidget {
  final String text;
  const _SolidTag({required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: AppColors.accent,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(text,
          style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: Colors.white)),
    );
  }
}

class _BodyBox extends StatelessWidget {
  final String text;
  final Color background;
  final Color borderColor;
  final Color color;

  const _BodyBox({
    required this.text,
    required this.background,
    required this.borderColor,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: borderColor),
      ),
      child: Text(text,
          style: TextStyle(fontSize: 13, height: 1.7, color: color)),
    );
  }
}