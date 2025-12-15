import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:invest_suite/src/features/portfolio/presentation/portfolio_screen.dart';
import 'package:invest_suite/src/theme/app_theme.dart';
import 'package:invest_suite/src/features/portfolio/data/portfolio_providers.dart';

import '../test_doubles.dart';

void main() {
  testWidgets('shows holdings when snapshot is loaded', (tester) async {
    final snapshot = buildSampleSnapshot();
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          portfolioStreamProvider.overrideWith(
            (ref) => Stream.value(snapshot),
          ),
        ],
        child: MaterialApp(
          theme: buildRetailTheme(),
          darkTheme: buildNeobankTheme(),
          home: const PortfolioScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    // Scroll a bit to build sliver list items below the header.
    await tester.drag(find.byType(CustomScrollView), const Offset(0, -800));
    await tester.pump();

    expect(find.text('Holdings'), findsOneWidget);

    for (final asset in snapshot.assets) {
      expect(find.text(asset.name), findsWidgets);
      expect(find.text('\$${asset.price.toStringAsFixed(2)}'), findsWidgets);
    }
  });
}
