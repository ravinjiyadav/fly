import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:taskit/src/data/constants/emoticon.dart';
import 'package:taskit/src/extensions/entry_extensions.dart';

class EmoticonPicker extends StatefulWidget {
  const EmoticonPicker({
    super.key,
    this.value,
    required this.onPicked,
  });

  final Emoticon? value;
  final ValueChanged<Emoticon> onPicked;

  @override
  State<EmoticonPicker> createState() => _EmoticonPickerState();
}

class _EmoticonPickerState extends State<EmoticonPicker> {
  Emoticon? value;

  @override
  void initState() {
    super.initState();
    value = widget.value;
  }

  @override
  Widget build(BuildContext context) {
    const options = Emoticon.values;

    return MenuAnchor(
      consumeOutsideTap: true,
      menuChildren: [
        for (final option in options)
          MenuItemButton(
            child: Text(
              option.toEmoji(),
              style: TextStyle(
                fontSize: Theme.of(context).textTheme.titleLarge?.fontSize,
              ),
            ),
            onPressed: () {
              setState(() {
                value = option;
                // widget.onChanged?.call(option);
              });
            },
          ),
      ],
      builder: (
        BuildContext context,
        MenuController controller,
        Widget? child,
      ) {
        return IconButton(
          onPressed: () {
            controller.open();
          },
          icon: value == null
              ? const Icon(LucideIcons.smilePlus)
              : Text(
                  value!.toEmoji(),
                  style: TextStyle(
                    fontSize: Theme.of(context).textTheme.titleLarge?.fontSize,
                  ),
                ),
        );
      },
    );
  }
}
