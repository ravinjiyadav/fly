import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:gap/gap.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:taskit/src/data/constants/frequency_type.dart';
import 'package:taskit/src/utils/recase.dart';

class FollowUpConditionPicker extends StatefulWidget {
  const FollowUpConditionPicker({super.key});

  @override
  State<FollowUpConditionPicker> createState() =>
      _FollowUpConditionPickerState();
}

class _FollowUpConditionPickerState extends State<FollowUpConditionPicker> {
  List<int> hours = [
    1,
    2,
    3,
    4,
    5,
    6,
    7,
    8,
    9,
    10,
    11,
    12,
    13,
    14,
    15,
    16,
    17,
    18,
    19,
    24
  ];
  int selectedHour = 1;

  List<FrequencyType> frequencies = FrequencyType.values;
  FrequencyType frequency = FrequencyType.hour;

  List<int> weekDays = [1, 2, 3, 4, 5, 6, 7];
  List<int> selectedWeekDays = [];

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ListTile(
          dense: true,
          leading: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surfaceContainerLow,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                LucideIcons.messageCircleReply,
                size: 20,
              )),
          title: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('Frequency'),
              SizedBox(
                width: 80,
                child: CupertinoPicker(
                  magnification: 1.22,
                  squeeze: 1.2,
                  useMagnifier: true,
                  itemExtent: 32,
                  // This sets the initial item.
                  scrollController: FixedExtentScrollController(
                    initialItem: frequencies.indexOf(frequency),
                  ),
                  onSelectedItemChanged: (int selectedItem) {
                    setState(() {
                      frequency = frequencies[selectedItem];
                    });
                  },
                  children: List<Widget>.generate(
                    FrequencyType.values.length,
                    (int index) {
                      return Center(
                        child: Text(
                          frequencies[index].name.titleCase,
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      );
                    },
                  ),
                ),
              ),
              const Gap(8),
              if (frequency == FrequencyType.day ||
                  frequency == FrequencyType.hour) ...[
                const Text('Every'),
                SizedBox(
                  width: 56,
                  child: CupertinoPicker(
                    magnification: 1.2,
                    squeeze: 1.2,
                    useMagnifier: true,
                    itemExtent: 28,
                    // This sets the initial item.
                    scrollController: FixedExtentScrollController(
                      initialItem: selectedHour,
                    ),
                    // This is called when selected item is changed.
                    onSelectedItemChanged: (int selectedItem) {
                      setState(() {
                        selectedHour = selectedItem;
                      });
                    },
                    children: List<Widget>.generate(
                      hours.length,
                      (int index) {
                        return Center(
                            child: Text(
                          hours[index].toString(),
                          style: Theme.of(context).textTheme.bodyMedium,
                        ));
                      },
                    ),
                  ),
                ),
              ],
            ],
          ),
          // onTap: () {
          //   Navigator.of(context)
          //       .push(MaterialPageRoute(builder: (_) {
          //     return const CustomScreen();
          //   }));
          // },
        ),
        AnimatedSwitcher(
          duration: 400.ms,
          transitionBuilder: (child, animation) {
            return SizeTransition(
              sizeFactor: animation,
              child: child,
            );
          },
          child: frequency == FrequencyType.week
              ? Padding(
                  padding: const EdgeInsets.only(left: 60),
                  child: DaySelectionWidget(),
                )
              : const SizedBox.shrink(),
        ),
        AnimatedSwitcher(
          duration: 300.ms,
          transitionBuilder: (child, animation) {
            return SizeTransition(
              sizeFactor: animation,
              child: child,
            );
          },
          child: frequency == FrequencyType.month
              ? SizedBox(
                  height: 248,
                  child: MonthlyDateSelectionWidget(),
                )
              : const SizedBox.shrink(),
        ),
        // Flexible(
        //   child: Text.rich(
        //     TextSpan(text: 'On Every ', children: [
        //       TextSpan(
        //         text: 'Mon,Tue,Wed,Thur,Fri,Sat',
        //         style: Theme.of(context).textTheme.bodyMedium?.copyWith(
        //           color: Theme.of(context).colorScheme.primary,
        //         ),
        //       )
        //     ]),
        //   ),
        // )
      ],
    );
  }
}

class DaySelectionWidget extends StatefulWidget {
  @override
  _DaySelectionWidgetState createState() => _DaySelectionWidgetState();
}

class _DaySelectionWidgetState extends State<DaySelectionWidget> {
  final List<String> days = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];
  final List<String> fullDays = [
    'Monday',
    'Tuesday',
    'Wednesday',
    'Thursday',
    'Friday',
    'Saturday',
    'Sunday'
  ];
  Set<int> selectedDays = {0}; // Initially select "M" (Monday)

  void toggleSelection(int index) {
    setState(() {
      // Only allow deselection if there's more than one selected day
      if (selectedDays.contains(index)) {
        if (selectedDays.length > 1) {
          selectedDays.remove(index);
        }
      } else {
        selectedDays.add(index);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        separatorBuilder: (context, index) {
          return Gap(4);
        },
        itemBuilder: (context, index) {
          final isSelected = selectedDays.contains(index);
          return GestureDetector(
            onTap: () => toggleSelection(index),
            child: Container(
              height: 32,
              width: 32,
              alignment: Alignment.center,
              margin: EdgeInsets.symmetric(horizontal: 4),
              padding: EdgeInsets.all(8),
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

class MonthlyDateSelectionWidget extends StatefulWidget {
  @override
  _MonthlyDateSelectionWidgetState createState() =>
      _MonthlyDateSelectionWidgetState();
}

class _MonthlyDateSelectionWidgetState
    extends State<MonthlyDateSelectionWidget> {
  // Days in the month (for simplicity, let's assume 31 days)
  final int daysInMonth = 31;

  // Set to keep track of selected dates
  Set<int> selectedDates = {11, 15}; // Initial selection for example

  // Function to toggle date selection
  void toggleDateSelection(int date) {
    setState(() {
      if (selectedDates.contains(date)) {
        // Ensure at least one date is selected
        if (selectedDates.length > 1) {
          selectedDates.remove(date);
        }
      } else {
        selectedDates.add(date);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 64, right: 8),
      child: GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 7, // 7 columns for days of the week
          mainAxisSpacing: 4,
          crossAxisSpacing: 4,
        ),
        itemCount: daysInMonth,
        itemBuilder: (context, index) {
          final date = index + 1;
          final isSelected = selectedDates.contains(date);

          return GestureDetector(
            onTap: () => toggleDateSelection(date),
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
    );
  }
}
