import 'package:flutter/material.dart';

class MonthView extends StatelessWidget {
  const MonthView({
    super.key,
    required this.selectedDates,
    required this.onDateSelected,
    this.height= 248,
  });

  final Set<int> selectedDates;
  final ValueChanged<int> onDateSelected;
  final double height;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      child: Padding(
        padding: const EdgeInsets.only(left: 64, right: 8),
        child: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 7, // 7 columns for days of the week
            mainAxisSpacing: 4,
            crossAxisSpacing: 4,
          ),
          itemCount: 31,
          itemBuilder: (context, index) {
            final date = index + 1;
            final isSelected = selectedDates.contains(date);

            return GestureDetector(
              onTap: () => onDateSelected(date),
              child: Container(
                decoration: BoxDecoration(
                  color: isSelected
                      ? Theme.of(context).colorScheme.primary
                      : Theme.of(context).colorScheme.surface,
                  shape: BoxShape.circle,
                ),
                alignment: Alignment.center,
                child: Text(
                  '$date',
                  style: TextStyle(
                    color: isSelected
                        ? Colors.white
                        : Theme.of(context).colorScheme.onSurface,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
