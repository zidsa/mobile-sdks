import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:zid_mobile_sdks/zid_mobile_sdks.dart';

class FakeApi implements HttpClientAdapter {
  FakeApi(this.routes, {this.headers = const {}});

  final Map<String, Object?> routes;
  final Map<String, List<String>> headers;
  final List<RequestOptions> requests = [];

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<List<int>>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    requests.add(options);
    final path = options.uri.path;
    final trimmed = path.endsWith('/') && path != '/'
        ? path.substring(0, path.length - 1)
        : path;
    final key = '${options.method} $trimmed';
    final route = routes[key];
    final body = route is Object? Function() ? route() : route;
    if (body == null) {
      return ResponseBody.fromString(
        '{"detail": "no route $key"}',
        404,
        headers: {
          Headers.contentTypeHeader: [Headers.jsonContentType],
        },
      );
    }
    return ResponseBody.fromString(
      body is String ? body : jsonEncode(body),
      200,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
        ...headers,
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

ZidMobileSdks fakeClient(
  FakeApi api, {
  ZidSession? session,
  String host = 'demo.zid.store',
}) {
  final dio = Dio()..httpClientAdapter = api;
  return storefrontClient(host, session: session, dio: dio);
}

Map<String, Object?> cartJson(int count) => {
  'products_count': count,
  'has_bundle_offer': false,
  'total_value': 0,
  'free_shipping_rule': {},
};
