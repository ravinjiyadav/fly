import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:taskit/src/branding/app_icons.dart';
import 'package:taskit/src/branding/widgets/app_list_tile.dart';
import 'package:taskit/src/localization/store/localization_extension.dart';
import 'package:taskit/src/localization/store/string_key.dart';
import 'package:taskit/src/providers/notifiers/app_settings_notifier.dart';
import 'package:taskit/src/widgets/chevron_icon.dart';
import 'package:taskit/src/widgets/dc_icon.dart';

class LanguageSelector extends ConsumerWidget {
  const LanguageSelector({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appSetting = ref.read(appSettingsProvider.notifier);

    return MenuAnchor(
      consumeOutsideTap: true,
      alignmentOffset: Offset(MediaQuery.sizeOf(context).width -100,0),
      menuChildren: [
        for (final entry in appSetting.languages.entries)
          MenuItemButton(
            child: Text(entry.value),
            onPressed: () {
              final selectedLocale = Locale(entry.key);
              appSetting.changeLocale(selectedLocale);
            },
          ),
      ],
      builder:
          (BuildContext context, MenuController controller, Widget? child) {
        return AppListTile(
          dense: false,
          leading: const DcIcon.filled(AppIcons.languages),
          title: Text(
            StringKey.titleLanguage.tr(),
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          onTap: controller.open,
          trailing: const ChevronIcon.right(),
        );
      },
    );
  }
}
