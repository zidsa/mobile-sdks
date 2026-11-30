import 'package:dio/dio.dart';

/// `https://<store host>`, with no path: Vitrin picks the store from the Host header.
String zidStoreBase(String storeHost) {
  final host = storeHost
      .trim()
      .replaceFirst(RegExp(r'^https?://'), '')
      .replaceFirst(RegExp(r'/.*$'), '');
  if (host.isEmpty) {
    throw ArgumentError.value(storeHost, 'storeHost', 'is empty');
  }
  return 'https://$host';
}

/// The shopper's cookies for one store, shared by the native API client and the WebViews.
///
/// Vitrin keeps the customer session in cookies (the `session` cookie is HttpOnly), so the login
/// WebView is the only place a session starts. Pass the same [ZidSession] to the client, the login
/// WebView and the checkout WebView: a cookie the API sets reaches the WebView and the other way.
class ZidSession {
  /// Vitrin's session cookie name (Starlette's default).
  static const String sessionCookie = 'session';

  final Map<String, String> cookies = <String, String>{};

  String? get id => cookies[sessionCookie];

  bool get isSignedIn => id != null;

  String get cookieHeader =>
      cookies.entries.map((e) => '${e.key}=${e.value}').join('; ');

  void clear() => cookies.clear();

  /// Reads `Set-Cookie` header values: keeps a cookie, drops it when the server expires it.
  void capture(Iterable<String> setCookieHeaders) {
    for (final header in setCookieHeaders) {
      final parts = header.split(';');
      final separator = parts.first.indexOf('=');
      if (separator <= 0) continue;
      final name = parts.first.substring(0, separator).trim();
      final value = parts.first.substring(separator + 1).trim();
      final expired = parts.skip(1).any((attribute) {
        final lower = attribute.trim().toLowerCase();
        return lower == 'max-age=0' || lower.startsWith('max-age=-');
      });
      if (expired) {
        cookies.remove(name);
      } else {
        cookies[name] = value;
      }
    }
  }

  /// Sends the cookies on every request and captures the ones the API sets back.
  Dio attach(Dio dio) {
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          if (cookies.isNotEmpty) options.headers['cookie'] = cookieHeader;
          handler.next(options);
        },
        onResponse: (response, handler) {
          final setCookie = response.headers['set-cookie'];
          if (setCookie != null) capture(setCookie);
          handler.next(response);
        },
      ),
    );
    return dio;
  }
}
