import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
import 'package:taskit/src/branding/app_icons.dart';
import 'package:taskit/src/branding/widgets/app_list_tile.dart';
import 'package:taskit/src/branding/widgets/fly_list_divider.dart';
import 'package:taskit/src/branding/widgets/sheet_appbar.dart';
import 'package:taskit/src/data/constants/follow_up_start_point.dart';
import 'package:taskit/src/localization/store/localization_extension.dart';
import 'package:taskit/src/localization/store/string_key.dart';
import 'package:taskit/src/ui/settings/widgets/organization_options_view.dart';
import 'package:taskit/src/ui/settings/widgets/reset_follow_up_timer_tile.dart';
import 'package:taskit/src/utils/recase.dart';
import 'package:taskit/src/widgets/chevron_icon.dart';
import 'package:taskit/src/widgets/dc_icon.dart';

import 'tag/tag_screen.dart';
import 'widgets/language_selector.dart';
import 'widgets/profile_bordered_box.dart';
import 'widgets/theme_toggle.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const SheetAppbar(title: 'Settings'),
      body: CustomScrollView(
        slivers: [
          const OrganizationOptionsView(),
          const SliverGap(24),
          SliverToBoxAdapter(
            child: ProfileBorderedBox(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const ResetFollowUpTimerTile(),
                  const FlyListDivider.profile(),
                  AppListTile(
                    leading: const DcIcon.filled(AppIcons.members),
                    title: Text(StringKey.titleMembers.tr()),
                    trailing: const ChevronIcon.right(),
                  ),
                  const FlyListDivider.profile(),
                  AppListTile(
                    leading: const DcIcon.filled(AppIcons.tag),
                    title: Text(StringKey.titleTags.tr()),
                    trailing: const ChevronIcon.right(),
                    onTap: (){
                      showCupertinoModalBottomSheet(
                        context: context,
                        builder: (context) {
                          return  TagScreen();
                        },
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
          const SliverGap(24),
          const SliverToBoxAdapter(
            child: ProfileBorderedBox(
              child: Column(
                children: [
                  Column(
                    children: [
                      LanguageSelector(),
                      FlyListDivider.profile(),
                      ThemeToggle(),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SliverGap(24),
          SliverToBoxAdapter(
            child: ProfileBorderedBox(
              child: AppListTile(
                onTap: () {},
                leading: DcIcon.filled(AppIcons.logout,
                    color: Theme.of(context).colorScheme.error),
                title: Text(StringKey.logout.tr(),
                    style: Theme.of(context)
                        .textTheme
                        .bodyMedium
                        ?.copyWith(color: Theme.of(context).colorScheme.error)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
