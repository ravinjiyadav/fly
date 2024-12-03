import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sliver_tools/sliver_tools.dart';
import 'package:taskit/src/branding/app_icons.dart';
import 'package:taskit/src/branding/widgets/app_list_tile.dart';
import 'package:taskit/src/branding/widgets/fly_list_divider.dart';
import 'package:taskit/src/extensions/string_extensions.dart';
import 'package:taskit/src/providers/notifiers/organizations_notifier.dart';
import 'package:taskit/src/ui/entry/notice/detail/notice_information_sheet.dart';
import 'package:taskit/src/ui/onboarding/create_organization_screen.dart';
import 'package:taskit/src/ui/settings/widgets/profile_bordered_box.dart';
import 'package:taskit/src/utils/recase.dart';
import 'package:taskit/src/widgets/dc_icon.dart';

class OrganizationOptionsView extends ConsumerWidget {
  const OrganizationOptionsView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentOrg = ref.watch(currentOrganizationProvider);
    final organizations = ref.watch(organizationsProvider);

    return MultiSliver(
      children: [
        const SliverGap(16),
        SliverStack(
          children: [
            const SliverPositioned.fill(
              child: ProfileBorderedBox(
                child: SizedBox(),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
              sliver: MultiSliver(children: [
                if (currentOrg != null) ...[
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      const DcIcon.filled(LucideIcons.flameKindling, size: 32),
                      const Gap(16),
                      Flexible(
                        child: Text(
                          currentOrg.name,
                          style: Theme.of(context).textTheme.bodyLarge,
                        ),
                      ),
                    ],
                  ),
                  const Divider(),
                ],
                if (organizations.length > 1) ...[
                  SliverList.separated(
                    itemBuilder: (context, index) {
                      final org = organizations[index];

                      return AppListTile(
                        horizontalTitleGap: 16,
                        onTap: () {},
                        leading: CircleAvatar(
                          radius: 16,
                          child: Text(
                            org.name.initials().toUpperCase(),
                            style: Theme.of(context).textTheme.labelSmall,
                          ),
                        ),
                        title: Text(org.name),
                      );
                    },
                    itemCount: organizations.length,
                    separatorBuilder: (BuildContext context, int index) {
                      return const FlyListDivider.profile();
                    },
                  ),
                ],
                SliverList.list(
                  children: [
                    const Gap(16),
                    ListTile(
                      dense: true,
                      leading: const DcIcon.filled(AppIcons.createOrg),
                      title: const Text('Create Organization'),
                      onTap: () {
                        Navigator.of(context)
                            .push(MaterialPageRoute(builder: (_) {
                          return const CreateOrganizationScreen();
                        }));
                      },
                    ),
                    const Divider(height: 1, indent: 56),
                    ListTile(
                      dense: true,
                      leading: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color:
                              Theme.of(context).colorScheme.surfaceContainerLow,
                          shape: BoxShape.circle,
                        ),
                        child: const DcIcon(LucideIcons.blocks),
                      ),
                      title: const Text('Join Organization'),
                    ),
                  ],
                ),
              ]),
            ),
          ],
        ),
      ],
    );
  }
}
