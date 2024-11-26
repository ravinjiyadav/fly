import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../app_icons.dart';
import 'app_list_tile.dart';

class AccordionListTile extends StatefulWidget {
  const AccordionListTile({
    super.key,
    required this.child,
    required this.title,
    this.leading,
    this.margin,
  });

  final Widget child;
  final Widget? leading;
  final Widget title;
  final EdgeInsets? margin;

  @override
  State<AccordionListTile> createState() => _AccordionListTileState();
}

class _AccordionListTileState extends State<AccordionListTile> {
  bool isTileOpen = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: widget.margin ?? const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          AppListTile(
            leading: widget.leading,
            title: widget.title,
            trailing: const Icon(AppIcons.downChevron)
                .animate(target: isTileOpen ? 1 : 0)
                .rotate(end: 0.5),
            onTap: () {
              setState(() {
                isTileOpen = !isTileOpen;
              });
            },
          ),
          AnimatedSwitcher(
            duration: 300.ms,
            transitionBuilder: (child, animation) {
              return SizeTransition(
                sizeFactor: animation,
                child: child,
              );
            },
            child: isTileOpen ? widget.child : const SizedBox.shrink(),
          ),
        ],
      ),
    );
  }
}
