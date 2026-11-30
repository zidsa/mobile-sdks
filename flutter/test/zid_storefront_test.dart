import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:zid_mobile_sdks/api.dart';

void main() {
  test('storeApiBase takes a host or a URL', () {
    expect(storeApiBase('demo.zid.store'), 'https://demo.zid.store/api/v1');
    expect(
      storeApiBase(' https://demo.zid.store/products/x '),
      'https://demo.zid.store/api/v1',
    );
    expect(() => storeApiBase('https://'), throwsArgumentError);
  });

  test('client points at the store domain', () {
    expect(
      storefrontClient('demo.zid.store').dio.options.baseUrl,
      'https://demo.zid.store/api/v1',
    );
  });

  test('api.dart pulls in no Flutter or WebView code', () {
    final seen = <String>{};
    void walk(String path) {
      if (!seen.add(path)) return;
      final source = File(path).readAsStringSync();
      expect(source, isNot(contains('package:flutter/')), reason: path);
      expect(source, isNot(contains('package:webview_flutter')), reason: path);
      for (final m in RegExp(
        r"^(?:import|export) '([^:']+)'",
        multiLine: true,
      ).allMatches(source)) {
        walk(File(path).parent.uri.resolve(m[1]!).toFilePath());
      }
    }

    walk('lib/api.dart');
    expect(seen, contains(endsWith('session.dart')));
  });
}
