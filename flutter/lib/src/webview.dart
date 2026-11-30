// ignore: deprecated_member_use, Flutter 3.47+ moved it to material_ui; older Flutter has only this one.
import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

import 'session.dart';

Uri zidLoginUri(String storeHost) =>
    Uri.parse('${zidStoreBase(storeHost)}/auth/login?redirect_to=/account/');

Uri zidCheckoutUri(String storeHost) =>
    Uri.parse('${zidStoreBase(storeHost)}/checkout');

/// Vitrin's optional locale path prefix (`/ar`, `/en-sa`), the same shape as its PATH_LOCALE_REGEX.
const _localePrefix = r'(?:/[a-zA-Z]{2}(?:-[a-zA-Z]{2})?)?';

bool zidIsLoginDone(String url, String storeHost) {
  final uri = Uri.tryParse(url);
  return uri != null &&
      uri.host == zidStoreBase(storeHost).substring('https://'.length) &&
      RegExp('^$_localePrefix/account/').hasMatch(uri.path);
}

/// The order code of Vitrin's thank-you page, or null on every other page.
///
/// Vitrin redirects a paid order to `/order-completed/{code}/invoice`, and also serves
/// `/orders/{code}/completed`.
String? zidOrderCodeFromUrl(String url, String storeHost) {
  final uri = Uri.tryParse(url);
  if (uri == null || uri.host != zidStoreBase(storeHost).substring(8)) {
    return null;
  }
  final match = RegExp(
    '^$_localePrefix/(?:order-completed|orders)/([^/]+)/(?:invoice|completed)\$',
  ).firstMatch(uri.path);
  return match?.group(1);
}

/// Takes the WebView's cookies for [url] into [session]: the pages just signed in or placed an order.
Future<void> zidImportCookies(ZidSession session, Uri url) async {
  for (final cookie in await WebViewCookieManager().getCookies(domain: url)) {
    session.capture(['${cookie.name}=${cookie.value}']);
  }
}

/// Gives the WebView the native session before it opens [url].
///
/// The WebView store outlives the app run, so its session is taken only when [session] has none.
Future<void> zidExportCookies(ZidSession session, Uri url) async {
  if (session.id == null) await zidImportCookies(session, url);
  final manager = WebViewCookieManager();
  for (final entry in session.cookies.entries) {
    await manager.setCookie(
      WebViewCookie(name: entry.key, value: entry.value, domain: url.host),
    );
  }
}

/// Zid's login page in a WebView. Pops `true` once the shopper is signed in and the session
/// cookie is in [ZidSession].
class ZidLoginView extends StatefulWidget {
  const ZidLoginView({
    super.key,
    required this.session,
    required this.storeHost,
    this.title = 'Sign in',
  });

  final ZidSession session;
  final String storeHost;
  final String title;

  @override
  State<ZidLoginView> createState() => _ZidLoginViewState();
}

class _ZidLoginViewState extends State<ZidLoginView> {
  late final WebViewController _controller;
  bool _finished = false;

  @override
  void initState() {
    super.initState();
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(onPageFinished: (url) => _check(url)),
      );
    _open();
  }

  Future<void> _open() async {
    final uri = zidLoginUri(widget.storeHost);
    await zidExportCookies(widget.session, uri);
    await _controller.loadRequest(uri);
  }

  Future<void> _check(String url) async {
    if (_finished || !zidIsLoginDone(url, widget.storeHost)) return;
    _finished = true;
    await zidImportCookies(widget.session, Uri.parse(url));
    if (mounted) Navigator.of(context).pop(widget.session.isSignedIn);
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(widget.title)),
    body: WebViewWidget(controller: _controller),
  );
}

/// Vitrin's checkout page in a WebView, on the same session as the native client.
///
/// Pops the order code once the shopper reaches the thank-you page, or null when they leave.
class ZidCheckoutView extends StatefulWidget {
  const ZidCheckoutView({
    super.key,
    required this.session,
    required this.storeHost,
    this.title = 'Checkout',
  });

  final ZidSession session;
  final String storeHost;
  final String title;

  @override
  State<ZidCheckoutView> createState() => _ZidCheckoutViewState();
}

class _ZidCheckoutViewState extends State<ZidCheckoutView> {
  late final WebViewController _controller;
  bool _finished = false;

  @override
  void initState() {
    super.initState();
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(onPageFinished: (url) => _check(url)),
      );
    _open();
  }

  Future<void> _open() async {
    final uri = zidCheckoutUri(widget.storeHost);
    await zidExportCookies(widget.session, uri);
    await _controller.loadRequest(uri);
  }

  Future<void> _check(String url) async {
    final code = zidOrderCodeFromUrl(url, widget.storeHost);
    if (_finished || code == null) return;
    _finished = true;
    await zidImportCookies(widget.session, Uri.parse(url));
    if (mounted) Navigator.of(context).pop(code);
  }

  Future<void> _leave() async {
    if (!_finished) {
      _finished = true;
      await zidImportCookies(
        widget.session,
        Uri.parse(zidStoreBase(widget.storeHost)),
      );
    }
    if (mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) => PopScope(
    canPop: false,
    onPopInvokedWithResult: (didPop, _) {
      if (!didPop) _leave();
    },
    child: Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        leading: IconButton(icon: const Icon(Icons.close), onPressed: _leave),
      ),
      body: WebViewWidget(controller: _controller),
    ),
  );
}
