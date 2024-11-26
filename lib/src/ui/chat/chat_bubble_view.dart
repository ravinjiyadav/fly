import 'package:flutter/material.dart';
import 'package:taskit/src/data/models/interaction/chat_message.dart';
import 'package:timeago/timeago.dart' as timeago;

class ChatBubbleView extends StatelessWidget {
  const ChatBubbleView({super.key, required this.message});

  final ChatMessage message;

  @override
  Widget build(BuildContext context) {
    EdgeInsets margin;
    bool isAuthor = message.isAuthor(1);

    if (isAuthor) {
      margin = EdgeInsets.only(left: 48, right: 16);
    } else {
      margin = EdgeInsets.only(right: 36, left: 16);
    }

    return Container(
      margin: margin,
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isAuthor
            ? Theme.of(context).colorScheme.secondaryContainer
            : Theme.of(context).colorScheme.surfaceContainer,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(12),
          topRight: Radius.circular(12),
          bottomLeft: isAuthor ? Radius.circular(12) : Radius.circular(0),
          bottomRight: isAuthor ? Radius.circular(0) : Radius.circular(12),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (!isAuthor) ...[
            Text(
              message.author.name,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: Theme.of(context).colorScheme.primary,
                  ),
            )
          ],
          Text(
            message.text,
            style: TextStyle(
              color: isAuthor
                  ? Theme.of(context).colorScheme.onSecondaryContainer
                  : Theme.of(context).colorScheme.onSurface,
            ),
          ),
          Align(
            alignment: Alignment.centerRight,
            child: Text(
              timeago.format(message.createdAt),
            ),
          ),
        ],
      ),
    );
  }
}
