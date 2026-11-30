import 'package:flutter_test/flutter_test.dart';
import 'package:zid_mobile_sdks/api.dart';

import 'support/fake_api.dart';

void main() {
  group('ZidCart', () {
    test('counts what the store says is in the cart', () async {
      final api = FakeApi({'GET /api/v1/cart': cartJson(3)});
      expect(await ZidCart(fakeClient(api)).count(), 3);
    });

    test('a cart with no products count is an empty cart', () async {
      final api = FakeApi({
        'GET /api/v1/cart': {...cartJson(0), 'products_count': null},
      });
      expect(await ZidCart(fakeClient(api)).count(), 0);
    });

    test('adds a product with its quantity', () async {
      final api = FakeApi({
        'POST /api/v1/cart/items': {
          'cart_items_quantity': 2,
          'item': {
            'id': 'item1',
            'product_id': 'p1',
            'quantity': 2,
            'name': 'Tea',
            'price': 10,
            'price_string': '10 SAR',
          },
        },
      });
      final item = await ZidCart(fakeClient(api)).add('p1', quantity: 2);

      expect(item.cartItemsQuantity, 2);
      expect(item.item?.id?.value, 'item1');
      final body = api.requests.single.data as Map;
      expect(body['product_id'], 'p1');
      expect(body['quantity'], 2);
    });

    test('changes and removes an item by its id', () async {
      final api = FakeApi({
        'PATCH /api/v1/cart/items/item1': {'cart_items_quantity': 4},
        'DELETE /api/v1/cart/items/item1': {'cart_items_quantity': 3},
      });
      final cart = ZidCart(fakeClient(api));

      expect((await cart.setQuantity('item1', 4)).cartItemsQuantity, 4);
      expect((await cart.remove('item1')).cartItemsQuantity, 3);
      expect(
        api.requests.map((request) => '${request.method} ${request.uri.path}'),
        ['PATCH /api/v1/cart/items/item1', 'DELETE /api/v1/cart/items/item1'],
      );
      expect((api.requests.first.data as Map)['quantity'], 4);
    });

    test('an empty answer is an error, not a silent null', () async {
      final api = FakeApi({});
      await expectLater(
        ZidCart(fakeClient(api)).cart(),
        throwsA(isA<Exception>()),
      );
    });
  });
}
