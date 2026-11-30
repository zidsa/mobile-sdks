import 'package:flutter_test/flutter_test.dart';
import 'package:zid_mobile_sdks/api.dart';

import 'support/fake_api.dart';

void main() {
  group('ZidSession', () {
    test(
      'keeps the cookies the server sets, and drops the ones it expires',
      () {
        final session = ZidSession();
        session.capture([
          'session=abc123; Path=/; HttpOnly; SameSite=lax',
          'guest=42; Path=/',
        ]);
        expect(session.id, 'abc123');
        expect(session.isSignedIn, isTrue);
        expect(session.cookieHeader, 'session=abc123; guest=42');

        session.capture(['guest=; Path=/; Max-Age=0', '=nameless; Path=/']);
        expect(session.cookies.keys, ['session']);
      },
    );

    test(
      'sends the cookies on every request and captures the ones the API sets back',
      () async {
        final api = FakeApi(
          {'GET /api/v1/cart': cartJson(1)},
          headers: {
            'set-cookie': ['session=rotated; Path=/; HttpOnly'],
          },
        );
        final session = ZidSession()..capture(['session=abc123; Path=/']);
        final client = fakeClient(api, session: session);

        await client.getCheckoutApi().getCart();

        final request = api.requests.single;
        expect(request.headers['cookie'], 'session=abc123');
        expect(session.id, 'rotated');
      },
    );

    test('a fresh session sends no cookie header', () async {
      final api = FakeApi({'GET /api/v1/cart': cartJson(0)});
      await fakeClient(api).getCheckoutApi().getCart();
      expect(api.requests.single.headers.containsKey('cookie'), isFalse);
    });

    test('a client with no session is anonymous and still works', () async {
      final api = FakeApi({'GET /api/v1/cart': cartJson(0)});
      final cart = await ZidCart(fakeClient(api)).cart();
      expect(cart.productsCount, 0);
    });
  });
}
