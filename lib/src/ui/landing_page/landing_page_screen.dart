import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
import 'package:taskit/src/branding/app_icons.dart';
import 'package:taskit/src/data/constants/emoticon.dart';
import 'package:taskit/src/data/models/filters/filter.dart';
import 'package:taskit/src/providers/notifiers/view_options_notifier.dart';
import 'package:taskit/src/router/route_paths.dart';
import 'package:taskit/src/ui/landing_page/metric_bar.dart';
import 'package:taskit/src/ui/landing_page/task_list_view.dart';
import 'package:taskit/src/ui/landing_page/widget/filter_grouping_icon.dart';
import 'package:taskit/src/ui/landing_page/widget/org_header_title.dart';
import 'package:taskit/src/ui/settings/profile_screen.dart';
import 'package:taskit/src/utils/app_haptics.dart';

import '../../branding/app_colors.dart';

class LandingPageScreen extends StatefulWidget {
  const LandingPageScreen({super.key});

  @override
  State<LandingPageScreen> createState() => _LandingPageScreenState();
}

class _LandingPageScreenState extends State<LandingPageScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: OrgHeaderTitle(onTap: _openProfileScreen),
        actions: [
          Consumer(
            builder: (context,ref,child) {
              return IconButton(
                onPressed: () {
                  ref.read(viewOptionsProvider.notifier).filter = Filter(
                    emoticon: FilterOption(include: true, options: [
                      Emoticon.happy,
                      Emoticon.dislike,
                    ])
                  );
                },
                icon: const Icon(
                  LucideIcons.sparkles,
                  color: Colors.teal,
                ),
              );
            }
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          context.pushNamed(RoutePath.createEntry);
        },
        child: const Icon(LucideIcons.circleFadingPlus),
      ),
      bottomNavigationBar: const MetricBar(),
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            const SliverGap(16),
            const SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.only(left: 16, right: 8),
                child: Row(
                  children: [
                    Expanded(
                        child: CupertinoSearchTextField(
                      placeholder: 'Search By Task name, content, etc.',
                    )),
                    Gap(8),
                    FilterGroupingIcon(),
                  ],
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: ListTile(
                leading: const SizedBox(
                  width: 40,
                  height: 48,
                  child: Icon(AppIcons.notice),
                ),
                horizontalTitleGap: 8,
                title: Text(
                  'Notices',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                ),
                trailing: Text(
                  '1',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColors.green,
                      ),
                ),
                onTap: () {
                  AppHaptics.buttonPress();
                  context.pushNamed(RoutePath.notices);
                },
              ),
            ),
            const SliverToBoxAdapter(
              child: Divider(
                indent: 64,
                height: 8,
              ),
            ),
            const TaskListView(),
          ],
        ),
      ),
    );
  }

  void _openProfileScreen() {
    showCupertinoModalBottomSheet(
      context: context,
      builder: (BuildContext context) {
        return const ProfileScreen();
      },
    );
  }
}
