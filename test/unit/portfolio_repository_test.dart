import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:invest_suite/src/features/portfolio/data/portfolio_repository.dart';

import '../test_doubles.dart';

void main() {
  test('watchPortfolio emits seed snapshot immediately', () async {
    final seed = buildSampleSnapshot();
    final repository = PortfolioRepository(
      tick: const Duration(milliseconds: 10),
      seed: seed,
    );

    final first = await repository.watchPortfolio().first;

    expect(first.assets.length, seed.assets.length);
    expect(first.performance.length, seed.performance.length);
  });

  test('watchPortfolio emits updated snapshots over time', () async {
    final repository = PortfolioRepository(
      tick: const Duration(milliseconds: 50),
      seed: buildSampleSnapshot(),
    );

    final snapshots = await repository.watchPortfolio().take(2).toList();

    expect(snapshots.length, 2);
    expect(
      snapshots[1].performance.last.timestamp,
      greaterThanOrEqualTo(snapshots[0].performance.last.timestamp),
    );
    expect(snapshots[1].assets.length, snapshots[0].assets.length);
  });
}
