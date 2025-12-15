import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:invest_suite/src/constants/constants.dart';
import 'package:invest_suite/src/theme/palette.dart';
import 'package:invest_suite/src/utils/currency_utils.dart';
import 'package:invest_suite/src/utils/date_utils.dart';

import '../proto/portfolio.pb.dart';

class PerformanceChart extends StatelessWidget {
  const PerformanceChart({
    super.key,
    required this.points,
    required this.isDark,
  });

  final List<PerformancePoint> points;
  final bool isDark;

  List<FlSpot> get _spots => [
        for (var i = 0; i < points.length; i++)
          FlSpot(i.toDouble(), points[i].value),
      ];

  String _labelForIndex(double index) {
    final safeIndex = index.clamp(0, points.length - 1).toInt();
    final date = DateTime.fromMillisecondsSinceEpoch(
      points[safeIndex].timestamp,
    );
    return formatShortDate(date);
  }

  @override
  Widget build(BuildContext context) {
    if (points.isEmpty) {
      return const Center(child: Text('No performance data'));
    }
    final baseColor = isDark
        ? const Color(0xFF00FFC6)
        : Theme.of(context).colorScheme.primary;
    final shadow = isDark
        ? const Color(0xFF7C4DFF)
        : Theme.of(context).colorScheme.secondary;

    return AspectRatio(
      aspectRatio: chartAspectRatio,
      child: LineChart(
        LineChartData(
          lineTouchData: LineTouchData(
            enabled: true,
            touchTooltipData: LineTouchTooltipData(
              getTooltipColor: (touchedSpot) =>
                  Theme.of(context).scaffoldBackgroundColor.withOpacity(0.9),
              getTooltipItems: (touchedSpots) => touchedSpots
                  .map(
                    (s) => LineTooltipItem(
                      '${formatCompactCurrency(points[s.spotIndex].value)}\n${_labelForIndex(s.x)}',
                      Theme.of(context).textTheme.bodyMedium!,
                    ),
                  )
                  .toList(),
            ),
          ),
          gridData: FlGridData(
            show: true,
            drawVerticalLine: false,
            horizontalInterval: gridInterval,
            getDrawingHorizontalLine: (value) => FlLine(
              color:
                  Theme.of(context).dividerColor.withOpacity(gridLineOpacity),
              strokeWidth: gridStrokeWidth,
            ),
          ),
          titlesData: FlTitlesData(
            leftTitles: const AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
            rightTitles: const AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
            topTitles: const AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                interval: 2,
                getTitlesWidget: (value, meta) => Padding(
                  padding: const EdgeInsets.only(top: bottomTitlePadding),
                  child: Text(
                    _labelForIndex(value),
                    style: Theme.of(context)
                        .textTheme
                        .labelSmall
                        ?.copyWith(color: Palette.muted),
                  ),
                ),
              ),
            ),
          ),
          borderData: FlBorderData(show: false),
          minY: points.map((p) => p.value).reduce((a, b) => a < b ? a : b) -
              yPadding,
          maxY: points.map((p) => p.value).reduce((a, b) => a > b ? a : b) +
              yPadding,
          lineBarsData: [
            LineChartBarData(
              isCurved: true,
              barWidth: chartBarWidth,
              spots: _spots,
              dotData: const FlDotData(show: false),
              gradient: LinearGradient(colors: [baseColor, shadow]),
              belowBarData: BarAreaData(
                show: true,
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [baseColor.withOpacity(0.24), Colors.transparent],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
