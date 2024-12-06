import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:taskit/src/branding/app_colors.dart';
import 'package:taskit/src/branding/app_icons.dart';
import 'package:taskit/src/branding/widgets/app_list_tile.dart';
import 'package:taskit/src/localization/store/localization_extension.dart';
import 'package:taskit/src/localization/store/string_key.dart';
import 'package:taskit/src/providers/notifiers/app_settings_notifier.dart';
import 'package:taskit/src/widgets/dc_icon.dart';

class ThemeToggle extends ConsumerWidget {
  const ThemeToggle({
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appSettings = ref.read(appSettingsProvider);
    ThemeMode currentThemeMode = appSettings.themeMode;

    // Check if the theme is dark (based on system or user setting)
    bool isDarkMode = currentThemeMode == ThemeMode.dark ||
        (currentThemeMode == ThemeMode.system &&
            MediaQuery.of(context).platformBrightness == Brightness.dark);

    return AppListTile(
      leading: const DcIcon.filled(
        AppIcons.brightness,
      ),
      title: Text(
        StringKey.titleTheme.tr(),
        style: Theme.of(context).textTheme.bodyMedium,
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          DcIcon(
            isDarkMode ? AppIcons.moon : AppIcons.sun,
            color: isDarkMode
                ? AppColors.yellow
                : Theme.of(context).colorScheme.onSurface,
          ),
          const Gap(8),
          Text(isDarkMode ? 'Dark' : 'Light'),
          const Gap(8),
          const DcIcon(AppIcons.upDownChevron,size: 16),
        ],
      ),
      onTap: () {
        ref
            .read(appSettingsProvider.notifier)
            .changeThemeMode(isDarkMode ? ThemeMode.light : ThemeMode.dark);
      },
    );
  }
}
