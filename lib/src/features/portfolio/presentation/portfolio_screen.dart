import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:invest_suite/src/theme/app_theme.dart';
import 'package:invest_suite/src/theme/theme_provider.dart';

import 'portfolio_list/portfolio_list.dart';

class PortfolioScreen extends ConsumerWidget {
  const PortfolioScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = ref.watch(themeNotifierProvider);
    final themeNotifier = ref.read(themeNotifierProvider.notifier);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Invest Suite'),
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: SegmentedButton<AppTheme>(
              segments: const [
                ButtonSegment(
                  value: AppTheme.retail,
                  icon: Icon(Icons.light_mode_outlined),
                  label: SizedBox.shrink(),
                ),
                ButtonSegment(
                  value: AppTheme.neobank,
                  icon: Icon(Icons.bolt),
                  label: SizedBox.shrink(),
                ),
              ],
              showSelectedIcon: false,
              selected: {theme},
              onSelectionChanged: (value) => themeNotifier.toggle(value.first),
              style: ButtonStyle(
                visualDensity: VisualDensity.compact,
                backgroundColor: MaterialStateProperty.resolveWith(
                  (states) => states.contains(MaterialState.selected)
                      ? Theme.of(context).colorScheme.primary.withOpacity(0.14)
                      : Theme.of(context).cardColor,
                ),
              ),
            ),
          ),
        ],
      ),
      body: const PortfolioList(),
    );
  }
}
