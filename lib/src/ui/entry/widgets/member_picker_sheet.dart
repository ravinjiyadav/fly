import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
import 'package:taskit/src/branding/widgets/sheet_appbar.dart';
import 'package:taskit/src/data/models/member/member.dart';
import 'package:taskit/src/providers/notifiers/members_notifier.dart';

class MemberPickerSheet extends ConsumerStatefulWidget {
  const MemberPickerSheet({
    super.key,
    required this.onSelected,
    this.selected = const [],
  });

  final ValueChanged<List<Member>> onSelected;
  final List<Member> selected;

  @override
  ConsumerState<MemberPickerSheet> createState() => _MemberPickerSheetState();
}

class _MemberPickerSheetState extends ConsumerState<MemberPickerSheet> {
  late final List<Member> _members;
  final Set<Member> _selected = {};
  bool showClear = false;

  @override
  void initState() {
    super.initState();
    _members = ref.read(membersProvider);
    _selected.addAll(widget.selected);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: SheetAppbar(
        title: 'Add Members',
        actions: [
          // TextButton(
          //   onPressed: () {
          //     widget.onSelected.call(_selected.toList());
          //     Navigator.of(context).pop();
          //   },
          //   child: Text('Done'),
          // ),
        ],
      ),
      body: CustomScrollView(
        controller: ModalScrollController.of(context),
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        slivers: [
          SliverList.builder(
            itemBuilder: (context, index) {
              final member = _members[index];

              return ListTile(
                dense: true,
                title: Text(member.name),
                trailing: _selected.contains(member)
                    ? const Icon(
                        LucideIcons.check,
                        size: 20,
                      )
                    : null,
                onTap: () {
                  setState(() {
                    if (_selected.contains(member)) {
                      _selected.remove(member);
                    } else {
                      _selected.add(member);
                    }
                    showClear = _selected.length == _members.length;
                  });
                },
              );
            },
            itemCount: _members.length,
          )
        ],
      ),
      bottomNavigationBar: BottomAppBar(
        height: kToolbarHeight,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            TextButton(
              onPressed: () {
                setState(() {
                  if (showClear) {
                    _selected.clear();
                  } else {
                    _selected.addAll(_members);
                  }
                  showClear = _selected.length == _members.length;
                });
              },
              child: showClear ? Text('Clear') : Text('Select All'),
            ),
            TextButton(
              onPressed: () {
                widget.onSelected.call(_selected.toList());
                Navigator.of(context).pop();
              },
              child: Text('Done'),
            ),
          ],
        ),
      ),
    );
  }
}
