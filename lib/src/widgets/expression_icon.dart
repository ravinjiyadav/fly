import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:taskit/src/data/constants/emoticon.dart';
import 'package:taskit/src/extensions/entry_extensions.dart';

class ExpressionIcon extends StatelessWidget {
  final Color? bgColor;
  final Emoticon emoji;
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
              alignment: Alignment.center,
              // child: DcIcon(emoji.toIcon(),size: 24),
              child: Text(
                emoji.toEmoji(),
                style: TextStyle(fontSize: size * 0.7, height: 1),
              ),
            ),
            if (initial.isNotEmpty)
              Positioned(
                left: -2,
                top: -2,
                child: Container(
                  width: 16,
                  height: 16,
                  alignment: Alignment.center,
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

class EmojiPainter extends CustomPainter {
  final String emoji;
  final double size;

  EmojiPainter(this.emoji, {this.size = 24.0});

  @override
  void paint(Canvas canvas, Size size) {
    final textPainter = TextPainter(
      text: TextSpan(
        text: emoji,
        style: TextStyle(fontSize: this.size),
      ),
      textDirection: TextDirection.ltr,
    );
    textPainter.layout();
    textPainter.paint(canvas, Offset.zero);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class EmojiIcon extends StatelessWidget {
  final String emoji;
  final double size;

  const EmojiIcon({
    Key? key,
    required this.emoji,
    this.size = 24.0,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(size, size),
      painter: EmojiPainter(emoji, size: size),
    );
  }
}
