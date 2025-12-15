import 'package:flutter/material.dart';
import 'package:invest_suite/src/proto/portfolio.pbenum.dart';
import 'package:invest_suite/src/proto/portfolio.pb.dart';
import 'package:invest_suite/src/theme/palette.dart';

IconData iconForAsset(Asset asset) {
  switch (asset.type) {
    case AssetType.ASSET_TYPE_STOCK:
      return Icons.business;
    case AssetType.ASSET_TYPE_ETF:
      return Icons.stacked_line_chart;
    case AssetType.ASSET_TYPE_CRYPTO:
      return Icons.currency_bitcoin;
    case AssetType.ASSET_TYPE_UNSPECIFIED:
    default:
      return Icons.show_chart;
  }
}

Color changeColorForAsset(Asset asset) =>
    asset.changePercent >= 0 ? Palette.positive : Palette.negative;

String changeLabelForAsset(Asset asset) =>
    '${asset.changePercent >= 0 ? '+' : ''}${asset.changePercent.toStringAsFixed(2)}%';
