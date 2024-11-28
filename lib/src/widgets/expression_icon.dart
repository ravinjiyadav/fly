import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class ExpressionIcon extends StatelessWidget {
  final Color? bgColor;
  final String emoji;
  final String initial;
  final double size;
  final int followUpCount;
  final VoidCallback onTap;

  const ExpressionIcon({
    super.key,
    required this.emoji,
    required this.initial,
    required this.onTap,
    this.bgColor,
    this.size = 48.0,
    this.followUpCount = 0,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: InkWell(
        borderRadius: BorderRadius.circular(size),
        onTap: onTap,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              width: size,
              height: size,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: bgColor != null ? Border.all(color: bgColor!) : null,
              ),
              child: FittedBox(
                child: Text(
                  emoji,
                ),
              ),
            ),
            if (initial.isNotEmpty)
              Positioned(
                left: -2,
                top: -2,
                child: Container(
                  padding: const EdgeInsets.all(3),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: bgColor ?? Theme.of(context).colorScheme.secondary,
                  ),
                  child: Text(
                    initial.toUpperCase(),
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: Colors.white,
                          fontSize: 8,
                        ),
                  ),
                ),
              ),
            if (followUpCount > 0)
              Align(
                alignment: Alignment.bottomCenter,
                child: Transform.translate(
                  offset: const Offset(0, 6),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.primaryContainer,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          '$followUpCount',
                          style: Theme.of(context).textTheme.labelSmall,
                        ),
                        const Icon(
                          LucideIcons.messageCircleReply,
                          size: 10,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
