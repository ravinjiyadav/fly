import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:taskit/src/data/models/task/task.dart';
import 'package:taskit/src/ui/entry/create/create_entry_screen.dart';
import 'package:taskit/src/ui/entry/notice/detail/notice_detail_screen.dart';
import 'package:taskit/src/ui/entry/notice/list/notice_list_screen.dart';
import 'package:taskit/src/ui/entry/task/task_detail_screen.dart';
import 'package:taskit/src/ui/entry/task/task_history_screen.dart';
import 'package:taskit/src/ui/landing_page/landing_page_screen.dart';

import '../data/models/task/entry.dart';
import '../data/models/task/notice.dart';
import '../ui/onboarding/splash/splash_screen_view.dart';
import 'page_routes/material_with_modal_page_route_page.dart';
import 'route_paths.dart';

final routerProvider =
    NotifierProvider<RouterNotifier, GoRouter>(RouterNotifier.new);

class RouterNotifier extends Notifier<GoRouter> {
  @override
  GoRouter build() {
    return GoRouter(
      initialLocation: '/',
      redirect: (BuildContext context, GoRouterState state) {
        // write not logged in logic if needed
        return null;
      },
      errorBuilder: (context, state) => Scaffold(
        body: Center(
          child: Text('${state.error}'),
        ),
      ),
      observers: [
        // TODO(Dinesh): use this once firebase and sentry setup done
        // ...AnalyticsManager.instance.analyticsObservers(),
        // ...CrashReporterManager.instance.observers(),
      ],
      routes: [
        GoRoute(
          path: RoutePath.splashScreen,
          name: RoutePath.splashScreen,
          builder: (BuildContext context, GoRouterState state) {
            return const SplashScreenView();
          },
        ),
        GoRoute(
          path: RoutePath.landingPage,
          name: RoutePath.landingPage,
          pageBuilder: (context, state) {
            return const MaterialWithModalsPageRoutePage(
              name: RoutePath.landingPage,
              child: LandingPageScreen(),
            );
          },
        ),
        GoRoute(
          path: RoutePath.createEntry,
          name: RoutePath.createEntry,
          pageBuilder: (context, state) {
            final entry = state.extra as TEntry?;
            return MaterialWithModalsPageRoutePage(
              name: RoutePath.createEntry,
              child: CreateEntryScreen(entry: entry),
            );
          },
        ),
        GoRoute(
          path: RoutePath.taskDetail,
          name: RoutePath.taskDetail,
          pageBuilder: (context, state) {
            return MaterialWithModalsPageRoutePage(
              name: RoutePath.taskDetail,
              child: TaskDetailScreen(task: state.extra as Task),
            );
          },
        ),
        GoRoute(
          path: RoutePath.taskHistory,
          name: RoutePath.taskHistory,
          pageBuilder: (context, state) {
            return const MaterialWithModalsPageRoutePage(
              name: RoutePath.taskHistory,
              child: TaskHistoryScreen(),
            );
          },
        ),
        GoRoute(
          path: RoutePath.notices,
          name: RoutePath.notices,
          builder: (BuildContext context, GoRouterState state) {
            return const NoticeListScreen();
          },
        ),
        GoRoute(
          path: RoutePath.noticeDetail,
          name: RoutePath.noticeDetail,
          pageBuilder: (context, state) {
            return MaterialWithModalsPageRoutePage(
              name: RoutePath.noticeDetail,
              child: NoticeDetailScreen(notice: state.extra as Notice),
            );
          },
        ),
        // GoRoute(
        //   path: RoutePaths.appSettingsPage,
        //   name: RoutePaths.appSettingsPage,
        //   builder: (context, state) {
        //     return const AppSettingPage();
        //   },
        // ),
      ],
    );
  }
}
