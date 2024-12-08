import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:taskit/src/data/models/interaction/chat_message.dart';

import 'chat_bubble_view.dart';

class ChatListView extends StatelessWidget {
   ChatListView({
    super.key,
    required this.entryId,
    required this.chats,
  });

  final int entryId;
  final List<ChatMessage> chats;

  final ScrollController _scrollController = ScrollController();
  @override
  Widget build(BuildContext context) {
    final chats = this.chats;

    _scrollToEnd();

    return ListView.builder(
      controller: _scrollController,
      itemBuilder: (context, index) {
        return Container(
          margin: const EdgeInsets.only(bottom: 16),
            child: ChatBubbleView(message: chats[index]));
      },

      itemCount: chats.length,
    );
  }

  void _scrollToEnd() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.jumpTo(_scrollController.position.maxScrollExtent);
      }
    });
  }
}
