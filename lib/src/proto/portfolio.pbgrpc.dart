//
// Generated code. Do not modify.
//
// source: portfolio.proto

// ignore_for_file: annotate_overrides, camel_case_types, constant_identifier_names, library_prefixes, non_constant_identifier_names, prefer_final_fields, unnecessary_import

import 'dart:async' as $async;
import 'dart:core' as $core;
import 'dart:core';

import 'package:grpc/grpc.dart' as $grpc;
import 'package:grpc/src/shared/io_bits/io_bits.dart'
    show InternetAddress, X509Certificate;
import 'package:protobuf/protobuf.dart' as $pb;

import 'portfolio.pb.dart' as $2;

class PortfolioServiceClient extends $grpc.Client {
  static final _$getPortfolio =
      $grpc.ClientMethod<$2.PortfolioRequest, $2.PortfolioResponse>(
    '/portfolio.PortfolioService/GetPortfolio',
    ($2.PortfolioRequest value) => value.writeToBuffer(),
    ($core.List<$core.int> value) => $2.PortfolioResponse.fromBuffer(value),
  );

  PortfolioServiceClient(
    $grpc.ClientChannel super.channel, {
    super.options,
    super.interceptors,
  });

  $grpc.ResponseFuture<$2.PortfolioResponse> getPortfolio(
    $2.PortfolioRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$getPortfolio, request, options: options);
  }
}

abstract class PortfolioServiceBase extends $grpc.Service {
  $core.String get $name => 'portfolio.PortfolioService';

  PortfolioServiceBase() {
    $addMethod(
      $grpc.ServiceMethod<$2.PortfolioRequest, $2.PortfolioResponse>(
        'GetPortfolio',
        getPortfolio_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $2.PortfolioRequest.fromBuffer(value),
        ($2.PortfolioResponse value) => value.writeToBuffer(),
      ),
    );
  }

  $async.Future<$2.PortfolioResponse> getPortfolio_Pre(
    $grpc.ServiceCall call,
    $async.Future<$2.PortfolioRequest> request,
  ) async {
    return getPortfolio(call, await request);
  }

  $async.Future<$2.PortfolioResponse> getPortfolio(
    $grpc.ServiceCall call,
    $2.PortfolioRequest request,
  );
}

class _InMemoryCall implements $grpc.ServiceCall {
  @override
  Map<String, String>? clientMetadata;

  @override
  Map<String, String>? headers;

  @override
  Map<String, String>? trailers;

  @override
  DateTime? deadline;

  @override
  bool get isTimedOut => false;

  @override
  bool get isCanceled => false;

  @override
  X509Certificate? get clientCertificate => null;

  @override
  InternetAddress? get remoteAddress => null;

  @override
  void sendHeaders() {}

  @override
  void sendTrailers({int? status, String? message}) {}

  @override
  $core.dynamic noSuchMethod(Invocation invocation) =>
      super.noSuchMethod(invocation);
}

extension PortfolioServiceBaseX on PortfolioServiceBase {
  $async.Future<$2.PortfolioResponse> dispatchLocally() {
    return getPortfolio(_InMemoryCall(), $2.PortfolioRequest());
  }
}
