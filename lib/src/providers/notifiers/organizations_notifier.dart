import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:taskit/src/data/models/organization/organization.dart';

final organizationsProvider =
    NotifierProvider<OrganizationsNotifier, List<Organization>>(
        OrganizationsNotifier.new);

final currentOrganizationProvider =
    StateProvider.autoDispose<Organization?>((ref) {
  final organizations = ref.watch(organizationsProvider);

  if (organizations.isEmpty) {
    return null;
  }

  return organizations.firstWhere((e) => e.selected,
      orElse: () => organizations.first);
});

class OrganizationsNotifier extends Notifier<List<Organization>> {
  @override
  List<Organization> build() {
    final org = Organization(id: 1, name: 'Zoyo', selected: true);
    final org1 = Organization(id: 2, name: 'Zybra', selected: false);

    return [org,org1];
  }
}
