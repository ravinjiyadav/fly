import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:taskit/src/extensions/string_extensions.dart';
import 'package:taskit/src/providers/notifiers/organizations_notifier.dart';
import 'package:taskit/src/widgets/chevron_icon.dart';

class OrgHeaderTitle extends ConsumerWidget {
  const OrgHeaderTitle({
    super.key,
    required this.onTap,
  });

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final org = ref.watch(currentOrganizationProvider);

    return InkWell(
      onTap: onTap,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircleAvatar(
            radius: 16,
            child: Text(
              org?.name.initials() ?? 'AB',
              style: Theme.of(context).textTheme.labelSmall,
            ),
          ),
          const Gap(8),
          Text(org?.name ?? 'Organization'),
          const Gap(2),
          const ChevronIcon(),
        ],
      ),
    );
  }
}
