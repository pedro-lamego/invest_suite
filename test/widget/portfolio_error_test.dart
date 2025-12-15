import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:invest_suite/src/features/portfolio/data/portfolio_providers.dart';
import 'package:invest_suite/src/features/portfolio/presentation/portfolio_screen.dart';
import 'package:invest_suite/src/theme/app_theme.dart';

void main() {
  testWidgets('renders error state and retry control', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          portfolioStreamProvider.overrideWith((ref) {
            return Stream.error(Exception('boom'));
          }),
        ],
        child: MaterialApp(
          theme: buildRetailTheme(),
          darkTheme: buildNeobankTheme(),
          home: const PortfolioScreen(),
        ),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 20));

    expect(find.byIcon(Icons.error_outline), findsOneWidget);
    expect(find.text('Retry'), findsOneWidget);

    await tester.tap(find.text('Retry'));
    await tester.pump();
  });
}
