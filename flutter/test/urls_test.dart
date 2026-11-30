import 'package:flutter_test/flutter_test.dart';
import 'package:zid_mobile_sdks/zid_mobile_sdks.dart';

void main() {
  group('store URLs', () {
    test('the store base takes a bare host, with or without a scheme', () {
      expect(zidStoreBase('demo.zid.store'), 'https://demo.zid.store');
      expect(zidStoreBase('https://demo.zid.store/'), 'https://demo.zid.store');
      expect(() => zidStoreBase('  '), throwsArgumentError);
    });

    test('login goes to Zid login and returns to the account page', () {
      expect(
        zidLoginUri('demo.zid.store').toString(),
        'https://demo.zid.store/auth/login?redirect_to=/account/',
      );
    });

    test('checkout opens the store checkout page', () {
      expect(
        zidCheckoutUri('demo.zid.store').toString(),
        'https://demo.zid.store/checkout',
      );
    });
  });

  group('a login finishes', () {
    test('when the WebView lands on the account page', () {
      expect(
        zidIsLoginDone('https://demo.zid.store/account/', 'demo.zid.store'),
        isTrue,
      );
      expect(
        zidIsLoginDone(
          'https://demo.zid.store/account/orders',
          'demo.zid.store',
        ),
        isTrue,
      );
      expect(
        zidIsLoginDone('https://demo.zid.store/en/account/', 'demo.zid.store'),
        isTrue,
      );
      expect(
        zidIsLoginDone(
          'https://demo.zid.store/ar-sa/account/',
          'demo.zid.store',
        ),
        isTrue,
      );
    });

    test('and not on the login page, another host, or a look-alike path', () {
      expect(
        zidIsLoginDone(
          'https://demo.zid.store/auth/login?redirect_to=/account/',
          'demo.zid.store',
        ),
        isFalse,
      );
      expect(
        zidIsLoginDone('https://evil.example/account/', 'demo.zid.store'),
        isFalse,
      );
      expect(
        zidIsLoginDone('https://demo.zid.store/accounting', 'demo.zid.store'),
        isFalse,
      );
    });
  });

  group('the thank-you page', () {
    test('carries the order code in both of its shapes', () {
      expect(
        zidOrderCodeFromUrl(
          'https://demo.zid.store/order-completed/ZS-123/invoice',
          'demo.zid.store',
        ),
        'ZS-123',
      );
      expect(
        zidOrderCodeFromUrl(
          'https://demo.zid.store/orders/ZS-123/completed',
          'demo.zid.store',
        ),
        'ZS-123',
      );
      expect(
        zidOrderCodeFromUrl(
          'https://demo.zid.store/en-sa/order-completed/ZS-123/invoice',
          'demo.zid.store',
        ),
        'ZS-123',
      );
    });

    test('and every other page has none', () {
      expect(
        zidOrderCodeFromUrl(
          'https://demo.zid.store/checkout',
          'demo.zid.store',
        ),
        isNull,
      );
      expect(
        zidOrderCodeFromUrl(
          'https://demo.zid.store/order-completed/',
          'demo.zid.store',
        ),
        isNull,
      );
      expect(
        zidOrderCodeFromUrl(
          'https://demo.zid.store/orders/ZS-123',
          'demo.zid.store',
        ),
        isNull,
      );
      expect(zidOrderCodeFromUrl('not a url', 'demo.zid.store'), isNull);
      expect(
        zidOrderCodeFromUrl(
          'https://evil.example/order-completed/ZS-1/invoice',
          'demo.zid.store',
        ),
        isNull,
      );
    });
  });
}
