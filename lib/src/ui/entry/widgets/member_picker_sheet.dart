import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
import 'package:taskit/src/branding/widgets/sheet_appbar.dart';
import 'package:taskit/src/data/models/member/member.dart';

class MemberPickerSheet extends StatefulWidget {
  const MemberPickerSheet({
    super.key,
    required this.onSelected,
  });

  final ValueChanged<List<Member>> onSelected;

  @override
  State<MemberPickerSheet> createState() => _MemberPickerSheetState();
}

class _MemberPickerSheetState extends State<MemberPickerSheet> {
  final List<Member> _members = [
    Member(
      id: 1,
      name: 'Dinesh',
    ),
    Member(
      id: 2,
      name: 'Vishal',
    ),
    Member(
      id: 3,
      name: 'Vaibhav',
    ),
    Member(
      id: 4,
      name: 'Ravindra',
    ),
    Member(
      id: 5,
      name: 'Bharat',
    ),
    Member(id: 6, name: 'Vikas'),
  ];
  List<Member> _selected = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: SheetAppbar(
        title: 'Add Members',
        actions: [
          TextButton(
            onPressed: () {
              widget.onSelected.call(_selected);
              Navigator.of(context).pop();
            },
            child: Text('Done'),
          ),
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
                  });
                },
              );
            },
            itemCount: _members.length,
          )
        ],
      ),
    );
  }
}
