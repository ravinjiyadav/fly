import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:taskit/src/data/models/member/member.dart';
import 'package:taskit/src/extensions/kt_extensions.dart';
import 'package:taskit/src/providers/box_providers.dart';

final membersProvider =
    NotifierProvider<MembersNotifier, List<Member>>(MembersNotifier.new);

class MembersNotifier extends Notifier<List<Member>> {
  @override
  List<Member> build() {
    final box = ref.read(memberBoxProvider);

    final List<Member> members = [
      Member(
        id: 1,
        name: 'Alice',
      ),
      Member(
        id: 2,
        name: 'Bob',
      ),
      Member(
        id: 3,
        name: 'Diana',
      ),
      Member(
        id: 4,
        name: 'Edward',
      ),
      Member(
        id: 5,
        name: 'Fiona',
      ),
      Member(id: 6, name: 'Charlie'),
    ];

    return [
      ...box.all(),
      ...members,
    ];
  }

  String memberName(int id) {
    return state.firstWhereOrNull((e) => e.id == id)?.name ?? '';
  }
}
