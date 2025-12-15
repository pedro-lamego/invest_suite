import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:invest_suite/src/features/portfolio/data/portfolio_providers.dart';
import 'package:invest_suite/src/features/portfolio/presentation/portfolio_screen.dart';
import 'package:invest_suite/src/theme/app_theme.dart';
import 'package:invest_suite/src/theme/theme_provider.dart';

import '../test_doubles.dart';

void main() {
  testWidgets('theme switch toggles between retail and neobank', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          portfolioStreamProvider.overrideWith(
            (ref) => Stream.value(buildSampleSnapshot()),
          ),
        ],
        child: Consumer(
          builder: (context, ref, _) {
            final appTheme = ref.watch(themeNotifierProvider);
            final themeMode =
                appTheme == AppTheme.retail ? ThemeMode.light : ThemeMode.dark;
            return MaterialApp(
              theme: buildRetailTheme(),
              darkTheme: buildNeobankTheme(),
              themeMode: themeMode,
              home: const PortfolioScreen(),
            );
          },
        ),
      ),
    );
    await tester.pump();

    var materialApp = tester.widget<MaterialApp>(find.byType(MaterialApp));
    expect(materialApp.themeMode, ThemeMode.light);

    await tester.tap(find.byIcon(Icons.bolt));
    await tester.pump();

    materialApp = tester.widget<MaterialApp>(find.byType(MaterialApp));
    expect(materialApp.themeMode, ThemeMode.dark);
  });
}
