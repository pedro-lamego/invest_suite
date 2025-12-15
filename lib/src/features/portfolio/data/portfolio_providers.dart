import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../proto/portfolio.pb.dart';
import 'portfolio_repository.dart';

final portfolioRepositoryProvider = Provider<PortfolioRepository>((ref) {
  return PortfolioRepository(
    seed: buildMockSnapshot(),
  );
});

final portfolioStreamProvider = StreamProvider<PortfolioSnapshot>((ref) {
  final repository = ref.watch(portfolioRepositoryProvider);
  return repository.watchPortfolio();
});
