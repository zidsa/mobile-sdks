// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:webview_flutter_platform_interface/webview_flutter_platform_interface.dart';
import 'package:zid_mobile_sdks/ui.dart';

class FakeCookieManager extends PlatformWebViewCookieManager {
  FakeCookieManager()
    : super.implementation(const PlatformWebViewCookieManagerCreationParams());

  final List<WebViewCookie> store = [];

  @override
  Future<bool> clearCookies() async {
    final had = store.isNotEmpty;
    store.clear();
    return had;
  }

  @override
  Future<List<WebViewCookie>> getCookies(Uri url) async =>
      store.where((cookie) => cookie.domain == url.host).toList();

  @override
  Future<void> setCookie(WebViewCookie cookie) async {
    store.removeWhere(
      (existing) =>
          existing.name == cookie.name && existing.domain == cookie.domain,
    );
    store.add(cookie);
  }

  String? get session =>
      store.where((cookie) => cookie.name == 'session').singleOrNull?.value;
}

class FakeNavigationDelegate extends PlatformNavigationDelegate {
  FakeNavigationDelegate()
    : super.implementation(const PlatformNavigationDelegateCreationParams());

  @override
  Future<void> setOnPageFinished(PageEventCallback onPageFinished) async {}
}

class FakeController extends PlatformWebViewController {
  FakeController(this.manager)
    : super.implementation(const PlatformWebViewControllerCreationParams());

  final FakeCookieManager manager;
  String? sessionAtLoad;

  @override
  Future<void> setJavaScriptMode(JavaScriptMode javaScriptMode) async {}

  @override
  Future<void> setPlatformNavigationDelegate(
    PlatformNavigationDelegate handler,
  ) async {}

  @override
  Future<void> loadRequest(LoadRequestParams params) async {
    sessionAtLoad = manager.session;
  }
}

class FakeWebViewWidget extends PlatformWebViewWidget {
  FakeWebViewWidget(super.params) : super.implementation();

  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}

class FakePlatform extends WebViewPlatform {
  FakePlatform(this.manager) : controller = FakeController(manager);

  final FakeCookieManager manager;
  final FakeController controller;

  @override
  PlatformWebViewCookieManager createPlatformCookieManager(
    PlatformWebViewCookieManagerCreationParams params,
  ) => manager;

  @override
  PlatformNavigationDelegate createPlatformNavigationDelegate(
    PlatformNavigationDelegateCreationParams params,
  ) => FakeNavigationDelegate();

  @override
  PlatformWebViewController createPlatformWebViewController(
    PlatformWebViewControllerCreationParams params,
  ) => controller;

  @override
  PlatformWebViewWidget createPlatformWebViewWidget(
    PlatformWebViewWidgetCreationParams params,
  ) => FakeWebViewWidget(params);
}

void main() {
  final checkout = Uri.parse('https://demo.zid.store/checkout');
  late FakeCookieManager manager;

  setUp(() {
    manager = FakeCookieManager()
      ..store.add(
        const WebViewCookie(
          name: 'session',
          value: 'OLD-WEBVIEW',
          domain: 'demo.zid.store',
        ),
      );
    WebViewPlatform.instance = FakePlatform(manager);
  });

  test(
    'opening checkout keeps the native session over a stale WebView one',
    () async {
      final session = ZidSession()..capture(['session=FRESH-NATIVE; Path=/']);

      await zidExportCookies(session, checkout);

      expect(session.id, 'FRESH-NATIVE');
      expect(manager.session, 'FRESH-NATIVE');
    },
  );

  test(
    'opening checkout with no native session adopts the WebView one',
    () async {
      final session = ZidSession();

      await zidExportCookies(session, checkout);

      expect(session.id, 'OLD-WEBVIEW');
      expect(manager.session, 'OLD-WEBVIEW');
    },
  );

  test('a login or a finished checkout takes the WebView session', () async {
    final session = ZidSession()..capture(['session=FRESH-NATIVE; Path=/']);

    await zidImportCookies(session, checkout);

    expect(session.id, 'OLD-WEBVIEW');
  });

  for (final (name, view) in [
    (
      'login',
      (ZidSession s) => ZidLoginView(session: s, storeHost: 'demo.zid.store'),
    ),
    (
      'checkout',
      (ZidSession s) =>
          ZidCheckoutView(session: s, storeHost: 'demo.zid.store'),
    ),
  ]) {
    testWidgets('the $name view loads its page on the native session', (
      tester,
    ) async {
      final session = ZidSession()..capture(['session=FRESH-NATIVE; Path=/']);

      await tester.pumpWidget(MaterialApp(home: view(session)));
      await tester.pumpAndSettle();

      final platform = WebViewPlatform.instance! as FakePlatform;
      expect(platform.controller.sessionAtLoad, 'FRESH-NATIVE');
    });
  }
}
