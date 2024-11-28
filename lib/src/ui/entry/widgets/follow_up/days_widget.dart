import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class DaysWidget extends StatelessWidget {
  const DaysWidget({
    super.key,
    required this.onDaySelected,
    required this.selectedDays,
    this.days = const ['M', 'T', 'W', 'T', 'F', 'S', 'S'],
  });

  final ValueChanged<int> onDaySelected;
  final Set<int> selectedDays;
  final List<String> days;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        separatorBuilder: (context, index) {
          return const Gap(4);
        },
        itemBuilder: (context, index) {
          final isSelected = selectedDays.contains(index);
          return GestureDetector(
            onTap: () => onDaySelected(index),
            child: Container(
              height: 32,
              width: 32,
              alignment: Alignment.center,
              margin: const EdgeInsets.symmetric(horizontal: 4),
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: isSelected
                    ? Theme.of(context).colorScheme.primary
                    : Theme.of(context).colorScheme.surface,
                shape: BoxShape.circle,
                border: Border.all(
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
              child: Text(
                days[index],
                style: TextStyle(
                  fontSize: 14,
                  color: isSelected
                      ? Colors.white
                      : Theme.of(context).colorScheme.onSurface,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          );
        },
        itemCount: days.length,
      ),
    );
  }
}
