import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:taskit/src/data/models/tag/tag.dart';
import 'package:taskit/src/extensions/kt_extensions.dart';
import 'package:taskit/src/providers/box_providers.dart';

import '../../data/models/interaction/chat_message.dart';

final chatProvider =
NotifierProvider<ChatNotifier, List<ChatMessage>>(ChatNotifier.new);

class ChatNotifier extends Notifier<List<ChatMessage>> {
  @override
  List<ChatMessage> build() {
   // final box = ref.read(tagBoxProvider);



    List<ChatMessage> chats = [
      ChatMessage(id: 1, text: "Hello", createdAt: DateTime.now(), author: true),
      ChatMessage(id: 1, text: "Hi I am receiver h r u", createdAt: DateTime.now(), author: false),
      ChatMessage(id: 1, text: "Good Morning", createdAt: DateTime.now(), author: false)
    ];

    return [
      ...chats,
    ];
  }



  void addChat(ChatMessage chat) {
    state = [...state, chat];
  }




}
