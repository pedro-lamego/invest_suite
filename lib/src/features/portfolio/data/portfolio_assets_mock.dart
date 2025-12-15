import '../../../proto/portfolio.pb.dart';
import '../../../proto/portfolio.pbenum.dart' as $1;

List<Asset> buildMockAssets() {
  return <Asset>[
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
    Asset(
      id: 'ast-3',
      name: 'Global Growth',
      symbol: 'GLO',
      price: 201.70,
      changePercent: 0.8,
      type: $1.AssetType.ASSET_TYPE_STOCK,
    ),
    Asset(
      id: 'ast-4',
      name: 'Digital Cash',
      symbol: 'DCASH',
      price: 62.30,
      changePercent: 4.3,
      type: $1.AssetType.ASSET_TYPE_CRYPTO,
    ),
  ];
}
