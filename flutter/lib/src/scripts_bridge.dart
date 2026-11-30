import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/widgets.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:webview_flutter_android/webview_flutter_android.dart';
// ignore: implementation_imports
import 'package:webview_flutter_android/src/android_webkit.g.dart'
    as android_webkit;

import 'generated/generated.dart';
import 'kit.dart';
import 'session.dart' show zidStoreBase;

const _idle = Duration(seconds: 30);

/// Runs the store's tracking snippets in one hidden WebView so native pages report like the web storefront.
///
/// Mount it once at the app root and keep its [GlobalKey] to call [ZidScriptsBridgeState.send].
class ZidScriptsBridge extends StatefulWidget {
  const ZidScriptsBridge({
    super.key,
    required this.storeHost,
    this.scripts = true,
    this.dio,
  });

  final String storeHost;

  /// False when the app has no tracking scripts: nothing is fetched and no WebView is created.
  final bool scripts;

  /// The app's HTTP client, for its interceptors and for tests.
  final Dio? dio;

  @override
  State<ZidScriptsBridge> createState() => ZidScriptsBridgeState();
}

class ZidScriptsBridgeState extends State<ZidScriptsBridge>
    with WidgetsBindingObserver {
  String? _html;
  bool _loaded = false;
  WebViewController? _controller;
  bool _ready = false;
  final _pending = <String>[];
  Timer? _idleTimer;

  bool get _paused {
    final state = WidgetsBinding.instance.lifecycleState;
    return state == AppLifecycleState.paused ||
        state == AppLifecycleState.hidden;
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    if (!widget.scripts) return;
    WidgetsBinding.instance.addPostFrameCallback((_) => _load());
  }

  Future<void> _load() async {
    if (!mounted) return;
    try {
      final dio = (widget.dio ?? Dio()).clone(
        options: (widget.dio?.options ?? BaseOptions()).copyWith(
          baseUrl: '${zidStoreBase(widget.storeHost)}${ZidMobileSdks.basePath}',
        ),
      );
      final api = ZidMobileSdks(dio: dio).getStorefrontApi();
      final (scripts, settings) = await (
        api.storeScripts(),
        dio.get<Object>('/settings'),
      ).wait;
      if (!mounted) return;
      final data = settings.data;
      final uuid = data is Map ? '${data['uuid'] ?? ''}' : '';
      _html = scriptsBridgeHtml(scripts.data?.value, uuid);
      if (_pending.isNotEmpty) setState(_mount);
    } catch (_) {
    } finally {
      _loaded = true;
      if (_html == null) _pending.clear();
    }
  }

  void _mount() {
    final html = _html;
    if (html == null || _paused || _controller != null) return;
    final controller = WebViewController();
    controller
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageFinished: (_) {
            if (identical(_controller, controller)) _flush();
          },
        ),
      )
      ..loadHtmlString(html, baseUrl: zidStoreBase(widget.storeHost));
    _controller = controller;
    _idleTimer?.cancel();
    _idleTimer = Timer(_idle, _release);
  }

  void _flush() {
    _ready = true;
    final pending = _pending.toList();
    _pending.clear();
    for (final js in pending) {
      _controller?.runJavaScript(js);
    }
  }

  /// Sends one native event to the store's matching snippet; calls made before the page loads queue.
  void send(
    ScriptsEvent event,
    Map<String, Object?> product, [
    int quantity = 1,
  ]) {
    if (!widget.scripts || (_loaded && _html == null)) return;
    final js = '${scriptsEventCall(event, product, quantity)}true;';
    final controller = _controller;
    if (_ready && controller != null) {
      controller.runJavaScript(js);
    } else {
      _pending.add(js);
    }
    if (controller == null) {
      if (_html != null) setState(_mount);
    } else {
      _idleTimer?.cancel();
      _idleTimer = Timer(_idle, _release);
    }
  }

  void _release() {
    final controller = _controller;
    if (!mounted || controller == null) return;
    setState(() {
      _ready = false;
      // webview_flutter has no pause: blank the page now, then drop the view.
      controller.loadRequest(Uri.parse('about:blank'));
      _controller = null;
    });
    WidgetsBinding.instance.addPostFrameCallback((_) => _destroy(controller));
  }

  // shortcut: reaches into webview_flutter_android's generated API, drop it once the plugin exposes a dispose.
  static void _destroy(WebViewController controller) {
    if (controller.platform case final AndroidWebViewController android) {
      android_webkit.PigeonInstanceManager.instance
          .getInstanceWithWeakReference<android_webkit.WebView>(
            android.webViewIdentifier,
          )
          ?.destroy();
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.hidden) {
      _release();
    } else if (state == AppLifecycleState.resumed && _pending.isNotEmpty) {
      setState(_mount);
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _idleTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final controller = _controller;
    if (!widget.scripts || _html == null || controller == null) {
      return const SizedBox.shrink();
    }
    return Transform.translate(
      offset: const Offset(-10, -10),
      child: SizedBox(
        width: 1,
        height: 1,
        child: WebViewWidget(controller: controller),
      ),
    );
  }
}
