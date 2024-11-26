import '../../constants/emoticon.dart';
import '../../constants/entry_status.dart';
import '../interaction/chat_message.dart';
import '../member/member.dart';

abstract class TEntry {
  final int id;
  final String title;
  final String description;
  final Emoticon emoticon;
  final DateTime createdDate;
  final DateTime dueDate;
  final List<Member> members;
  final EntryStatus status;
  final bool haveUnreadEvent;
  final List<ChatMessage> messages;

  const TEntry({
    required this.id,
    required this.title,
    this.description = '',
    this.emoticon = Emoticon.neutral,
    required this.createdDate,
    required this.dueDate,
    this.status = EntryStatus.open,
    this.members = const [],
    this.haveUnreadEvent = false,
    this.messages = const [],
  });
}
