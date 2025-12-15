import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:invest_suite/src/features/portfolio/data/portfolio_providers.dart';
import 'widgets/portfolio_view.dart';

class PortfolioList extends ConsumerWidget {
  const PortfolioList({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final portfolioAsync = ref.watch(portfolioStreamProvider);

    return portfolioAsync.when(
      data: (snapshot) => PortfolioView(
        snapshot: snapshot,
        isDark: Theme.of(context).brightness == Brightness.dark,
      ),
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, stack) => Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 48),
            const SizedBox(height: 12),
            Text('Unable to load portfolio'),
            const SizedBox(height: 12),
            ElevatedButton.icon(
              onPressed: () => ref.refresh(portfolioStreamProvider),
              icon: const Icon(Icons.refresh),
              label: const Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }
}
