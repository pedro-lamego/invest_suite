import 'package:flutter/material.dart';
import 'package:invest_suite/src/constants/app_sizes.dart';
import 'package:invest_suite/src/constants/constants.dart';
import 'package:invest_suite/src/proto/portfolio.pb.dart';
import 'package:invest_suite/src/theme/palette.dart';

class SummaryCard extends StatelessWidget {
  const SummaryCard({super.key, required this.snapshot});

  final PortfolioSnapshot snapshot;

  @override
  Widget build(BuildContext context) {
    final accent =
        snapshot.dayChangePercent >= 0 ? Palette.positive : Palette.negative;
    final valueStyle = Theme.of(context)
        .textTheme
        .displaySmall
        ?.copyWith(fontWeight: FontWeight.w800);
    final subtitleStyle =
        Theme.of(context).textTheme.labelLarge?.copyWith(color: Palette.muted);

    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: paddingHorizontal,
          vertical: paddingVertical,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Total portfolio', style: subtitleStyle),
                    gapH4,
                    Text('\$${snapshot.totalValue.toStringAsFixed(2)}',
                        style: valueStyle),
                  ],
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: paddingHorizontal,
                    vertical: paddingVertical / 2,
                  ),
                  decoration: BoxDecoration(
                    color: accent.withOpacity(summaryAccentOpacity),
                    borderRadius: BorderRadius.circular(cornerRadiusLarge),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        snapshot.dayChangePercent >= 0
                            ? Icons.trending_up
                            : Icons.trending_down,
                        color: accent,
                        size: summaryIconSize,
                      ),
                      gapW8,
                      Text(
                        '${snapshot.dayChangePercent >= 0 ? '+' : ''}${snapshot.dayChangePercent.toStringAsFixed(2)}%',
                        style: TextStyle(
                            color: accent, fontWeight: FontWeight.w700),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            gapH12,
            Wrap(
              spacing: summaryWrapSpacing,
              runSpacing: summaryWrapSpacing,
              children: [
                Chip(label: Text('${snapshot.assets.length} assets')),
                Chip(label: const Text('Auto-rebalanced')),
                Chip(label: const Text('Fee 0.15%')),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
