import 'package:invest_suite/src/proto/portfolio.pb.dart';
import 'package:invest_suite/src/proto/portfolio.pbenum.dart' as $1;

PortfolioSnapshot buildSampleSnapshot() {
  final now = DateTime(2024, 1, 1);
  return PortfolioSnapshot(
    assets: [
      Asset(
        id: 'ast-1',
        name: 'Nordic Tech',
        symbol: 'NDT',
        price: 143.25,
        changePercent: 1.2,
        type: $1.AssetType.ASSET_TYPE_STOCK,
      ),
      Asset(
        id: 'ast-2',
        name: 'Green Energy ETF',
        symbol: 'GREEN',
        price: 98.15,
        changePercent: -0.4,
        type: $1.AssetType.ASSET_TYPE_ETF,
      ),
    ],
    performance: [
      PerformancePoint(
        timestamp:
            now.subtract(const Duration(days: 10)).millisecondsSinceEpoch ~/
                1000,
        value: 9000,
      ),
      PerformancePoint(
        timestamp:
            now.subtract(const Duration(days: 5)).millisecondsSinceEpoch ~/
                1000,
        value: 9600,
      ),
      PerformancePoint(
        timestamp: now.millisecondsSinceEpoch ~/ 1000,
        value: 10200,
      ),
    ],
    totalValue: 208.9,
    dayChangePercent: 0.8,
  );
}

// Legacy gateways kept for reference; repository no longer consumes gateways.
