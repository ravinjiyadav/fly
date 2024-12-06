import 'package:equatable/equatable.dart';

class OrganizationPreference extends Equatable {
  final bool resetFollowUpTimerOnReply;

  const OrganizationPreference({this.resetFollowUpTimerOnReply = false});

  @override
  List<Object?> get props => [resetFollowUpTimerOnReply];

  OrganizationPreference copyWith({bool? resetFollowUpTimerOnReply}) {
    return OrganizationPreference(
      resetFollowUpTimerOnReply:
          resetFollowUpTimerOnReply ?? this.resetFollowUpTimerOnReply,
    );
  }
}
