import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:savfin/views/app_view.dart';
import 'package:savfin/views/home_view.dart';
import 'package:savfin/views/analysis_view.dart';
import 'package:savfin/views/saving_view.dart';
import 'package:savfin/views/investment_view.dart';
import 'package:savfin/views/profile_view.dart';

final _routerKey = GlobalKey<NavigatorState>();

class AppRoutes {
  AppRoutes._();

  static const String home = '/';
  static const String discover = '/discover';
  static const String search = '/search';
  static const String note = '/note';
  static const String profile = '/profile';
}

final router = GoRouter(
  navigatorKey: _routerKey,
  initialLocation: AppRoutes.home,
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) =>
          AppView(navigationShell: navigationShell),
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: AppRoutes.home,
              builder: (context, state) => const HomeView(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: AppRoutes.discover,
              builder: (context, state) => const AnalysisView(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: AppRoutes.search,
              builder: (context, state) => const SavingView(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: AppRoutes.note,
              builder: (context, state) => const InvestmentView(),
            ),
          ],
        ),
      ],
    ),
    // Profil sayfası ayrı bir rota olarak ekleniyor
    GoRoute(
      path: AppRoutes.profile,
      builder: (context, state) => const ProfileView(),
    ),
  ],
);
