import 'dart:io';

import 'package:flutter/material.dart';
import 'package:taskit/src/data/models/interaction/chat_message.dart';
import 'package:timeago/timeago.dart' as timeago;

class ChatBubbleView extends StatelessWidget {
  const ChatBubbleView({super.key, required this.message});

  final ChatMessage message;

  @override
  Widget build(BuildContext context) {
    EdgeInsets margin;
    bool isAuthor = message.author;

    if (isAuthor) {
      margin = const EdgeInsets.only(left: 48, right: 16);
    } else {
      margin = const EdgeInsets.only(right: 48, left: 16);
    }

    return Align(
      alignment: isAuthor ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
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
          crossAxisAlignment:
              isAuthor ? CrossAxisAlignment.end : CrossAxisAlignment.start,
          children: [
            if (!isAuthor) ...[
              Container(
                margin: const EdgeInsets.only(bottom: 5),
                child: Text(
                  //  message.author.name,
                  "Author Name",
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                ),
              )
            ],
            if (message.imageUrl != null) Image.file(File(message.imageUrl!)),
            if (message.doc != null && message.doc != "") ...[
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.insert_drive_file, // Document icon
                    color: Theme.of(context).colorScheme.primary,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    message.doc!.split("/").last,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).colorScheme.onSurface,
                    ),
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                  ),
                ],
              ),
              const SizedBox(height: 8),
            ],
            Text(
              message.text,
              style: TextStyle(
                color: isAuthor
                    ? Theme.of(context).colorScheme.onSecondaryContainer
                    : Theme.of(context).colorScheme.onSurface,
              ),
            ),
            Text(
              timeago.format(message.createdAt),
            ),
          ],
        ),
      ),
    );
  }
}
