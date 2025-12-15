import 'package:invest_suite/src/proto/portfolio.pb.dart';
import 'package:invest_suite/src/proto/portfolio.pbgrpc.dart';

abstract class PortfolioGateway {
  Future<PortfolioResponse> loadPortfolio();
}

class GrpcPortfolioGateway implements PortfolioGateway {
  GrpcPortfolioGateway(
    this._service, {
    this.latency = const Duration(milliseconds: 450),
  });

  final PortfolioServiceBase _service;
  final Duration latency;

  @override
  Future<PortfolioResponse> loadPortfolio() async {
    await Future<void>.delayed(latency);
    return _service.dispatchLocally();
  }
}

class MockPortfolioGateway implements PortfolioGateway {
  MockPortfolioGateway(this.snapshot);

  final PortfolioSnapshot snapshot;

  @override
  Future<PortfolioResponse> loadPortfolio() async {
    return PortfolioResponse(snapshot: snapshot);
  }
}
