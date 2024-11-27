import 'package:flex_color_scheme/flex_color_scheme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taskit/src/router/router.dart';

import 'branding/app_theme.dart';
import 'localization/delegates/app_string_localizations_delegate.dart';
import 'localization/delegates/specified_localization_delegate.dart';
import 'localization/store/string_store.dart';
import 'providers/notifiers/app_settings_notifier.dart';

class TaskitApp extends ConsumerStatefulWidget {
  const TaskitApp({super.key});

  @override
  ConsumerState<TaskitApp> createState() => _TaskitAppState();
}

class _TaskitAppState extends ConsumerState<TaskitApp> {
  @override
  void initState() {
    super.initState();
    // FirebaseMessagingHelper.firebaseMsgInit(ref);
  }

  @override
  Widget build(BuildContext context) {
    final router = ref.watch(routerProvider);

    final appSettings = ref.watch(appSettingsProvider);
    final locale = appSettings.locale;

    final theme = AppTheme.instance.light();
    final darkTheme = AppTheme.instance.dark();

    final currentTheme =
        appSettings.themeMode == ThemeMode.light ? theme : darkTheme;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: FlexColorScheme.themedSystemNavigationBar(
        null,
        systemNavigationBarColor: currentTheme.colorScheme.surface,
        nullContextBrightness: appSettings.themeMode == ThemeMode.light
            ? Brightness.light
            : Brightness.dark,
      ),
      child: ScreenUtil(
        options: const ScreenUtilOptions(
          designSize: Size(375, 812),
        ),
        child: MaterialApp.router(
          onGenerateTitle: (_) => "Fly",
          locale: locale,
          localizationsDelegates: [
            SpecifiedLocalizationDelegate(locale),
            const AppStringLocalizationsDelegate(),
            GlobalCupertinoLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
          ],
          supportedLocales: StringStore.strings.keys
              .toList()
              .map((langCode) => Locale.fromSubtags(languageCode: langCode))
              .toList(),
          debugShowCheckedModeBanner: false,
          themeMode: appSettings.themeMode,
          theme: theme,
          darkTheme: darkTheme,
          routeInformationParser: router.routeInformationParser,
          routerDelegate: router.routerDelegate,
          routeInformationProvider: router.routeInformationProvider,
        ),
      ),
    );
  }
}
