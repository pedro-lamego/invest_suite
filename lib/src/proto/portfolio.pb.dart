//
// Generated code. Do not modify.
//
// source: portfolio.proto

// ignore_for_file: annotate_overrides, camel_case_types, constant_identifier_names, library_prefixes, non_constant_identifier_names, prefer_final_fields, unnecessary_import

import 'dart:core' as $core;
import 'package:protobuf/protobuf.dart' as $pb;

import 'portfolio.pbenum.dart' as $1;

class Asset extends $pb.GeneratedMessage {
  factory Asset({
    $core.String? id,
    $core.String? name,
    $core.String? symbol,
    $core.double? price,
    $core.double? changePercent,
    $1.AssetType? type,
  }) {
    final $result = create();
    if (id != null) {
      $result.id = id;
    }
    if (name != null) {
      $result.name = name;
    }
    if (symbol != null) {
      $result.symbol = symbol;
    }
    if (price != null) {
      $result.price = price;
    }
    if (changePercent != null) {
      $result.changePercent = changePercent;
    }
    if (type != null) {
      $result.type = type;
    }
    return $result;
  }
  Asset._() : super();
  factory Asset.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory Asset.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'Asset', package: const $pb.PackageName(_omitMessageNames ? '' : 'portfolio'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'name')
    ..aOS(3, _omitFieldNames ? '' : 'symbol')
    ..a<$core.double>(4, _omitFieldNames ? '' : 'price', $pb.PbFieldType.OD)
    ..a<$core.double>(5, _omitFieldNames ? '' : 'changePercent', $pb.PbFieldType.OD)
    ..e<$1.AssetType>(6, _omitFieldNames ? '' : 'type', $pb.PbFieldType.OE, defaultOrMaker: $1.AssetType.ASSET_TYPE_UNSPECIFIED, valueOf: $1.AssetType.valueOf, enumValues: $1.AssetType.values)
    ..hasRequiredFields = false;

  @$core.Deprecated(
    'Using this can add significant overhead to your binary. '
    'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
    'Will be removed in next major version')
  Asset clone() => Asset()..mergeFromMessage(this);
  @$core.Deprecated(
    'Using this can add significant overhead to your binary. '
    'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
    'Will be removed in next major version')
  Asset copyWith(void Function(Asset) updates) => super.copyWith((message) => updates(message as Asset)) as Asset;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static Asset create() => Asset._();
  Asset createEmptyInstance() => create();
  static $pb.PbList<Asset> createRepeated() => $pb.PbList<Asset>();
  @$core.pragma('dart2js:noInline')
  static Asset getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Asset>(create);
  static Asset? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => clearField(1);

  @$pb.TagNumber(2)
  $core.String get name => $_getSZ(1);
  @$pb.TagNumber(2)
  set name($core.String v) { $_setString(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasName() => $_has(1);
  @$pb.TagNumber(2)
  void clearName() => clearField(2);

  @$pb.TagNumber(3)
  $core.String get symbol => $_getSZ(2);
  @$pb.TagNumber(3)
  set symbol($core.String v) { $_setString(2, v); }
  @$pb.TagNumber(3)
  $core.bool hasSymbol() => $_has(2);
  @$pb.TagNumber(3)
  void clearSymbol() => clearField(3);

  @$pb.TagNumber(4)
  $core.double get price => $_getN(3);
  @$pb.TagNumber(4)
  set price($core.double v) { $_setDouble(3, v); }
  @$pb.TagNumber(4)
  $core.bool hasPrice() => $_has(3);
  @$pb.TagNumber(4)
  void clearPrice() => clearField(4);

  @$pb.TagNumber(5)
  $core.double get changePercent => $_getN(4);
  @$pb.TagNumber(5)
  set changePercent($core.double v) { $_setDouble(4, v); }
  @$pb.TagNumber(5)
  $core.bool hasChangePercent() => $_has(4);
  @$pb.TagNumber(5)
  void clearChangePercent() => clearField(5);

  @$pb.TagNumber(6)
  $1.AssetType get type => $_getN(5);
  @$pb.TagNumber(6)
  set type($1.AssetType v) { setField(6, v); }
  @$pb.TagNumber(6)
  $core.bool hasType() => $_has(5);
  @$pb.TagNumber(6)
  void clearType() => clearField(6);
}

class PerformancePoint extends $pb.GeneratedMessage {
  factory PerformancePoint({
    $core.int? timestamp,
    $core.double? value,
  }) {
    final $result = create();
    if (timestamp != null) {
      $result.timestamp = timestamp;
    }
    if (value != null) {
      $result.value = value;
    }
    return $result;
  }
  PerformancePoint._() : super();
  factory PerformancePoint.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory PerformancePoint.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'PerformancePoint', package: const $pb.PackageName(_omitMessageNames ? '' : 'portfolio'), createEmptyInstance: create)
    ..a<$core.int>(1, _omitFieldNames ? '' : 'timestamp', $pb.PbFieldType.O3)
    ..a<$core.double>(2, _omitFieldNames ? '' : 'value', $pb.PbFieldType.OD)
    ..hasRequiredFields = false;

  @$core.Deprecated(
    'Using this can add significant overhead to your binary. '
    'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
    'Will be removed in next major version')
  PerformancePoint clone() => PerformancePoint()..mergeFromMessage(this);
  @$core.Deprecated(
    'Using this can add significant overhead to your binary. '
    'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
    'Will be removed in next major version')
  PerformancePoint copyWith(void Function(PerformancePoint) updates) => super.copyWith((message) => updates(message as PerformancePoint)) as PerformancePoint;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static PerformancePoint create() => PerformancePoint._();
  PerformancePoint createEmptyInstance() => create();
  static $pb.PbList<PerformancePoint> createRepeated() => $pb.PbList<PerformancePoint>();
  @$core.pragma('dart2js:noInline')
  static PerformancePoint getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<PerformancePoint>(create);
  static PerformancePoint? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get timestamp => $_getIZ(0);
  @$pb.TagNumber(1)
  set timestamp($core.int v) { $_setSignedInt32(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasTimestamp() => $_has(0);
  @$pb.TagNumber(1)
  void clearTimestamp() => clearField(1);

  @$pb.TagNumber(2)
  $core.double get value => $_getN(1);
  @$pb.TagNumber(2)
  set value($core.double v) { $_setDouble(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasValue() => $_has(1);
  @$pb.TagNumber(2)
  void clearValue() => clearField(2);
}

class PortfolioSnapshot extends $pb.GeneratedMessage {
  factory PortfolioSnapshot({
    $core.Iterable<Asset>? assets,
    $core.Iterable<PerformancePoint>? performance,
    $core.double? totalValue,
    $core.double? dayChangePercent,
  }) {
    final $result = create();
    if (assets != null) {
      $result.assets.addAll(assets);
    }
    if (performance != null) {
      $result.performance.addAll(performance);
    }
    if (totalValue != null) {
      $result.totalValue = totalValue;
    }
    if (dayChangePercent != null) {
      $result.dayChangePercent = dayChangePercent;
    }
    return $result;
  }
  PortfolioSnapshot._() : super();
  factory PortfolioSnapshot.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory PortfolioSnapshot.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'PortfolioSnapshot', package: const $pb.PackageName(_omitMessageNames ? '' : 'portfolio'), createEmptyInstance: create)
    ..pc<Asset>(1, _omitFieldNames ? '' : 'assets', $pb.PbFieldType.PM, subBuilder: Asset.create)
    ..pc<PerformancePoint>(2, _omitFieldNames ? '' : 'performance', $pb.PbFieldType.PM, subBuilder: PerformancePoint.create)
    ..a<$core.double>(3, _omitFieldNames ? '' : 'totalValue', $pb.PbFieldType.OD)
    ..a<$core.double>(4, _omitFieldNames ? '' : 'dayChangePercent', $pb.PbFieldType.OD)
    ..hasRequiredFields = false;

  @$core.Deprecated(
    'Using this can add significant overhead to your binary. '
    'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
    'Will be removed in next major version')
  PortfolioSnapshot clone() => PortfolioSnapshot()..mergeFromMessage(this);
  @$core.Deprecated(
    'Using this can add significant overhead to your binary. '
    'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
    'Will be removed in next major version')
  PortfolioSnapshot copyWith(void Function(PortfolioSnapshot) updates) => super.copyWith((message) => updates(message as PortfolioSnapshot)) as PortfolioSnapshot;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static PortfolioSnapshot create() => PortfolioSnapshot._();
  PortfolioSnapshot createEmptyInstance() => create();
  static $pb.PbList<PortfolioSnapshot> createRepeated() => $pb.PbList<PortfolioSnapshot>();
  @$core.pragma('dart2js:noInline')
  static PortfolioSnapshot getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<PortfolioSnapshot>(create);
  static PortfolioSnapshot? _defaultInstance;

  @$pb.TagNumber(1)
  $core.List<Asset> get assets => $_getList(0);

  @$pb.TagNumber(2)
  $core.List<PerformancePoint> get performance => $_getList(1);

  @$pb.TagNumber(3)
  $core.double get totalValue => $_getN(2);
  @$pb.TagNumber(3)
  set totalValue($core.double v) { $_setDouble(2, v); }
  @$pb.TagNumber(3)
  $core.bool hasTotalValue() => $_has(2);
  @$pb.TagNumber(3)
  void clearTotalValue() => clearField(3);

  @$pb.TagNumber(4)
  $core.double get dayChangePercent => $_getN(3);
  @$pb.TagNumber(4)
  set dayChangePercent($core.double v) { $_setDouble(3, v); }
  @$pb.TagNumber(4)
  $core.bool hasDayChangePercent() => $_has(3);
  @$pb.TagNumber(4)
  void clearDayChangePercent() => clearField(4);
}

class PortfolioRequest extends $pb.GeneratedMessage {
  factory PortfolioRequest() => create();
  PortfolioRequest._() : super();
  factory PortfolioRequest.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory PortfolioRequest.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'PortfolioRequest', package: const $pb.PackageName(_omitMessageNames ? '' : 'portfolio'), createEmptyInstance: create)
    ..hasRequiredFields = false;

  @$core.Deprecated(
    'Using this can add significant overhead to your binary. '
    'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
    'Will be removed in next major version')
  PortfolioRequest clone() => PortfolioRequest()..mergeFromMessage(this);
  @$core.Deprecated(
    'Using this can add significant overhead to your binary. '
    'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
    'Will be removed in next major version')
  PortfolioRequest copyWith(void Function(PortfolioRequest) updates) => super.copyWith((message) => updates(message as PortfolioRequest)) as PortfolioRequest;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static PortfolioRequest create() => PortfolioRequest._();
  PortfolioRequest createEmptyInstance() => create();
  static $pb.PbList<PortfolioRequest> createRepeated() => $pb.PbList<PortfolioRequest>();
  @$core.pragma('dart2js:noInline')
  static PortfolioRequest getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<PortfolioRequest>(create);
  static PortfolioRequest? _defaultInstance;
}

class PortfolioResponse extends $pb.GeneratedMessage {
  factory PortfolioResponse({
    PortfolioSnapshot? snapshot,
  }) {
    final $result = create();
    if (snapshot != null) {
      $result.snapshot = snapshot;
    }
    return $result;
  }
  PortfolioResponse._() : super();
  factory PortfolioResponse.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory PortfolioResponse.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'PortfolioResponse', package: const $pb.PackageName(_omitMessageNames ? '' : 'portfolio'), createEmptyInstance: create)
    ..aOM<PortfolioSnapshot>(1, _omitFieldNames ? '' : 'snapshot', subBuilder: PortfolioSnapshot.create)
    ..hasRequiredFields = false;

  @$core.Deprecated(
    'Using this can add significant overhead to your binary. '
    'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
    'Will be removed in next major version')
  PortfolioResponse clone() => PortfolioResponse()..mergeFromMessage(this);
  @$core.Deprecated(
    'Using this can add significant overhead to your binary. '
    'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
    'Will be removed in next major version')
  PortfolioResponse copyWith(void Function(PortfolioResponse) updates) => super.copyWith((message) => updates(message as PortfolioResponse)) as PortfolioResponse;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static PortfolioResponse create() => PortfolioResponse._();
  PortfolioResponse createEmptyInstance() => create();
  static $pb.PbList<PortfolioResponse> createRepeated() => $pb.PbList<PortfolioResponse>();
  @$core.pragma('dart2js:noInline')
  static PortfolioResponse getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<PortfolioResponse>(create);
  static PortfolioResponse? _defaultInstance;

  @$pb.TagNumber(1)
  PortfolioSnapshot get snapshot => $_getN(0);
  @$pb.TagNumber(1)
  set snapshot(PortfolioSnapshot v) { setField(1, v); }
  @$pb.TagNumber(1)
  $core.bool hasSnapshot() => $_has(0);
  @$pb.TagNumber(1)
  void clearSnapshot() => clearField(1);
  @$pb.TagNumber(1)
  PortfolioSnapshot ensureSnapshot() => $_ensure(0);
}

const _omitFieldNames = $core.bool.fromEnvironment('protobuf.omit_field_names');
const _omitMessageNames = $core.bool.fromEnvironment('protobuf.omit_message_names');
