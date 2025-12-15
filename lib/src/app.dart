import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:invest_suite/src/routing/app_router.dart';
import 'package:invest_suite/src/theme/app_theme.dart';
import 'package:invest_suite/src/theme/theme_provider.dart';

class InvestSuiteApp extends ConsumerWidget {
  const InvestSuiteApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final goRouter = ref.watch(goRouterProvider);
    final themeNotifier = ref.read(themeNotifierProvider.notifier);
    return MaterialApp.router(
      routerConfig: goRouter,
      title: 'Invest Suite',
      debugShowCheckedModeBanner: false,
      theme: buildRetailTheme(),
      darkTheme: buildNeobankTheme(),
      themeMode: themeNotifier.mode,
    );
  }
}
