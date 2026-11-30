// ignore: deprecated_member_use, Flutter 3.47+ moved it to material_ui; older Flutter has only this one.
import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zid_mobile_sdks/zid_mobile_sdks.dart' hide Image;

import 'support/fake_api.dart';

Widget host(Widget child) => MaterialApp(home: Scaffold(body: child));

ZidScreen one(Map<String, Object?> block) => ZidScreen.fromJson({
  'version': 1,
  'blocks': [block],
});

Future<void> render(
  WidgetTester tester,
  FakeApi api,
  Map<String, Object?> block, {
  Listenable? cartChanged,
}) async {
  await tester.pumpWidget(
    host(
      ZidScreenView(
        screen: one(block),
        client: fakeClient(api),
        language: 'en',
        cartChanged: cartChanged,
      ),
    ),
  );
  await tester.pumpAndSettle();
}

final noProducts = FakeApi({
  'GET /api/v1/products': {'count': 0, 'results': <Object?>[]},
});

Map<String, Object?> cartItem(int quantity) => {
  'id': 11,
  'product_id': 'p1',
  'name': 'Coat',
  'quantity': quantity,
  'sku': 'c1',
  'url': 'https://demo.zid.store/products/coat',
  'error_message': '',
  'is_discounted': false,
  'is_original_product_available': true,
  'is_product_price_updated': false,
  'is_published': true,
  'is_taxable': false,
  for (final k in ['gross_price', 'net_price', 'price', 'tax_amount']) k: 50,
  for (final k in ['gross_price_string', 'net_price_string', 'price_string'])
    k: '50 SAR',
  'tax_amount_string': '0 SAR',
  'tax_percentage': 0,
  'total': 50 * quantity,
  'total_string': '${50 * quantity} SAR',
};

Map<String, Object?> cartWith(int quantity) => {
  ...cartJson(quantity),
  'products': [if (quantity > 0) cartItem(quantity)],
  'totals': [
    {
      'code': 'total',
      'title': 'Total',
      'value': 50 * quantity,
      'value_string': '${50 * quantity} SAR',
    },
  ],
};

const reviewedId = '9890636a-01fb-4287-a613-e07e896c6a1c';
final feedbackApi = FakeApi({
  'GET /api/v1/products/new': {'id': reviewedId, 'slug': 'new'},
  'GET /api/v1/products/$reviewedId/reviews': {
    'count': 5,
    'results': [
      {
        'id': 'r1',
        'rating': 4,
        'comment': 'Great',
        'is_anonymous': false,
        'customer': {'name': 'Sara'},
        'reply': {'text': 'Thanks'},
      },
      {
        'id': 'r2',
        'rating': 5,
        'is_anonymous': true,
        'customer': {'name': 'Hidden'},
      },
    ],
  },
  'GET /api/v1/products/$reviewedId/questions': {
    'count': 1,
    'results': [
      {
        'id': 'q1',
        'question': 'Size?',
        'answers': [
          {'id': 'a1', 'answer': 'M'},
        ],
      },
    ],
  },
});

void main() {
  testWidgets('product_grid sends source.categories as the categories query', (
    tester,
  ) async {
    final api = FakeApi({
      'GET /api/v1/products': {'count': 0, 'results': <Object?>[]},
    });
    await render(tester, api, {
      'type': 'product_grid',
      'source': {'categories': '7,8'},
    });

    expect(api.requests.single.uri.queryParameters['categories'], '7,8');
  });

  testWidgets('product_grid resolves a category slug to its id', (
    tester,
  ) async {
    final api = FakeApi({
      'GET /api/v1/categories': [
        {
          'id': 1,
          'slug': 'root',
          'sub_categories': [
            {'id': 2, 'slug': 'child'},
          ],
        },
      ],
      'GET /api/v1/products': {'count': 0, 'results': <Object?>[]},
    });
    await tester.pumpWidget(
      host(
        ZidScreenView(
          screen: one({'type': 'product_grid'}),
          client: fakeClient(api),
          language: 'en',
          category: 'child',
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(api.requests.last.uri.queryParameters['categories'], '2');
  });

  testWidgets('product_grid sends no query parameter for an unset filter', (
    tester,
  ) async {
    final api = FakeApi({
      'GET /api/v1/products': {'count': 0, 'results': <Object?>[]},
    });
    await render(tester, api, {'type': 'product_grid'});

    expect(api.requests.single.uri.queryParameters.keys, ['page_size']);
  });

  testWidgets('product_grid reads a whole-number float limit as an int', (
    tester,
  ) async {
    final api = FakeApi({
      'GET /api/v1/products': {'count': 0, 'results': <Object?>[]},
    });
    await render(tester, api, {
      'type': 'product_grid',
      'limit': 12.0,
      'columns': 3.0,
    });

    expect(tester.takeException(), isNull);
    expect(api.requests.single.uri.queryParameters['page_size'], '12');
  });

  testWidgets('a product tile shows the sale price of a discounted product', (
    tester,
  ) async {
    final api = FakeApi({
      'GET /api/v1/products': {
        'count': 1,
        'results': [
          {
            'id': 'p1',
            'name': 'Bottle',
            'slug': 'bottle',
            'formatted_price': 'SAR 20',
            'formatted_sale_price': 'SAR 15',
          },
        ],
      },
    });
    await render(tester, api, {'type': 'product_grid'});

    expect(find.text('SAR 15'), findsOneWidget);
  });

  testWidgets('a parent rebuild does not re-request the blocks', (
    tester,
  ) async {
    final api = FakeApi({
      'GET /api/v1/products': {'count': 0, 'results': <Object?>[]},
      'GET /api/v1/cart': cartJson(0),
    });
    final screen = ZidScreen.fromJson({
      'version': 1,
      'blocks': [
        {'type': 'product_grid'},
        {'type': 'cart_button'},
      ],
    });
    Widget app(Locale locale) => MaterialApp(
      locale: locale,
      home: Scaffold(
        body: ZidScreenView(screen: screen, client: fakeClient(api)),
      ),
    );
    await tester.pumpWidget(app(const Locale('en')));
    await tester.pumpAndSettle();
    await tester.pumpWidget(app(const Locale('ar')));
    await tester.pumpAndSettle();

    expect(api.requests.length, 2);
  });

  testWidgets('cart_button renders its label and refreshes its count', (
    tester,
  ) async {
    var count = 0;
    final api = FakeApi({'GET /api/v1/cart': () => cartJson(count)});
    final cartChanged = ValueNotifier(0);
    await render(tester, api, {
      'type': 'cart_button',
      'label': {'en': 'Basket', 'ar': 'سلة'},
    }, cartChanged: cartChanged);

    expect(find.text('Basket'), findsOneWidget);
    expect(find.text('3'), findsNothing);

    count = 3;
    cartChanged.value++;
    await tester.pumpAndSettle();

    expect(find.text('3'), findsOneWidget);
  });

  testWidgets('a floating cart_button floats', (tester) async {
    await render(tester, FakeApi({'GET /api/v1/cart': cartJson(0)}), {
      'type': 'cart_button',
      'placement': 'floating',
    });

    expect(find.byType(FloatingActionButton), findsOneWidget);
  });

  group('cart', () {
    testWidgets(
      'lists items and totals, writes each change, then tells the scripts bridge',
      (tester) async {
        var quantity = 2;
        final api = FakeApi({
          'GET /api/v1/cart': () => cartWith(quantity),
          'PATCH /api/v1/cart/items/11': () {
            quantity = 3;
            return {'cart_items_quantity': 3};
          },
          'DELETE /api/v1/cart/items/11': () {
            quantity = 0;
            return {'cart_items_quantity': 0};
          },
        });
        final changes = <List<Object>>[];
        final actions = <ZidAction>[];
        await tester.pumpWidget(
          host(
            ZidScreenView(
              screen: kitPage('cart'),
              client: fakeClient(api),
              language: 'en',
              onAction: actions.add,
              onCartChange: (event, item, n) =>
                  changes.add([event, item.productId, n]),
            ),
          ),
        );
        await tester.pumpAndSettle();
        expect(find.text('Coat'), findsOneWidget);
        expect(find.text('100 SAR'), findsNWidgets(2));
        expect(find.text('Total'), findsOneWidget);

        await tester.tap(find.byTooltip('Increase quantity'));
        await tester.pumpAndSettle();
        expect(find.text('3'), findsOneWidget);
        await tester.tap(find.text('Remove'));
        await tester.pumpAndSettle();
        expect(find.text('Your cart is empty'), findsOneWidget);

        final writes = api.requests.where((r) => r.method != 'GET');
        expect(writes.map((r) => '${r.method} ${r.uri.path}'), [
          'PATCH /api/v1/cart/items/11',
          'DELETE /api/v1/cart/items/11',
        ]);
        expect(writes.first.contentType, Headers.formUrlEncodedContentType);
        expect('${(writes.first.data as Map)['quantity']}', '3');
        expect(changes, [
          [ScriptsEvent.addToCart, 'p1', 1],
          [ScriptsEvent.removeFromCart, 'p1', 3],
        ]);
      },
    );

    testWidgets('Checkout sends open_checkout', (tester) async {
      final actions = <ZidAction>[];
      await tester.pumpWidget(
        host(
          ZidScreenView(
            screen: kitPage('cart'),
            client: fakeClient(FakeApi({'GET /api/v1/cart': cartWith(1)})),
            language: 'en',
            onAction: actions.add,
          ),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text('Checkout'));
      expect(actions.single.type, 'open_checkout');
    });

    testWidgets('a refused write tells the scripts bridge nothing', (
      tester,
    ) async {
      final changes = <ScriptsEvent>[];
      await tester.pumpWidget(
        host(
          ZidScreenView(
            screen: kitPage('cart'),
            client: fakeClient(FakeApi({'GET /api/v1/cart': cartWith(1)})),
            language: 'en',
            onCartChange: (event, _, _) => changes.add(event),
          ),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('Increase quantity'));
      await tester.pumpAndSettle();
      expect(changes, isEmpty);
      expect(find.textContaining('404'), findsOneWidget);
    });
  });

  testWidgets(
    'the reviews and questions pages resolve a slug and list everything',
    (tester) async {
      for (final page in ['reviews', 'questions']) {
        await tester.pumpWidget(
          host(
            ZidScreenView(
              key: ValueKey(page),
              screen: kitPage(page),
              client: fakeClient(feedbackApi),
              language: 'en',
              product: 'new',
            ),
          ),
        );
        await tester.pumpAndSettle();
      }
      expect(find.text('Questions (1)'), findsOneWidget);
      expect(find.text('Size?'), findsOneWidget);
      expect(find.text('M'), findsOneWidget);
      expect(
        feedbackApi.requests
            .where((r) => r.uri.path.endsWith('s'))
            .map((r) => r.uri.queryParameters['page_size']),
        ['48', '48'],
      );
    },
  );

  testWidgets('reviews show stars, comment, reply and hide anonymous names', (
    tester,
  ) async {
    final actions = <ZidAction>[];
    await tester.pumpWidget(
      host(
        ZidScreenView(
          screen: one({'type': 'reviews', 'limit': 3}),
          client: fakeClient(feedbackApi),
          language: 'en',
          product: reviewedId,
          onAction: actions.add,
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Reviews (5)'), findsOneWidget);
    expect(find.text('★★★★ Sara'), findsOneWidget);
    expect(find.text('Great'), findsOneWidget);
    expect(find.text('Thanks'), findsOneWidget);
    expect(find.text('★★★★★'), findsOneWidget);
    expect(find.textContaining('Hidden'), findsNothing);
    expect(feedbackApi.requests.last.uri.queryParameters['page_size'], '3');
    await tester.tap(find.text('See all'));
    expect(actions.single.type, 'open_screen');
    expect(actions.single.url, 'reviews');
  });

  group('category_list', () {
    final tree = FakeApi({
      'GET /api/v1/categories': [
        {
          'id': 1,
          'name': 'Root',
          'slug': 'root',
          'image': 'https://cdn.example/root.jpg',
          'sub_categories': [
            {
              'id': 2,
              'name': 'Child',
              'slug': 'child',
              'parent_id': 1,
              'sub_categories': [
                {'id': 6, 'name': 'Grandchild', 'slug': 'grandchild'},
              ],
            },
          ],
        },
        for (var i = 3; i <= 5; i++) {'id': i, 'name': 'C$i', 'slug': 'c$i'},
      ],
    });

    testWidgets('parent renders its sub-categories, by id or slug', (
      tester,
    ) async {
      await render(tester, tree, {'type': 'category_list', 'parent': '1'});
      expect(find.text('Child'), findsOneWidget);
      expect(find.text('Root'), findsNothing);

      await render(tester, tree, {'type': 'category_list', 'parent': 'root'});
      expect(find.text('Child'), findsOneWidget);

      await render(tester, tree, {'type': 'category_list', 'parent': 'child'});
      expect(find.text('Grandchild'), findsOneWidget);
    });

    testWidgets('fits a phone screen in every layout', (tester) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final long = FakeApi({
        'GET /api/v1/categories': [
          for (var i = 1; i <= 4; i++)
            {
              'id': i,
              'name': 'A category name long enough for two lines $i',
              'slug': 'c$i',
              'image': 'https://cdn.example/$i.jpg',
            },
        ],
      });
      for (final block in [
        {'type': 'category_list', 'layout': 'list'},
        {'type': 'category_list', 'columns': 4},
        {'type': 'category_list'},
        {'type': 'category_list', 'layout': 'carousel'},
      ]) {
        await render(tester, long, block);
        expect(tester.takeException(), isNull, reason: '$block');
        expect(find.byType(Image), findsNWidgets(4), reason: '$block');
      }
    });

    testWidgets('renders the category image URL', (tester) async {
      await render(tester, tree, {'type': 'category_list'});
      expect(find.byType(Image), findsOneWidget);
    });

    testWidgets('honours columns and the carousel layout', (tester) async {
      int columns() =>
          (tester.widget<GridView>(find.byType(GridView)).gridDelegate
                  as SliverGridDelegateWithFixedCrossAxisCount)
              .crossAxisCount;
      await render(tester, tree, {'type': 'category_list'});
      expect(columns(), 3);
      await render(tester, tree, {'type': 'category_list', 'columns': 4});
      expect(columns(), 4);
      await render(tester, tree, {'type': 'category_list', 'columns': 3.0});
      expect(columns(), 3);

      await render(tester, tree, {
        'type': 'category_list',
        'layout': 'carousel',
      });
      expect(find.byType(GridView), findsNothing);
      final list = tester.widget<ListView>(find.byType(ListView).last);
      expect(list.scrollDirection, Axis.horizontal);
    });
  });

  testWidgets('links renders the block title', (tester) async {
    await render(tester, FakeApi({}), {
      'type': 'links',
      'title': {'en': 'Help'},
      'items': [
        {
          'label': {'en': 'Contact us'},
          'action': {'type': 'open_url', 'url': 'https://example.com'},
        },
      ],
    });

    expect(find.text('Help'), findsOneWidget);
  });

  testWidgets('banner shows the slide subtitle and autoplays', (tester) async {
    await render(tester, FakeApi({}), {
      'type': 'banner',
      'autoplay_seconds': 2,
      'slides': [
        {
          'image': 'https://cdn.example/1.jpg',
          'title': {'en': 'Sale'},
          'subtitle': {'en': 'Up to 50%'},
        },
        {'image': 'https://cdn.example/2.jpg'},
      ],
    });
    expect(find.text('Up to 50%'), findsOneWidget);
    final pages = tester.widget<PageView>(find.byType(PageView));
    expect(pages.controller!.page, 0);

    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();

    expect(pages.controller!.page, 1);
  });

  testWidgets('a replaced screen loads its own blocks', (tester) async {
    final api = noProducts;
    api.requests.clear();
    await render(tester, api, {
      'type': 'product_grid',
      'source': {'q': 'first'},
    });
    await render(tester, api, {
      'type': 'product_grid',
      'source': {'q': 'second'},
    });

    expect(api.requests.map((r) => r.uri.queryParameters['q']), [
      'first',
      'second',
    ]);
  });

  group('kit pages', () {
    const brandId = '01a0c8da-3c7d-7a40-83dd-22dd7a3f372d';
    final brandJson = {
      'id': brandId,
      'slug': 'addidas',
      'name': 'addidas',
      'logo': 'https://cdn.example/logo.png',
      'url': 'https://demo.zid.store/brands/addidas',
    };

    testWidgets('brand_list lists brands and a tap opens the brand', (
      tester,
    ) async {
      final api = FakeApi({
        'GET /api/v1/brands': {
          'count': 1,
          'pages_count': 1,
          'results': [brandJson],
        },
      });
      final actions = <ZidAction>[];
      await tester.pumpWidget(
        host(
          ZidScreenView(
            screen: kitPage('brands'),
            client: fakeClient(api),
            language: 'en',
            onAction: actions.add,
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('addidas'), findsOneWidget);
      await tester.tap(find.text('addidas'));
      await tester.pump();
      expect(actions.single.type, 'open_brand');
      expect(actions.single.brand, 'addidas');
    });

    testWidgets(
      'the brand page resolves a slug to its id, the products page searches the query',
      (tester) async {
        final api = FakeApi({
          'GET /api/v1/brands/addidas': brandJson,
          'GET /api/v1/products': {'count': 0, 'results': <Object?>[]},
        });
        // One instance per page, as an app holds them, so a context change reaches a mounted page.
        final pages = {for (final name in ['brand', 'products']) name: kitPage(name)};
        Widget view({String page = 'brand', String? brand, String? query}) =>
            host(
              ZidScreenView(
                screen: pages[page]!,
                client: fakeClient(api),
                language: 'en',
                brand: brand,
                query: query,
              ),
            );

        await tester.pumpWidget(view(brand: 'addidas'));
        await tester.pumpAndSettle();
        expect(
          api.requests.map((r) => r.uri.path),
          contains('/api/v1/brands/addidas'),
        );
        expect(api.requests.last.uri.queryParameters['brand'], brandId);

        api.requests.clear();
        await tester.pumpWidget(view(brand: brandId));
        await tester.pumpAndSettle();
        expect(
          api.requests.map((r) => r.uri.path),
          isNot(contains('/api/v1/brands/addidas')),
        );
        expect(api.requests.last.uri.queryParameters['brand'], brandId);

        api.requests.clear();
        await tester.pumpWidget(view(page: 'products', query: 'mug'));
        await tester.pumpAndSettle();
        expect(api.requests.last.uri.queryParameters['q'], 'mug');

        await tester.pumpWidget(view(page: 'products', query: 'cap'));
        await tester.pumpAndSettle();
        expect(api.requests.last.uri.queryParameters['q'], 'cap');
      },
    );

    testWidgets(
      'the product page shows the description as text and its related products',
      (tester) async {
        tester.view.physicalSize = const Size(800, 3000);
        addTearDown(tester.view.reset);
        final api = FakeApi({
          'GET /api/v1/products/coat': {
            'id': 7,
            'slug': 'coat',
            'name': 'Coat',
            'description': '<p>Warm<br>wool &amp; silk</p>',
            'related_products_title': 'You may also like',
            'related_products': [
              {
                'id': 8,
                'slug': 'hat',
                'name': 'Hat',
                'formatted_price': 'SAR 10',
              },
            ],
          },
          'GET /api/v1/cart': cartJson(0),
        });
        final actions = <ZidAction>[];
        final page = kitPage('product');
        Widget view(String product) => host(
          ZidScreenView(
            screen: page,
            client: fakeClient(api),
            language: 'en',
            product: product,
            onAction: actions.add,
          ),
        );
        await tester.pumpWidget(view('coat'));
        await tester.pumpAndSettle();

        expect(find.text('Warm\nwool & silk'), findsOneWidget);
        expect(find.text('You may also like'), findsOneWidget);
        expect(find.text('Hat'), findsOneWidget);
        await tester.tap(find.text('Hat'));
        await tester.pump();
        expect(actions.last.type, 'open_product');
        expect(actions.last.product, 'hat');

        await tester.pumpWidget(view('hat'));
        await tester.pumpAndSettle();
        expect(
          api.requests.map((r) => r.uri.path),
          contains('/api/v1/products/hat'),
        );
      },
    );
  });
}
