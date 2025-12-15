import 'dart:async';
import 'dart:math';

import 'package:grpc/grpc.dart';
import 'package:invest_suite/src/proto/portfolio.pbgrpc.dart';

import '../../../proto/portfolio.pb.dart';
import 'portfolio_assets_mock.dart';

class PortfolioRepository {
  PortfolioRepository({
    Duration tick = const Duration(seconds: 2),
    PortfolioSnapshot? seed,
  })  : _tickInterval = tick,
        _latestSnapshot = seed ?? buildMockSnapshot();

  final Duration _tickInterval;
  final _random = Random();
  PortfolioSnapshot _latestSnapshot;

  Stream<PortfolioSnapshot> watchPortfolio() async* {
    yield _latestSnapshot;
    while (true) {
      await Future<void>.delayed(_tickInterval);
      _latestSnapshot = _tickSnapshot(_latestSnapshot);
      yield _latestSnapshot;
    }
  }

  PortfolioSnapshot _tickSnapshot(PortfolioSnapshot snapshot) {
    final assets = snapshot.assets.map((asset) {
      final deltaPercent = _random.nextDouble() * 0.8 - 0.4; // -0.4% .. +0.4%
      double updatedPrice =
          (asset.price * (1 + deltaPercent / 100)).clamp(1, double.maxFinite);
      return Asset(
        id: asset.id,
        name: asset.name,
        symbol: asset.symbol,
        price: updatedPrice,
        changePercent: deltaPercent,
        type: asset.type,
      );
    }).toList();

    final totalValue =
        assets.fold<double>(0, (sum, asset) => sum + asset.price);
    final lastPerformance = snapshot.performance.isNotEmpty
        ? snapshot.performance.last.value
        : totalValue;
    final performanceDelta = totalValue - snapshot.totalValue;
    double nextPerformanceValue = max(lastPerformance + performanceDelta, 0);

    final performance = [
      ...snapshot.performance.length > 1
          ? snapshot.performance.sublist(1)
          : <PerformancePoint>[],
      PerformancePoint(
        timestamp: DateTime.now().millisecondsSinceEpoch ~/ 1000,
        value: nextPerformanceValue,
      ),
    ];

    double dayChangePercent = snapshot.totalValue == 0
        ? 0
        : ((totalValue - snapshot.totalValue) / snapshot.totalValue) * 100;

    return PortfolioSnapshot(
      assets: assets,
      performance: performance,
      totalValue: totalValue,
      dayChangePercent: dayChangePercent,
    );
  }
}

PortfolioSnapshot buildMockSnapshot() {
  final now = DateTime.now();
  final assets = buildMockAssets();

  final performance = List<PerformancePoint>.generate(12, (index) {
    final date = now.subtract(Duration(days: (11 - index) * 7));
    final value = 8200 + index * 320 + (index.isEven ? 180 : -120);
    return PerformancePoint(
      timestamp: date.millisecondsSinceEpoch ~/ 1000,
      value: value.toDouble(),
    );
  });

  return PortfolioSnapshot(
    assets: assets,
    performance: performance,
    totalValue: assets.fold<double>(0, (sum, asset) => sum + asset.price),
    dayChangePercent: 1.6,
  );
}

class InMemoryPortfolioService extends PortfolioServiceBase {
  InMemoryPortfolioService() : _snapshot = buildMockSnapshot();

  final PortfolioSnapshot _snapshot;

  @override
  Future<PortfolioResponse> getPortfolio(
    ServiceCall call,
    PortfolioRequest request,
  ) async {
    return PortfolioResponse(snapshot: _snapshot);
  }
}
