import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:zid_mobile_sdks/zid_mobile_sdks.dart';

void main() {
  final kit =
      jsonDecode(File('../spec/kit/fixtures.json').readAsStringSync())
          as Map<String, Object?>;

  test(
    'readTheme maps Growth layout settings and falls back to its defaults',
    () {
      final theme = _map(kit['theme']);
      _expectTheme(
        readTheme(theme['template_settings']),
        _map(theme['expected']),
      );
      _expectTheme(
        readTheme(<String, Object?>{}),
        _map(theme['expected_defaults']),
      );
      _expectTheme(readTheme(null), _map(theme['expected_defaults']));
    },
  );

  test('sectionType reads meta.type, then the Growth section file name', () {
    final sections = (kit['sections'] as List).cast<Map<String, Object?>>();
    for (final section in sections) {
      expect(sectionType(section['component']), section['type']);
    }
    String products() => 'products';
    final registry = <String, String Function()>{'products': products};
    expect(sectionRenderer(registry, sections[0]['component']), same(products));
    expect(
      sectionRenderer(registry, {'template': 'sections/toString.jinja'}),
      isNull,
    );
  });

  test(
    'scriptsBridgeHtml loads store scripts only and never checkout or purchase snippets',
    () {
      final scripts = _map(kit['scripts']);
      final uuid = scripts['store_uuid'] as String;
      final html = scriptsBridgeHtml(scripts['payload'], uuid);
      expect(html, scripts['html']);
      for (final part in (scripts['html_contains'] as List).cast<String>()) {
        expect(html, contains(part));
      }
      for (final part in (scripts['html_excludes'] as List).cast<String>()) {
        expect(html, isNot(contains(part)));
      }
      for (final empty in scripts['empty_payloads'] as List) {
        expect(scriptsBridgeHtml(empty, uuid), isNull);
      }
    },
  );

  test(
    'kitPage parses every built-in page with the blocks the shared fixtures pin',
    () {
      for (final page in _map(kit['pages']).entries) {
        expect(
          kitPage(page.key).blocks.map((block) => block['type']),
          page.value,
          reason: page.key,
        );
      }
      expect(() => kitPage('nope'), throwsA(isA<ZidScreenException>()));
    },
  );

  test(
    'urlAction maps storefront links to screen actions the same way in every SDK',
    () {
      for (final item
          in (kit['url_action'] as List).cast<Map<String, Object?>>()) {
        expect(
          urlAction(item['url']),
          item['action'],
          reason: '${item['url']}',
        );
      }
    },
  );

  test(
    'homeScreen maps template-settings home sections to the blocks the shared '
    'fixtures pin',
    () {
      for (final item in (kit['home'] as List).cast<Map<String, Object?>>()) {
        expect(
          homeScreen(item['template_settings']).blocks,
          ZidScreen.fromJson({'version': 1, 'blocks': item['blocks']}).blocks,
          reason: '${item['name']}',
        );
      }
      expect(homeScreen(null).blocks, isEmpty);
    },
  );

  test('htmlText turns API HTML into plain text the same way in every SDK', () {
    for (final item
        in (kit['html_text'] as List).cast<Map<String, Object?>>()) {
      expect(
        htmlText(item['html'] as String),
        item['text'],
        reason: '${item['html']}',
      );
    }
  });

  test(
    'scriptsEventCall builds the payload the storefront snippets expect',
    () {
      final events = _map(kit['events']);
      final product = _map(events['product']);
      final variant = _map(events['variant']);

      final view = scriptsEventCall(ScriptsEvent.productView, product);
      expect(
        view,
        'window.productDetailsEvent && window.productDetailsEvent('
        '${jsonEncode(_map(events['product_view'])['arg'])});',
      );
      expect(_parse(view), events['product_view']);

      final add = scriptsEventCall(ScriptsEvent.addToCart, variant, 2);
      expect(_parse(add), events['add_to_cart_variant_qty_2']);
      expect(
        _parse(
          scriptsEventCall(ScriptsEvent.removeFromCart, variant, 2),
        )['function'],
        'removeFromCartEvent',
      );
      expect(
        scriptsEventCall(ScriptsEvent.addToCart, {
          'id': '1',
          'name': '</script><script>x',
        }),
        isNot(contains('</script>')),
      );
    },
  );
}

Map<String, Object?> _map(Object? v) => v as Map<String, Object?>;

void _expectTheme(KitTheme theme, Map<String, Object?> expected) {
  expect(theme.colors, expected['colors']);
  expect(theme.fontFamily, expected['fontFamily']);
  expect(theme.radius, expected['radius']);
  expect(theme.cardColumns, expected['cardColumns']);
  expect(theme.cardImageAspectRatio, expected['cardImageAspectRatio']);
  final gifting = _map(expected['gifting']);
  expect(
    [
      theme.gifting.cartPage,
      theme.gifting.productPage,
      theme.gifting.addToCartPopup,
    ],
    [gifting['cartPage'], gifting['productPage'], gifting['addToCartPopup']],
  );
}

Map<String, Object?> _parse(String js) {
  final match = RegExp(
    r'^window\.(\w+) && window\.\1\((.*)\);$',
    dotAll: true,
  ).firstMatch(js)!;
  return {'function': match.group(1), 'arg': jsonDecode(match.group(2)!)};
}
