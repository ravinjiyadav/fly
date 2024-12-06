import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:gap/gap.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
import 'package:taskit/src/branding/spacings.dart';
import 'package:taskit/src/branding/widgets/accordion_list_tile.dart';
import 'package:taskit/src/branding/widgets/fly_switch.dart';
import 'package:taskit/src/data/constants/entry_status.dart';
import 'package:taskit/src/data/models/tag/tag.dart';
import 'package:taskit/src/data/models/task/entry.dart';
import 'package:taskit/src/data/models/task/task_follow_up.dart';
import 'package:taskit/src/data/requests/entry/create_notice_request.dart';
import 'package:taskit/src/data/requests/entry/create_task_request.dart';
import 'package:taskit/src/data/requests/entry/entry_member_request.dart';
import 'package:taskit/src/extensions/date_extensions.dart';
import 'package:taskit/src/localization/store/localization_extension.dart';
import 'package:taskit/src/localization/store/string_key.dart';
import 'package:taskit/src/logger/dc_logger.dart';
import 'package:taskit/src/providers/notifiers/notices_notifier.dart';
import 'package:taskit/src/providers/notifiers/tasks_notifier.dart';
import 'package:taskit/src/ui/base_consumer_state.dart';
import 'package:taskit/src/ui/entry/widgets/entry_role_view.dart';
import 'package:taskit/src/ui/entry/widgets/follow_up/follow_up_condition_picker.dart';
import 'package:taskit/src/ui/entry/widgets/member_picker_sheet.dart';
import 'package:taskit/src/ui/settings/tag/tag_view.dart';
import 'package:taskit/src/ui/settings/tag/tags_picker_sheet.dart';
import 'package:taskit/src/ui/timer_screen.dart';
import 'package:taskit/src/utils/id_generator.dart';
import 'package:taskit/src/utils/validator/name_validator.dart';

import '../../../branding/app_icons.dart';
import '../../../branding/widgets/emoticon_picker.dart';
import '../../../data/constants/emoticon.dart';
import '../../../data/constants/member_role.dart';
import '../../../data/models/member/member.dart';
import '../../../data/models/task/notice.dart';
import '../../../data/models/task/task.dart';
import '../widgets/due_date_dialog.dart';
import 'create_entry_screen_vm.dart';

class CreateEntryScreen extends ConsumerStatefulWidget {
  const CreateEntryScreen({
    super.key,
    this.entry,
  });

  final TEntry? entry;

  @override
  ConsumerState<CreateEntryScreen> createState() => _CreateEntryScreenState();
}

class _CreateEntryScreenState
    extends BaseConsumerState<CreateEntryScreen, CreateEntryScreenVm> {
  final _formKey = GlobalKey<FormState>();
  List<Member> members = [];
  DateTime dueDate = DateTime.now();
  bool isNotice = false;
  bool showToggleOption = true;
  bool consentNeeded = false;
  bool mandatoryAcceptance = false;
  TaskFollowUp taskFollowUp = const TaskFollowUp();
  Emoticon? emoticon;
  late TextEditingController titleController;
  late TextEditingController descriptionController;
  late TextEditingController positiveActionController;
  late TextEditingController negativeActionController;
  Tag? tag;
  bool onCancelTap = false;
  Task? task;
  Notice? notice;

  @override
  CreateEntryScreenVm createViewModel() => ref.read(createEntryScreenVm);

  @override
  void initState() {
    super.initState();
    showToggleOption = widget.entry == null;
    isNotice = widget.entry is Notice;
    String title = '';
    String description = '';
    String positiveActionText = '';
    String negativeActionText = '';

    if (widget.entry != null) {
      final entry = widget.entry!;
      title = entry.title;
      description = entry.description;
      emoticon = entry.emoticon;
      members = entry.members;
      dueDate = entry.dueDate;

      if (widget.entry is Task) {
        final task = widget.entry as Task;
        this.task = task;
        tag = task.tag;
        taskFollowUp = task.followUp;
      }

      if (widget.entry is Notice) {
        final notice = widget.entry as Notice;
        this.notice = notice;
        positiveActionText = notice.positiveActionText;
        negativeActionText = notice.negativeActionText;
      }
    }

    titleController = TextEditingController(text: title);
    descriptionController = TextEditingController(text: description);
    positiveActionController = TextEditingController(text: positiveActionText);
    negativeActionController = TextEditingController(text: negativeActionText);
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (bool didPop, Object? result) async {
        if (didPop) return;

        if (!onCancelTap) {
          final shouldPop = await _cleanUpScreen();
          logD('Save the draft entry');
          if (context.mounted && shouldPop) {
            Navigator.pop(context);
            return;
          }
          return;
        }

        if (context.mounted) {
          Navigator.pop(context);
        }
      },
      child: Scaffold(
        appBar: AppBar(
          actions: [
            if (showToggleOption)
              IconButton(
                onPressed: () {
                  setState(() {
                    isNotice = !isNotice;
                    if (isNotice) {
                      _changeMemberRoles();
                    }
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
                  onPressed: () {
                    onCancelTap = true;
                    Navigator.of(context).pop();
                  },
                  child: const Text('Cancel'),
                ),
              ),
              const Gap(24),
              Expanded(
                child: FilledButton(
                  onPressed: _onCreateActionTap,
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
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16),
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
                          prefixIcon: EmoticonPicker(
                            value: emoticon,
                            onPicked: (Emoticon selection) {
                              setState(() {
                                emoticon = selection;
                              });
                            },
                          ),
                        ),
                        autovalidateMode: AutovalidateMode.onUserInteraction,
                        validator: (String? value) {
                          return NameValidator(
                            minLength: 1,
                            fieldName: 'Enter Title',
                          ).validate(value);
                        },
                      ),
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
                                    color:
                                        Theme.of(context).colorScheme.outline,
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
                          FollowUpConditionPicker(
                            followUp: taskFollowUp,
                            onFollowUpChanged: (TaskFollowUp changed) {
                              setState(() {
                                taskFollowUp = changed;
                              });
                            },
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
                                  LucideIcons.tag,
                                  size: 20,
                                )),
                            title: tag == null
                                ? const Text('Add Tag')
                                : TagView(tag: tag!),
                            onTap: _showTagDialog,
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
                              margin: const EdgeInsets.symmetric(horizontal: 8),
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
                              title: const Text('Action Texts'),
                              child: Padding(
                                padding: const EdgeInsets.only(top: 8.0),
                                child: Row(
                                  children: [
                                    const Gap(16),
                                    Expanded(
                                      child: TextField(
                                        controller: positiveActionController,
                                        decoration: const InputDecoration(
                                          floatingLabelBehavior:
                                              FloatingLabelBehavior.auto,
                                          hintText: 'Accept',
                                          labelText: 'Positive',
                                        ),
                                      ),
                                    ),
                                    if (!mandatoryAcceptance) ...[
                                      const Gap(16),
                                      Expanded(
                                        child: TextField(
                                          controller: negativeActionController,
                                          decoration: const InputDecoration(
                                            floatingLabelBehavior:
                                                FloatingLabelBehavior.auto,
                                            hintText: 'Decline',
                                            labelText: 'Negative',
                                          ),
                                        ),
                                      ),
                                    ],
                                    const Gap(16),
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
                          title: const Text('Dummy Timer Screen'),
                          onTap: () {
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => TimerScreen()));
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            SliverList.builder(
              itemBuilder: (context, index) {
                final member = members[index];

                return Slidable(
                  key: UniqueKey(),
                  endActionPane: ActionPane(
                    motion: const ScrollMotion(),
                    dismissible: DismissiblePane(onDismissed: () {
                      _removeMember(member);
                    }),
                    children: [
                      SlidableAction(
                        onPressed: (_) {
                          _removeMember(member);
                        },
                        backgroundColor:
                            Theme.of(context).colorScheme.errorContainer,
                        foregroundColor:
                            Theme.of(context).colorScheme.onErrorContainer,
                        icon: AppIcons.delete,
                        label: StringKey.delete.tr(),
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
                      isNotice: isNotice,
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
      ),
    );
  }

  Future<bool?> _showBackDialog() {
    return showDialog<bool>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog.adaptive(
          title: const Text('Discard changes!'),
          content: const Text(
            'You have unsaved changes. Leave without saving?',
          ),
          actions: <Widget>[
            TextButton(
              style: TextButton.styleFrom(
                textStyle: Theme.of(context).textTheme.labelLarge,
              ),
              child: const Text('Stay'),
              onPressed: () {
                Navigator.pop(context, false);
              },
            ),
            TextButton(
              style: TextButton.styleFrom(
                textStyle: Theme.of(context).textTheme.labelLarge,
                foregroundColor: Theme.of(context).colorScheme.error,
              ),
              child: const Text('Discard'),
              onPressed: () {
                Navigator.pop(context, true);
              },
            ),
          ],
        );
      },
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

  void _removeMember(Member member) {
    setState(() {
      members.remove(member);
    });
  }

  void _changeMemberRoles() {
    setState(() {
      List<Member> list = [];
      for (final m in members) {
        list.add(m.copyWith(role: MemberRole.viewer));
      }
      members = list;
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
        return MemberPickerSheet(
          onSelected: (List<Member> members) {
            setState(() {
              this.members = members;
            });
          },
        );
      },
    );
  }

  Future<void> _showTagDialog() async {
    await TagsPicker.showAsDialog(
      context,
      selected: tag,
      onSelected: (Tag selection) {
        setState(() {
          tag = selection;
        });
      },
    );
  }

  Future<bool> _cleanUpScreen() async {
    if (widget.entry == null || widget.entry!.status == EntryStatus.draft) {
      return _createDraft();
    } else {
      if (_haveChanges()) {
        return await _showBackDialog() ?? false;
      }

      return true;
    }
  }

  Future<bool> _createDraft() async {
    if (titleController.text.isEmpty) {
      return true;
    }

    if (isNotice) {
      final currentNotice = _createNotice(notice: notice);
      ref.read(noticesProvider.notifier).addDraft(currentNotice);
      return true;
    }

    final currentTask = _createTask(task: task);

    logD(currentTask);
    ref.read(tasksProvider.notifier).addDraft(currentTask);

    return true;
  }

  bool _haveChanges() {
    if (task != null) {
      final updated = _createTask(task: task!);
      logD('Task Have Changes ${task == updated}');
      return task != updated;
    }

    if (notice != null) {
      final updated = _createNotice(notice: notice!);
      return notice != updated;
    }

    return false;
  }

  Notice _createNotice({Notice? notice}) {
    return Notice(
      id: notice?.id ?? IdGenerator.id(),
      title: titleController.text,
      description: descriptionController.text,
      createdDate: notice?.createdDate ?? DateTime.now(),
      dueDate: dueDate,
      emoticon: emoticon ?? Emoticon.neutral,
      consentRequired: consentNeeded,
      mandatoryAcceptance: mandatoryAcceptance,
      positiveActionText: positiveActionController.text,
      negativeActionText: negativeActionController.text,
      haveUnreadEvent: notice?.haveUnreadEvent ?? false,
      status: notice?.status ?? EntryStatus.draft,
      members: members,
    );
  }

  Task _createTask({Task? task}) {
    return Task(
      id: task?.id ?? IdGenerator.id(),
      title: titleController.text,
      description: descriptionController.text,
      createdDate: task?.createdDate ?? DateTime.now(),
      dueDate: dueDate,
      tag: tag,
      followUp: taskFollowUp,
      followUpCount: task?.followUpCount ?? 0,
      emoticon: emoticon ?? Emoticon.neutral,
      haveUnreadEvent: task?.haveUnreadEvent ?? false,
      status: task?.status ?? EntryStatus.draft,
      members: members,
    );
  }

  void _onCreateActionTap() {
    if (_isValidForm()) {
      final effectiveId =
          widget.entry != null && widget.entry!.status != EntryStatus.draft
              ? widget.entry!.id
              : null;

      if (isNotice) {
        final request = CreateNoticeRequest(
          id: effectiveId,
          title: titleController.text,
          description: descriptionController.text,
          dueDate: dueDate,
          consentRequired: consentNeeded,
          mandatoryAcceptance: mandatoryAcceptance,
          positiveActionText: positiveActionController.text,
          negativeActionText: negativeActionController.text,
          emoticon: (emoticon ?? Emoticon.neutral).name,
          status: (task?.status ?? EntryStatus.open).name,
          members: members
              .map((e) => EntryMemberRequest(id: e.id, role: e.role.name))
              .toList(),
        );

        viewModel.createNotice(
          request: request,
          onCreated: (String message) {
            showMessage(message);
            Navigator.of(context).pop();
          },
          onError: showErrorMessage,
        );
      } else {
        final request = CreateTaskRequest(
          id: effectiveId,
          title: titleController.text,
          description: descriptionController.text,
          dueDate: dueDate,
          tagId: tag?.id,
          followUp: FollowUpConditionRequest(
            frequencyType: taskFollowUp.frequencyType.name,
            everyDuration: taskFollowUp.everyDuration,
            weekDays: taskFollowUp.weekDays,
            dates: taskFollowUp.dates,
          ),
          emoticon: (emoticon ?? Emoticon.neutral).name,
          status: (task?.status ?? EntryStatus.open).name,
          members: members
              .map((e) => EntryMemberRequest(id: e.id, role: e.role.name))
              .toList(),
        );

        viewModel.createTask(
          request: request,
          onCreated: (String message) {
            showMessage(message);
            Navigator.of(context).pop();
          },
          onError: showErrorMessage,
        );
      }
    }
  }

  bool _isValidForm() {
    if (!_formKey.currentState!.validate()) {
      return false;
    }

    if (members.isEmpty) {
      showErrorMessage('Select members');
      return false;
    }

    return true;
  }
}
