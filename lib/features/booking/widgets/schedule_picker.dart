import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/utils/formatters.dart';
import '../../../shared/widgets/app_card.dart';

class SchedulePicker extends StatefulWidget {
  final String title;

  /// كل الأيام المتاحة (الشاشة بتعرض 3 في كل مرة وبتتنقل بالأسهم)
  final List<DateTime> days;
  final DateTime selectedDay;
  final List<String> slots;
  final String selectedSlot;
  final ValueChanged<DateTime> onDayChanged;
  final ValueChanged<String> onSlotChanged;

  const SchedulePicker({
    super.key,
    required this.title,
    required this.days,
    required this.selectedDay,
    required this.slots,
    required this.selectedSlot,
    required this.onDayChanged,
    required this.onSlotChanged,
  });

  @override
  State<SchedulePicker> createState() => _SchedulePickerState();
}

class _SchedulePickerState extends State<SchedulePicker> {
  static const _perPage = 3;

  int _page = 0;
  bool _forward = true;

  int get _pageCount =>
      math.max(1, (widget.days.length / _perPage).ceil());
  bool get _canPrev => _page > 0;
  bool get _canNext => _page < _pageCount - 1;

  List<DateTime> get _visible {
    final start = _page * _perPage;
    final end = math.min(start + _perPage, widget.days.length);
    return widget.days.sublist(start, end);
  }

  void _go(int delta) {
    setState(() {
      _forward = delta > 0;
      _page += delta;
    });
  }

  @override
  Widget build(BuildContext context) {
    final visible = _visible;

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.calendar_month_outlined,
                  size: 19, color: AppColors.accent),
              const SizedBox(width: 8),
              Expanded(
                child: Text(widget.title,
                    style: const TextStyle(
                        fontFamily: 'Cairo',
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textDark)),
              ),
            ],
          ),
          const SizedBox(height: 14),
          const _Label('اليوم المفضل:'),
          const SizedBox(height: 8),
          Row(
            children: [
              // في الـ RTL: السهم اللي على اليمين بيرجّع، واللي على الشمال بيقدّم
              _ArrowButton(
                icon: Icons.chevron_left,
                enabled: _canPrev,
                onTap: () => _go(-1),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 250),
                  transitionBuilder: (child, animation) => FadeTransition(
                    opacity: animation,
                    child: SlideTransition(
                      position: Tween<Offset>(
                        begin: Offset(_forward ? .15 : -.15, 0),
                        end: Offset.zero,
                      ).animate(animation),
                      child: child,
                    ),
                  ),
                  child: Row(
                    key: ValueKey<int>(_page),
                    children: [
                      for (var i = 0; i < visible.length; i++)
                        Expanded(
                          child: Padding(
                            padding: EdgeInsetsDirectional.only(
                                start: i == 0 ? 0 : 8),
                            child: _DayCard(
                              day: visible[i],
                              selected: Formatters.sameDay(
                                  visible[i], widget.selectedDay),
                              onTap: () => widget.onDayChanged(visible[i]),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 8),
              _ArrowButton(
                icon: Icons.chevron_right,
                enabled: _canNext,
                onTap: () => _go(1),
              ),
            ],
          ),
          const SizedBox(height: 14),
          const _Label('الفترة الصباحية:'),
          const SizedBox(height: 8),
          Row(
            children: [
              for (var i = 0; i < widget.slots.length; i++)
                Expanded(
                  child: Padding(
                    padding: EdgeInsetsDirectional.only(start: i == 0 ? 0 : 8),
                    child: _SlotChip(
                      text: widget.slots[i],
                      selected: widget.slots[i] == widget.selectedSlot,
                      onTap: () => widget.onSlotChanged(widget.slots[i]),
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Label extends StatelessWidget {
  final String text;
  const _Label(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(text,
        style: const TextStyle(fontSize: 13, color: AppColors.textGrey));
  }
}

class _ArrowButton extends StatelessWidget {
  final IconData icon;
  final bool enabled;
  final VoidCallback onTap;

  const _ArrowButton({
    required this.icon,
    required this.enabled,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: enabled ? onTap : null,
      behavior: HitTestBehavior.opaque,
      child: Container(
        width: 30,
        height: 30,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: enabled ? const Color(0xFFE6EEFF) : const Color(0xFFF1F4F9),
          border: Border.all(
            color: enabled ? const Color(0xFFBCD2F7) : AppColors.border,
          ),
        ),
        child: Icon(icon,
            size: 19,
            color: enabled ? AppColors.accent : const Color(0xFFB8C2D6)),
      ),
    );
  }
}

class _DayCard extends StatelessWidget {
  final DateTime day;
  final bool selected;
  final VoidCallback onTap;

  const _DayCard({
    required this.day,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(vertical: 12),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: selected ? AppColors.accent : AppColors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
              color: selected ? AppColors.accent : AppColors.border),
        ),
        child: Column(
          children: [
            Text(Formatters.dayName(day),
                style: TextStyle(
                    fontFamily: 'Cairo',
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: selected ? Colors.white : AppColors.textDark)),
            const SizedBox(height: 2),
            Text(Formatters.dayCaption(day),
                style: TextStyle(
                    fontSize: 12,
                    color: selected ? Colors.white70 : AppColors.textGrey)),
          ],
        ),
      ),
    );
  }
}

class _SlotChip extends StatelessWidget {
  final String text;
  final bool selected;
  final VoidCallback onTap;

  const _SlotChip({
    required this.text,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(vertical: 12),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: selected ? const Color(0xFFE6EFFF) : AppColors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: selected ? AppColors.accent : AppColors.border,
            width: selected ? 1.5 : 1,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (selected) ...[
              const Icon(Icons.check_circle,
                  size: 14, color: AppColors.accent),
              const SizedBox(width: 4),
            ],
            Text(text,
                style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: selected
                        ? const Color(0xFF1D4ED8)
                        : AppColors.textDark)),
          ],
        ),
      ),
    );
  }
}