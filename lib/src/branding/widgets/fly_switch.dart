import 'package:flutter/material.dart';

class FlySwitch extends StatefulWidget {
  const FlySwitch({super.key, required this.value, required this.onChanged});

  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  State<FlySwitch> createState() => _FlySwitchState();
}

class _FlySwitchState extends State<FlySwitch> {
  late bool value;

  @override
  void initState() {
    super.initState();
    value = widget.value;
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    value = widget.value;
  }

  @override
  void didUpdateWidget(covariant FlySwitch oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.value != widget.value) {
      value = widget.value;
    }
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 44,
      height: 36,
      child: Align(
        alignment: Alignment.centerRight,
        child: FittedBox(
          alignment: Alignment.centerRight,
          child: Switch(
            value: value,
            onChanged: (bool flag) {
              setState(() {
                value = flag;
                widget.onChanged.call(flag);
              });
            },
          ),
        ),
      ),
    );
  }
}
