import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:invest_suite/src/common_widgets/exceptions/error_page.dart';
import 'package:invest_suite/src/features/portfolio/presentation/portfolio_screen.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'app_router.g.dart';

enum AppRoute { portfolio }

final _rootNavigatorKey = GlobalKey<NavigatorState>();

@Riverpod(keepAlive: true)
GoRouter goRouter(GoRouterRef ref) {
  return GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: '/portfolio',
    debugLogDiagnostics: true,
    routes: [
      GoRoute(
        path: '/portfolio',
        name: AppRoute.portfolio.name,
        pageBuilder: (context, state) => NoTransitionPage(
          child: PortfolioScreen(),
        ),
        //TODO define a route to inspect each portfolio item
        // routes: [
        //   GoRoute(
        //     path: '/:id',
        //     pageBuilder: (context, state) => NoTransitionPage(
        //       child: PortfolioScreen(),
        //     ),
        //   ),
        // ],
      ),
    ],
    errorBuilder: (context, state) => const ErrorPage(),
  );
}
