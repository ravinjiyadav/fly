import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:gap/gap.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
import 'package:taskit/src/branding/spacings.dart';
import 'package:taskit/src/branding/widgets/accordion_list_tile.dart';
import 'package:taskit/src/branding/widgets/fly_switch.dart';
import 'package:taskit/src/data/models/tag/tag.dart';
import 'package:taskit/src/data/models/task/entry.dart';
import 'package:taskit/src/extensions/date_extensions.dart';
import 'package:taskit/src/ui/entry/widgets/entry_role_view.dart';
import 'package:taskit/src/ui/entry/widgets/follow_up_condition_picker.dart';
import 'package:taskit/src/ui/entry/widgets/member_picker_sheet.dart';

import '../../../branding/app_icons.dart';
import '../../../branding/widgets/emoticon_picker.dart';
import '../../../data/constants/emoticon.dart';
import '../../../data/constants/member_role.dart';
import '../../../data/models/member/member.dart';
import '../../../data/models/notice/notice.dart';
import '../../../data/models/task/task.dart';
import '../widgets/due_date_dialog.dart';

class CreateEntryScreen extends StatefulWidget {
  const CreateEntryScreen({
    super.key,
    this.entry,
  });

  final TEntry? entry;

  @override
  State<CreateEntryScreen> createState() => _CreateEntryScreenState();
}

class _CreateEntryScreenState extends State<CreateEntryScreen> {
  List<Member> members = [];
  DateTime dueDate = DateTime.now();
  bool isNotice = false;
  bool showToggleOption = true;
  bool consentNeeded = false;
  bool mandatoryAcceptance = false;
  Emoticon? emoticon;
  late TextEditingController titleController;
  late TextEditingController descriptionController;
  late TextEditingController positiveActionController;
  late TextEditingController negativeActionController;
  Tag? tag;

  @override
  void initState() {
    super.initState();
    showToggleOption = widget.entry == null;
    isNotice = widget.entry is Notice;
    String title = '';
    String description = '';
    String positiveActionText = '';
    String negativeActionText = '';

    if (widget.entry is Task) {
      final task = widget.entry as Task;

      title = task.title;
      description = task.description;
      emoticon = task.emoticon;
      members = task.members;
      dueDate = task.dueDate;
      tag = task.tag;
    }

    if (widget.entry is Notice) {
      final notice = widget.entry as Notice;

      title = notice.title;
      description = notice.description;
      emoticon = notice.emoticon;
      members = notice.members;
      dueDate = notice.dueDate;
      positiveActionText = notice.positiveActionText;
      negativeActionText = notice.negativeActionText;
    }

    titleController = TextEditingController(text: title);
    descriptionController = TextEditingController(text: description);
    positiveActionController = TextEditingController(text: positiveActionText);
    negativeActionController = TextEditingController(text: negativeActionText);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          if (showToggleOption)
            IconButton(
              onPressed: () {
                setState(() {
                  isNotice = !isNotice;
                });
              },
              icon: Icon(
                isNotice ? AppIcons.task : AppIcons.notice,
                color: Theme.of(context).colorScheme.secondary,
              ),
            ),
        ],
      ),
      bottomNavigationBar: BottomAppBar(
        child: Row(
          children: [
            Expanded(
              child: OutlinedButton(
                onPressed: () {},
                child: const Text('Cancel'),
              ),
            ),
            const Gap(24),
            Expanded(
              child: FilledButton(
                onPressed: () {},
                child: const Text('Create'),
              ),
            ),
          ],
        ),
      ),
      body: CustomScrollView(
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        slivers: [
          SliverGap(context.topGap),
          SliverToBoxAdapter(
            child: Column(
              children: [
                Row(
                  children: [
                    EmoticonPicker(
                      value: emoticon,
                      onPicked: (Emoticon selection) {
                        emoticon = selection;
                      },
                    ),
                    Expanded(
                      child: TextFormField(
                        controller: titleController,
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                        decoration: InputDecoration(
                          hintText: 'Title',
                          hintStyle: Theme.of(context)
                              .textTheme
                              .titleLarge
                              ?.copyWith(
                                color: Theme.of(context).colorScheme.outline,
                              ),
                          border: InputBorder.none,
                          enabledBorder: InputBorder.none,
                          focusedBorder: InputBorder.none,
                        ),
                      ),
                    ),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: TextFormField(
                        controller: descriptionController,
                        style: Theme.of(context).textTheme.bodyLarge,
                        keyboardType: TextInputType.text,
                        minLines: 1,
                        maxLines: 10,
                        decoration: InputDecoration(
                          hintText: 'Add Description',
                          hintStyle: Theme.of(context)
                              .textTheme
                              .bodyLarge
                              ?.copyWith(
                                color: Theme.of(context).colorScheme.outline,
                              ),
                          border: InputBorder.none,
                          enabledBorder: InputBorder.none,
                          focusedBorder: InputBorder.none,
                        ),
                      ),
                    ),
                    ListTile(
                      dense: true,
                      leading: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: Theme.of(context)
                                .colorScheme
                                .surfaceContainerLow,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            LucideIcons.calendar,
                            size: 20,
                          )),
                      title: Text(dueDate.displayFormat()),
                      onTap: _showMyDialog,
                    ),
                    if (!isNotice) ...[
                      FollowUpConditionPicker(),
                      ListTile(
                        dense: true,
                        leading: Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: Theme.of(context)
                                  .colorScheme
                                  .surfaceContainerLow,
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              LucideIcons.tag,
                              size: 20,
                            )),
                        title: const Text('Add Tag'),
                        onTap: _showMembersDialog,
                      ),
                    ],
                    if (isNotice) ...[
                      ListTile(
                        dense: true,
                        leading: Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: Theme.of(context)
                                  .colorScheme
                                  .surfaceContainerLow,
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.assignment_outlined,
                              size: 20,
                            )),
                        title: const Text('Consent Needed'),
                        trailing: FlySwitch(
                          value: consentNeeded,
                          onChanged: (bool changed) {
                            _onConsentToggled();
                          },
                        ),
                        onTap: _onConsentToggled,
                      ),
                      if (consentNeeded) ...[
                        ListTile(
                          dense: true,
                          leading: Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: Theme.of(context)
                                    .colorScheme
                                    .surfaceContainerLow,
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                LucideIcons.signature,
                                size: 20,
                              )),
                          title: const Text('Mandatory Acceptance'),
                          trailing: FlySwitch(
                            value: mandatoryAcceptance,
                            onChanged: (bool changed) {
                              _onAcceptanceToggled();
                            },
                          ),
                          onTap: _onAcceptanceToggled,
                        ),
                        AccordionListTile(
                          margin: EdgeInsets.symmetric(horizontal: 8),
                          leading: Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: Theme.of(context)
                                    .colorScheme
                                    .surfaceContainerLow,
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                LucideIcons.wholeWord,
                                size: 20,
                              )),
                          title: Text('Action Texts'),
                          child: Padding(
                            padding: const EdgeInsets.only(top: 8.0),
                            child: Row(
                              children: [
                                Gap(16),
                                Expanded(
                                    child: TextField(
                                  decoration: InputDecoration(
                                      floatingLabelBehavior:
                                          FloatingLabelBehavior.auto,
                                      hintText: 'Accept',
                                      labelText: 'Positive'),
                                )),
                                if (!mandatoryAcceptance) ...[
                                  Gap(16),
                                  Expanded(
                                      child: TextField(
                                    decoration: InputDecoration(
                                        floatingLabelBehavior:
                                            FloatingLabelBehavior.auto,
                                        hintText: 'Decline',
                                        labelText: 'Negative'),
                                  )),
                                ],
                                Gap(16),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ],
                    ListTile(
                      dense: true,
                      leading: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: Theme.of(context)
                                .colorScheme
                                .surfaceContainerLow,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            LucideIcons.userRoundPlus,
                            size: 20,
                          )),
                      title: const Text('Add Members'),
                      onTap: _showMembersDialog,
                    ),
                  ],
                ),
              ],
            ),
          ),
          SliverList.builder(
            itemBuilder: (context, index) {
              final member = members[index];

              return Slidable(
                key: UniqueKey(),
                endActionPane: ActionPane(
                  motion: const ScrollMotion(),
                  dismissible: DismissiblePane(onDismissed: () {}),
                  children: [
                    SlidableAction(
                      onPressed: (_){},
                      backgroundColor: Theme.of(context).colorScheme.errorContainer,
                      foregroundColor:  Theme.of(context).colorScheme.onErrorContainer,
                      icon: AppIcons.delete,
                      label: 'Delete',
                    ),
                  ],
                ),
                child: ListTile(
                  dense: true,
                  leading: CircleAvatar(
                    radius: 14,
                    child: Text(
                      member.name.characters.take(2).toString().toUpperCase(),
                      style: Theme.of(context).textTheme.labelSmall,
                    ),
                  ),
                  title: Text(member.name),
                  trailing: MemberRoleView(
                    role: member.role,
                    onChanged: (MemberRole changed) {
                      setState(() {
                        members.removeAt(index);
                        members.insert(index, member.copyWith(role: changed));
                      });
                    },
                  ),
                ),
              );
            },
            itemCount: members.length,
          ),
        ],
      ),
    );
  }

  void _onAcceptanceToggled() {
    setState(() {
      mandatoryAcceptance = !mandatoryAcceptance;
    });
  }

  void _onConsentToggled() {
    setState(() {
      consentNeeded = !consentNeeded;
    });
  }

  Future<void> _showMyDialog() async {
    return showDialog<void>(
      context: context,
      barrierDismissible: true,
      barrierColor: Colors.black87,
      builder: (BuildContext context) {
        return DueDateDialog(
          onDateSelected: (DateTime dateTime) {
            setState(() {
              dueDate = dateTime;
            });
          },
        );
      },
    );
  }

  Future<void> _showMembersDialog() async {
    showCupertinoModalBottomSheet(
        context: context,
        builder: (context) {
          return MemberPickerSheet(onSelected: (List<Member> members) {
            setState(() {
              this.members = members;
            });
          });
        });
  }
}
