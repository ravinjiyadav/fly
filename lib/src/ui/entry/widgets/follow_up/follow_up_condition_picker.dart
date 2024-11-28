import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:gap/gap.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:taskit/src/data/constants/frequency_type.dart';
import 'package:taskit/src/data/models/task/task_follow_up.dart';
import 'package:taskit/src/ui/entry/widgets/follow_up/days_widget.dart';
import 'package:taskit/src/ui/entry/widgets/follow_up/month_view.dart';
import 'package:taskit/src/utils/recase.dart';

class FollowUpConditionPicker extends StatefulWidget {
  const FollowUpConditionPicker({
    super.key,
    required this.onFollowUpChanged,
    required this.followUp,
  });

  final ValueChanged<TaskFollowUp> onFollowUpChanged;
  final TaskFollowUp followUp;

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
  Set<int> selectedWeekDays = {};

  Set<int> selectedDates = {};

  @override
  void initState() {
    super.initState();
    frequency = widget.followUp.frequencyType;

    if (widget.followUp.frequencyType
        case FrequencyType.hour || FrequencyType.day) {
      selectedHour = widget.followUp.everyDuration;
    }

    if (widget.followUp.frequencyType == FrequencyType.week) {
      selectedWeekDays = widget.followUp.weekDays.toSet();
    }

    if (widget.followUp.frequencyType == FrequencyType.month) {
      selectedDates = widget.followUp.dates.toSet();
    }

    if (selectedWeekDays.isEmpty) {
      selectedWeekDays.add(0);
    }
    if (selectedDates.isEmpty) {
      selectedDates.add(DateTime.now().day);
    }
  }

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
                      _createFollowUp();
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
                        _createFollowUp();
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
        ),
        AnimatedSwitcher(
          duration: 400.ms,
          transitionBuilder: (child, animation) {
            return SizeTransition(
              sizeFactor: animation,
              child: child,
            );
          },
          child: switch (frequency) {
            FrequencyType.week => Padding(
                padding: const EdgeInsets.only(left: 60),
                child: DaysWidget(
                  onDaySelected: toggleSelection,
                  selectedDays: selectedWeekDays,
                ),
              ),
            FrequencyType.month => MonthView(
                selectedDates: selectedDates,
                onDateSelected: toggleDateSelection,
              ),
            _ => const SizedBox.shrink(),
          },
        ),
      ],
    );
  }

  void _createFollowUp() {
    widget.onFollowUpChanged.call(TaskFollowUp(
      frequencyType: frequency,
      everyDuration: selectedHour,
      weekDays: selectedWeekDays.toList(),
      dates: selectedDates.toList(),
    ));
  }

  void toggleSelection(int index) {
    setState(() {
      // Only allow deselection if there's more than one selected day
      if (selectedWeekDays.contains(index)) {
        if (selectedWeekDays.length > 1) {
          selectedWeekDays.remove(index);
        }
      } else {
        selectedWeekDays.add(index);
      }
      _createFollowUp();
    });
  }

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
      _createFollowUp();
    });
  }
}
