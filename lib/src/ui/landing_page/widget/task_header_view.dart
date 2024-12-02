import 'package:flutter/material.dart';
import 'package:flutter_sticky_header/flutter_sticky_header.dart';
import 'package:taskit/src/data/constants/emoticon.dart';
import 'package:taskit/src/data/models/member/member.dart';
import 'package:taskit/src/data/models/tag/tag.dart';
import 'package:taskit/src/utils/recase.dart';

class TaskHeaderView extends StatelessWidget {
  const TaskHeaderView({
    super.key,
    required this.state,
    this.header,
  });

  final dynamic header;
  final SliverStickyHeaderState state;

  @override
  Widget build(BuildContext context) {
    String label = _buildLabel(header);

    TextStyle? textStyle;
    Color? color;
    if (state.isPinned) {
      color = Theme.of(context).colorScheme.surfaceContainer;
      textStyle = Theme.of(context).textTheme.bodyLarge?.copyWith(
            fontWeight: FontWeight.w700,
            color: Theme.of(context).colorScheme.onSurface,
          );
    } else {
      color = Theme.of(context).scaffoldBackgroundColor;
      textStyle = Theme.of(context).textTheme.bodyLarge?.copyWith(
            fontWeight: FontWeight.w600,
            color: Theme.of(context).colorScheme.onTertiaryContainer,
          );
    }

    return Container(
      height: 48,
      color: color.withOpacity(1.0 - state.scrollPercentage),
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      alignment: Alignment.centerLeft,
      child: Text(
        label,
        style: textStyle,
      ),
    );
  }

  String _buildLabel(dynamic header) {
    if (header is Emoticon) {
      return header.name.titleCase;
    }

    if (header is Member) {
      return header.name;
    }

    if (header is Tag) {
      return header.label;
    }

    return '#Tag';
  }
}
