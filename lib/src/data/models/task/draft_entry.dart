import 'package:taskit/src/data/constants/emoticon.dart';
import 'package:taskit/src/data/constants/entry_type.dart';

import '../../constants/entry_status.dart';
import '../interaction/chat_message.dart';
import '../member/member.dart';
import '../tag/tag.dart';
import 'follow_up_frequency.dart';

class DraftEntry {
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

  final EntryType entryType;

  // task
  final FollowUpFrequency followUp;
  final Tag? tag;
  final int followUpCount;

  //notice
  final bool consentRequired;
  final bool mandatoryAcceptance;
  final String positiveActionText;
  final String negativeActionText;

  const DraftEntry({
    this.entryType = EntryType.task,
    this.id = -1,
    this.title = '',
    this.description = '',
    this.emoticon = Emoticon.neutral,
    required this.createdDate,
    required this.dueDate,
    this.status = EntryStatus.open,
    this.members = const [],
    this.haveUnreadEvent = false,
    this.messages = const [],
    // task
    this.tag,
    this.followUp = const FollowUpFrequency(),
    this.followUpCount = 0,
    // notice
    this.consentRequired = false,
    this.mandatoryAcceptance = false,
    this.positiveActionText = 'Accept',
    this.negativeActionText = 'Decline',
  });
}
