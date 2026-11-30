/// The typed Vitrin client, the shopper session and the cart helpers, with no widgets.
library;

import 'package:dio/dio.dart';

import 'src/generated/generated.dart';
import 'src/session.dart';

export 'src/cart.dart';
export 'src/generated/generated.dart';
export 'src/session.dart';

/// Vitrin picks the store from the request's Host header, so every call goes to the store's own domain.
String storeApiBase(String storeHost) => '${zidStoreBase(storeHost)}/api/v1';

/// The storefront client for one store. Pass the shopper's [session] to share its cookies with
/// the WebViews; with no [session] each call is anonymous.
ZidMobileSdks storefrontClient(
  String storeHost, {
  ZidSession? session,
  Dio? dio,
}) {
  // The generated client ignores basePathOverride when it gets a Dio, so the base goes on the Dio.
  final client = (dio ?? Dio())..options.baseUrl = storeApiBase(storeHost);
  session?.attach(client);
  return ZidMobileSdks(dio: client);
}
