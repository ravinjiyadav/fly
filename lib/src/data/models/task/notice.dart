import 'package:taskit/src/data/constants/entry_status.dart';
import 'package:taskit/src/data/models/task/entry.dart';

class Notice extends TEntry {
  final bool consentRequired;
  final bool mandatoryAcceptance;
  final String positiveActionText;
  final String negativeActionText;

  Notice({
    this.consentRequired = false,
    this.mandatoryAcceptance = false,
    this.positiveActionText = 'Accept',
    this.negativeActionText = 'Decline',
    required super.id,
    required super.title,
    super.description = '',
    required super.createdDate,
    required super.dueDate,
    super.emoticon,
    super.haveUnreadEvent = false,
    super.status = EntryStatus.open,
    super.members,
    super.searchIndex,
  });
}
