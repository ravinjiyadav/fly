import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import 'chat_bubble_view.dart';

class ChatListView extends StatelessWidget {
  const ChatListView({
    super.key,
    required this.entryId,
  });

  final int entryId;

  @override
  Widget build(BuildContext context) {
    final chats = [];

    return SliverList.separated(
      itemBuilder: (context, index) {
        return ChatBubbleView(message: chats[index]);
      },
      separatorBuilder: (context, index) {
        return const Gap(16);
      },
      itemCount: chats.length,
    );
  }
}
