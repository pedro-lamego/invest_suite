//
// Generated code. Do not modify.
//
// source: portfolio.proto

// ignore_for_file: annotate_overrides, camel_case_types, constant_identifier_names, library_prefixes, non_constant_identifier_names, prefer_final_fields, unnecessary_import

import 'dart:core' as $core;
import 'package:protobuf/protobuf.dart' as $pb;

class AssetType extends $pb.ProtobufEnum {
  static const AssetType ASSET_TYPE_UNSPECIFIED = AssetType._(0, 'ASSET_TYPE_UNSPECIFIED');
  static const AssetType ASSET_TYPE_STOCK = AssetType._(1, 'ASSET_TYPE_STOCK');
  static const AssetType ASSET_TYPE_ETF = AssetType._(2, 'ASSET_TYPE_ETF');
  static const AssetType ASSET_TYPE_CRYPTO = AssetType._(3, 'ASSET_TYPE_CRYPTO');

  static const $core.List<AssetType> values = <AssetType>[
    ASSET_TYPE_UNSPECIFIED,
    ASSET_TYPE_STOCK,
    ASSET_TYPE_ETF,
    ASSET_TYPE_CRYPTO,
  ];

  static final $core.Map<$core.int, AssetType> _byValue = $pb.ProtobufEnum.initByValue(values);
  static AssetType? valueOf($core.int value) => _byValue[value];

  const AssetType._($core.int v, $core.String n) : super(v, n);
}
