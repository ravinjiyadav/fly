import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:taskit/src/branding/app_icons.dart';
import 'package:taskit/src/router/route_paths.dart';
import 'package:taskit/src/ui/landing_page/metric_bar.dart';
import 'package:taskit/src/ui/landing_page/task_list_view.dart';
import 'package:taskit/src/utils/app_haptics.dart';
import 'package:taskit/src/widgets/time_ago_widget.dart';

import '../../branding/app_colors.dart';
import 'metric_item_view.dart';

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
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircleAvatar(
              child: Text(
                'AB',
                style: Theme.of(context).textTheme.labelSmall,
              ),
              radius: 16,
            ),
            Gap(8),
            Text('Zoyo'),
            Gap(2),
            Icon(
              AppIcons.downChevron,
              size: 20,
            ),
          ],
        ),
        actions: [
          IconButton(
              onPressed: () {},
              icon: Icon(
                LucideIcons.sparkles,
                color: Colors.teal,
              ))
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
            SliverGap(16),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.only(left: 16, right: 8),
                child: Row(
                  children: [
                    Expanded(
                        child: CupertinoSearchTextField(
                      placeholder: 'Search By Task name, content, etc.',
                    )),
                    Gap(8),
                    IconButton(
                        onPressed: () {},
                        icon: Icon(LucideIcons.slidersVertical))
                  ],
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: ListTile(
                leading: SizedBox(
                    width: 40, height: 48, child: Icon(LucideIcons.megaphone)),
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
            SliverToBoxAdapter(
              child: Divider(
                indent: 64,
                height: 8,
              ),
            ),
            TaskListView(),
          ],
        ),
      ),
    );
  }
}
