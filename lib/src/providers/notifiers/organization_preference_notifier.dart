import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:taskit/src/data/models/organization/organization_preference.dart';

final organizationPreferenceProvider =
    NotifierProvider<OrganizationPreferenceNotifier, OrganizationPreference>(
        OrganizationPreferenceNotifier.new);

class OrganizationPreferenceNotifier extends Notifier<OrganizationPreference> {
  @override
  OrganizationPreference build() {
    return const OrganizationPreference();
  }

  set resetFollowUpTimerOnReply(bool flag) =>
      state = state.copyWith(resetFollowUpTimerOnReply: flag);
}
