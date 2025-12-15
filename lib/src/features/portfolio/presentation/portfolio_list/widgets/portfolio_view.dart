import 'package:flutter/material.dart';
import 'package:invest_suite/src/common_widgets/asset_tile.dart';
import 'package:invest_suite/src/common_widgets/performance_chart.dart';
import 'package:invest_suite/src/constants/app_sizes.dart';
import 'package:invest_suite/src/constants/constants.dart';
import 'package:invest_suite/src/proto/portfolio.pb.dart';
import 'package:invest_suite/src/theme/palette.dart';

import 'summary_card.dart';

class PortfolioView extends StatelessWidget {
  const PortfolioView({super.key, required this.snapshot, required this.isDark});

  final PortfolioSnapshot snapshot;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: paddingHorizontal,
              vertical: paddingVertical,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SummaryCard(snapshot: snapshot),
                gapH12,
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(cornerRadiusLarge),
                    gradient: isDark
                        ? const LinearGradient(
                            colors: [Palette.darkSurface, Palette.darkBackground],
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                          )
                        : const LinearGradient(
                            colors: [Palette.lightBackground, Palette.lightSurface],
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                          ),
                  ),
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
                          Text('Performance', style: Theme.of(context).textTheme.titleMedium),
                          Text(
                            'YTD',
                            style: Theme.of(context).textTheme.labelLarge?.copyWith(
                                  color: Theme.of(context).colorScheme.primary,
                                  fontWeight: FontWeight.w700,
                                ),
                          ),
                        ],
                      ),
                      gapH8,
                      PerformanceChart(points: snapshot.performance, isDark: isDark),
                    ],
                  ),
                ),
                gapH12,
                Text('Holdings', style: Theme.of(context).textTheme.titleMedium),
              ],
            ),
          ),
        ),
        SliverList(
          delegate: SliverChildBuilderDelegate(
            (context, index) => AssetTile(asset: snapshot.assets[index]),
            childCount: snapshot.assets.length,
          ),
        ),
        const SliverToBoxAdapter(child: gapH24),
      ],
    );
  }
}
