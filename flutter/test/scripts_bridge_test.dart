import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
// ignore: deprecated_member_use, Flutter 3.47+ moved it to material_ui; older Flutter has only this one.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:webview_flutter_platform_interface/webview_flutter_platform_interface.dart';
import 'package:zid_mobile_sdks/zid_mobile_sdks.dart';

import 'support/fake_api.dart';

const host = 'demo.zid.store';

class _Controller extends PlatformWebViewController {
  _Controller()
    : super.implementation(const PlatformWebViewControllerCreationParams());

  String? html;
  String? baseUrl;
  String? requested;
  final js = <String>[];

  @override
  Future<void> setJavaScriptMode(JavaScriptMode javaScriptMode) async {}

  @override
  Future<void> setPlatformNavigationDelegate(
    PlatformNavigationDelegate handler,
  ) async {}

  @override
  Future<void> loadHtmlString(String html, {String? baseUrl}) async {
    this.html = html;
    this.baseUrl = baseUrl;
  }

  @override
  Future<void> loadRequest(LoadRequestParams params) async {
    requested = params.uri.toString();
  }

  @override
  Future<void> runJavaScript(String javaScript) async {
    js.add(javaScript);
  }
}

class _Delegate extends PlatformNavigationDelegate {
  _Delegate()
    : super.implementation(const PlatformNavigationDelegateCreationParams());

  PageEventCallback? finished;

  @override
  Future<void> setOnPageFinished(PageEventCallback onPageFinished) async {
    finished = onPageFinished;
  }
}

class _Widget extends PlatformWebViewWidget {
  _Widget(super.params) : super.implementation();

  @override
  Widget build(BuildContext context) => const SizedBox.expand();
}

class _Platform extends WebViewPlatform {
  final controllers = <_Controller>[];
  final delegates = <_Delegate>[];

  @override
  PlatformWebViewController createPlatformWebViewController(
    PlatformWebViewControllerCreationParams params,
  ) {
    final controller = _Controller();
    controllers.add(controller);
    return controller;
  }

  @override
  PlatformNavigationDelegate createPlatformNavigationDelegate(
    PlatformNavigationDelegateCreationParams params,
  ) {
    final delegate = _Delegate();
    delegates.add(delegate);
    return delegate;
  }

  @override
  PlatformWebViewWidget createPlatformWebViewWidget(
    PlatformWebViewWidgetCreationParams params,
  ) => _Widget(params);
}

void main() {
  final kit =
      jsonDecode(File('../spec/kit/fixtures.json').readAsStringSync())
          as Map<String, Object?>;
  final scripts = kit['scripts'] as Map<String, Object?>;
  final payload = scripts['payload'];
  final emptyPayloads = scripts['empty_payloads'] as List;
  final variant = ((kit['events'] as Map)['variant'] as Map)
      .cast<String, Object?>();

  late _Platform platform;

  setUp(() {
    platform = _Platform();
    WebViewPlatform.instance = platform;
  });

  FakeApi serve(Object? scriptsPayload) => FakeApi({
    'GET /api/v1/scripts': scriptsPayload,
    'GET /api/v1/settings': scripts['settings_body'],
  });

  Future<GlobalKey<ZidScriptsBridgeState>> pump(
    WidgetTester tester,
    FakeApi api, {
    bool scripts = true,
  }) async {
    final key = GlobalKey<ZidScriptsBridgeState>();
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: ZidScriptsBridge(
            key: key,
            storeHost: host,
            scripts: scripts,
            dio: Dio()..httpClientAdapter = api,
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    return key;
  }

  testWidgets('scripts: false never fetches and never creates a WebView', (
    tester,
  ) async {
    final api = serve(payload);
    await pump(tester, api, scripts: false);
    expect(find.byType(WebViewWidget), findsNothing);
    expect(api.requests, isEmpty);
  });

  testWidgets('a store with no scripts gets no WebView', (tester) async {
    for (final empty in emptyPayloads) {
      await pump(tester, serve(empty));
      expect(
        find.byType(WebViewWidget),
        findsNothing,
        reason: jsonEncode(empty),
      );
    }
  });

  testWidgets(
    'one 1x1 off-screen WebView mounts on the first event, unmounts in the background and after 30 s idle',
    (tester) async {
      final api = serve(payload);
      final key = await pump(tester, api);
      expect(find.byType(WebViewWidget), findsNothing);

      key.currentState!.send(ScriptsEvent.productView, variant);
      await tester.pump();
      expect(find.byType(WebViewWidget), findsOneWidget);
      expect(tester.getSize(find.byType(WebViewWidget)), const Size(1, 1));
      expect(
        tester.getTopLeft(find.byType(WebViewWidget)),
        const Offset(-10, -10),
      );
      final controller = platform.controllers.single;
      expect(controller.html, contains('ADD_SNIPPET(productCart);'));
      expect(controller.html, isNot(contains('PURCHASE_SNIPPET')));
      expect(controller.baseUrl, 'https://$host');
      expect(api.requests.map((request) => request.uri.path).toList()..sort(), [
        '/api/v1/scripts',
        '/api/v1/settings',
      ]);

      // Call the handler directly: a paused binding disables frames, so the tree cannot rebuild.
      key.currentState!.didChangeAppLifecycleState(AppLifecycleState.paused);
      await tester.pump();
      expect(find.byType(WebViewWidget), findsNothing);
      expect(platform.controllers.single.requested, 'about:blank');

      key.currentState!.didChangeAppLifecycleState(AppLifecycleState.resumed);
      await tester.pump();
      expect(find.byType(WebViewWidget), findsOneWidget);
      expect(platform.controllers, hasLength(2));
      expect(
        platform.controllers.last.html,
        contains('ADD_SNIPPET(productCart);'),
      );
      await tester.pump(const Duration(seconds: 29));
      expect(find.byType(WebViewWidget), findsOneWidget);
      await tester.pump(const Duration(seconds: 1));
      expect(find.byType(WebViewWidget), findsNothing);
    },
  );

  testWidgets(
    'send() queues until the page loads, then injects the snippet call',
    (tester) async {
      final key = await pump(tester, serve(payload));
      key.currentState!.send(ScriptsEvent.addToCart, variant, 2);
      await tester.pump();
      final controller = platform.controllers.single;
      expect(controller.js, isEmpty);
      key.currentState!.didChangeAppLifecycleState(AppLifecycleState.resumed);
      await tester.pump();
      expect(platform.controllers, hasLength(1));

      platform.delegates.single.finished!('about:blank');
      await tester.pump();
      expect(controller.js, hasLength(1));
      expect(
        controller.js.single,
        matches(
          RegExp(
            r'^window\.addToCartEvent && window\.addToCartEvent\(.*"quantity":2.*\);true;$',
          ),
        ),
      );
      await tester.pump(const Duration(seconds: 30));
    },
  );

  testWidgets(
    'send() before the scripts arrive is kept (deep link to a product)',
    (tester) async {
      final key = GlobalKey<ZidScriptsBridgeState>();
      await tester.pumpWidget(
        MaterialApp(
          home: ZidScriptsBridge(
            key: key,
            storeHost: host,
            dio: Dio()..httpClientAdapter = serve(payload),
          ),
        ),
      );
      key.currentState!.send(ScriptsEvent.productView, variant);
      await tester.pumpAndSettle();

      platform.delegates.single.finished!('about:blank');
      await tester.pump();
      expect(platform.controllers.single.js, hasLength(1));
      expect(
        platform.controllers.single.js.single,
        startsWith('window.productDetailsEvent && '),
      );
      await tester.pump(const Duration(seconds: 30));
    },
  );

  testWidgets(
    'a released WebView finishing late does not mark the next page ready',
    (tester) async {
      final key = await pump(tester, serve(payload));
      key.currentState!.send(ScriptsEvent.productView, variant);
      await tester.pump();
      final first = platform.controllers.single;
      platform.delegates.single.finished!('about:blank');
      await tester.pump();
      expect(first.js, hasLength(1));

      await tester.pump(const Duration(seconds: 30));
      expect(find.byType(WebViewWidget), findsNothing);
      expect(first.requested, 'about:blank');

      key.currentState!.send(ScriptsEvent.addToCart, variant, 2);
      await tester.pump();
      expect(platform.controllers, hasLength(2));
      final second = platform.controllers.last;

      platform.delegates.first.finished!('about:blank');
      await tester.pump();
      expect(second.js, isEmpty);

      key.currentState!.send(ScriptsEvent.productView, variant);
      await tester.pump();
      expect(second.js, isEmpty);
    },
  );

  testWidgets(
    'an event still queued at release reaches the next page',
    (tester) async {
      final key = await pump(tester, serve(payload));
      key.currentState!.send(ScriptsEvent.productView, variant);
      await tester.pump();
      final first = platform.controllers.single;
      expect(first.js, isEmpty);

      await tester.pump(const Duration(seconds: 30));
      expect(first.requested, 'about:blank');

      platform.delegates.first.finished!('about:blank');
      await tester.pump();

      key.currentState!.send(ScriptsEvent.addToCart, variant, 2);
      await tester.pump();
      final second = platform.controllers.last;
      platform.delegates.last.finished!('about:blank');
      await tester.pump();

      expect(
        second.js.map((j) => j.contains('productDetailsEvent') || j.contains('addToCartEvent')).toList(),
        [true, true],
      );
    },
  );
}
