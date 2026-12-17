import 'package:flutter/material.dart';
import '../data/test_model.dart';
import 'filter_pill.dart';

class CategoryChips extends StatelessWidget {
  final TestCategory selected;
  final ValueChanged<TestCategory> onChanged;

  const CategoryChips({
    super.key,
    required this.selected,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          for (final category in TestCategory.values)
            Padding(
              padding: const EdgeInsetsDirectional.only(end: 8),
              child: FilterPill(
                text: category.label,
                selected: category == selected,
                solid: true,
                onTap: () => onChanged(category),
              ),
            ),
        ],
      ),
    );
  }
}