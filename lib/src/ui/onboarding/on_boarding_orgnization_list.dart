import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sliver_tools/sliver_tools.dart';
import 'package:taskit/src/branding/widgets/bordered_box.dart';
import 'package:taskit/src/ui/landing_page/landing_page_screen.dart';

import 'create_organization_screen.dart';

class OnBoardingOrganizationList extends StatefulWidget {
  const OnBoardingOrganizationList({super.key});

  @override
  State<OnBoardingOrganizationList> createState() =>
      _OnBoardingOrganizationListState();
}

class _OnBoardingOrganizationListState
    extends State<OnBoardingOrganizationList> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverGap(kToolbarHeight * 2),
          SliverToBoxAdapter(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Icon(LucideIcons.flameKindling, size: 48),
                Gap(16),
                Text(
                  'Choose Organization',
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
              ],
            ),
          ),
          SliverGap(16),
          SliverStack(children: [
            SliverPositioned.fill(
                child: BorderedBox(
              margin: EdgeInsets.symmetric(horizontal: 16),
              child: SizedBox(),
            )),
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              sliver: MultiSliver(children: [
                SliverList.separated(
                  itemBuilder: (context, index) {
                    return ListTile(
                      dense: true,
                      onTap: () {
                        Navigator.of(context)
                            .push(MaterialPageRoute(builder: (_) {
                          return const LandingPageScreen();
                        }));
                      },
                      leading: CircleAvatar(
                        radius: 14,
                        child: Text(
                          'AV',
                          style: Theme.of(context).textTheme.labelSmall,
                        ),
                      ),
                      title: Text('Org$index'),
                      subtitle: Text('${5*index+1} members'),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          // TaskRoleView(role: member.role),
                          // Icon(
                          //   LucideIcons.chevronDown,
                          //   size: 16,
                          //   color: Theme.of(context).colorScheme.primary,
                          // ),
                        ],
                      ),
                    );
                  },
                  itemCount: 2,
                  separatorBuilder: (BuildContext context, int index) {
                    return Divider(height: 1, indent: 56);
                  },
                ),
                SliverList.list(
                  children: [
                    Divider(height: 1, indent: 56),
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
                            LucideIcons.packagePlus,
                            size: 20,
                          )),
                      title: Text('Create Organization'),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          // TaskRoleView(role: member.role),
                          // Icon(
                          //   LucideIcons.chevronDown,
                          //   size: 16,
                          //   color: Theme.of(context).colorScheme.primary,
                          // ),
                        ],
                      ),
                      onTap: () {
                        Navigator.of(context)
                            .push(MaterialPageRoute(builder: (_) {
                          return CreateOrganizationScreen();
                        }));
                      },
                    ),
                    Divider(height: 1, indent: 56),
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
                            LucideIcons.blocks,
                            size: 20,
                          )),
                      title: Text('Join Organization'),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          // TaskRoleView(role: member.role),
                          // Icon(
                          //   LucideIcons.chevronDown,
                          //   size: 16,
                          //   color: Theme.of(context).colorScheme.primary,
                          // ),
                        ],
                      ),
                    ),
                  ],
                ),
              ]),
            ),
          ]),
        ],
      ),
    );
  }
}
