// ignore: deprecated_member_use, Flutter 3.47+ moved it to material_ui; older Flutter has only this one.
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zid_mobile_sdks/zid_mobile_sdks.dart' hide Image;

import 'support/fake_api.dart';

void main() {
  group('ZidScreen', () {
    test('keeps the blocks it knows and skips the ones it does not', () {
      final screen = ZidScreen.parse('''
        {"version": 1,
         "title": {"en": "Home", "ar": "الرئيسية"},
         "blocks": [
           {"type": "text", "text": {"en": "Welcome", "ar": "أهلا"}},
           {"type": "not_a_block"},
           "not a block at all",
           {"type": "links", "items": [{"label": "Help", "action": {"type": "open_cart"}}]}
         ]}
      ''');
      expect(screen.blocks.map((block) => block['type']), ['text', 'links']);
    });

    test('skips a known block that misses a required field', () {
      final screen = ZidScreen.fromJson({
        'version': 1,
        'blocks': [
          {'type': 'text'},
          {'type': 'image'},
          {'type': 'image', 'src': 'http://cdn.example/a.jpg'},
          {'type': 'banner'},
          {
            'type': 'banner',
            'slides': [
              {'title': 'no image'},
            ],
          },
          {'type': 'links'},
          {'type': 'image', 'src': 'https://cdn.example/a.jpg'},
        ],
      });
      expect(screen.blocks.map((block) => block['type']), ['image']);
    });

    test('skips a known block whose field has the wrong type', () {
      final bad = <Map<String, Object?>>[
        {'type': 'banner', 'slides': 'oops'},
        {'type': 'banner', 'slides': 5},
        {
          'type': 'banner',
          'slides': [
            {'title': 'Broken'},
            {'image': 'https://cdn.example/b.jpg'},
          ],
        },
        {'type': 'links', 'items': 'oops'},
        {
          'type': 'links',
          'items': [<String, Object?>{}],
        },
        {'type': 'image', 'src': 5},
        {'type': 'text', 'text': 'Hi', 'style': 5},
        {
          'type': 'image',
          'src': 'https://cdn.example/a.jpg',
          'aspect_ratio': '2',
        },
        {
          'type': 'banner',
          'slides': [
            {'image': 'https://cdn.example/b.jpg'},
          ],
          'aspect_ratio': '2',
        },
        {
          'type': 'banner',
          'slides': [
            {'image': 'https://cdn.example/b.jpg'},
          ],
          'autoplay_seconds': '2',
        },
        {'type': 'product_grid', 'limit': '12'},
        {'type': 'product_grid', 'columns': '2'},
        {'type': 'product_grid', 'source': 'x'},
        {'type': 'product_detail', 'product': 5},
        {'type': 'category_list', 'columns': '3'},
        {
          'type': 'text',
          'text': 'Hi',
          'action': {'type': 'open_url', 'url': 5},
        },
        {
          'type': 'text',
          'text': 'Hi',
          'action': {'type': 'open_category', 'category': 5},
        },
        {'type': 'text', 'text': 'Hi', 'action': 'oops'},
        {
          'type': 'text',
          'text': 'Hi',
          'action': {'type': 'teleport'},
        },
        {'type': 'brand_list', 'layout': 'table'},
        {
          'type': 'text',
          'text': 'Hi',
          'action': {'type': 'open_brand'},
        },
        {'type': 'blog_list', 'limit': 49},
        {'type': 'blog_post', 'post': ''},
        {'type': 'page', 'color': 'red'},
        {'type': 'faqs', 'limit': 3},
        {'type': 'shipping_payment', 'title': 'x'},
        {
          'type': 'text',
          'text': 'Hi',
          'action': {'type': 'open_blog'},
        },
        {
          'type': 'text',
          'text': 'Hi',
          'action': {'type': 'open_page', 'page': 'a', 'url': 'https://x'},
        },
      ];
      for (final block in bad) {
        expect(
          ZidScreen.fromJson({
            'version': 1,
            'blocks': [block],
          }).blocks,
          isEmpty,
          reason: '$block',
        );
      }
    });

    test('keeps a whole number written as a float, as JSON Schema does', () {
      final screen = ZidScreen.fromJson({
        'version': 1,
        'blocks': [
          {'type': 'category_list', 'columns': 3.0},
          {'type': 'product_grid', 'limit': 12.0},
          {'type': 'product_grid', 'limit': 2.5},
          {'type': 'brand_list', 'title': 'Brands', 'columns': 2.0},
          {
            'type': 'text',
            'text': 'Add',
            'action': {'type': 'add_to_cart', 'product': 'p1', 'quantity': 2.0},
          },
        ],
      });
      expect(screen.blocks.map((block) => block['type']), [
        'category_list',
        'product_grid',
        'brand_list',
        'text',
      ]);
      final action = ZidAction.fromJson(
        (screen.blocks.last['action'] as Map).cast<String, Object?>(),
      );
      expect(action.quantity, 2);
    });

    test('keeps the content blocks and their actions', () {
      final screen = ZidScreen.fromJson({
        'version': 1,
        'blocks': [
          {'type': 'blog_list', 'limit': 12},
          {'type': 'blog_post', 'post': 'hello-world'},
          {'type': 'page'},
          {'type': 'faqs'},
          {'type': 'shipping_payment'},
          {
            'type': 'text',
            'text': 'Hi',
            'action': {'type': 'open_blog', 'post': 'hello-world'},
          },
          {
            'type': 'text',
            'text': 'Hi',
            'action': {'type': 'open_page', 'page': 'about-us'},
          },
        ],
      });
      expect(screen.blocks.map((block) => block['type']), [
        'blog_list',
        'blog_post',
        'page',
        'faqs',
        'shipping_payment',
        'text',
        'text',
      ]);
      final blog = ZidAction.fromJson(
        (screen.blocks[5]['action'] as Map).cast<String, Object?>(),
      );
      expect([blog.type, blog.post], ['open_blog', 'hello-world']);
      final page = ZidAction.fromJson(
        (screen.blocks[6]['action'] as Map).cast<String, Object?>(),
      );
      expect([page.type, page.page], ['open_page', 'about-us']);
    });

    test('refuses a screen it cannot render', () {
      expect(() => ZidScreen.parse('[]'), throwsA(isA<ZidScreenException>()));
      expect(
        () => ZidScreen.parse('{"version": 2, "blocks": []}'),
        throwsA(isA<ZidScreenException>()),
      );
      expect(
        () => ZidScreen.parse('{"version": 1}'),
        throwsA(isA<ZidScreenException>()),
      );
      expect(
        () => ZidScreen.parse('not json'),
        throwsA(isA<FormatException>()),
      );
    });

    test('text picks the shopper language, then English, then what it has', () {
      const value = {'en': 'Welcome', 'ar': 'أهلا', 'fr': 'Bienvenue'};
      expect(ZidScreen.text(value, language: 'ar'), 'أهلا');
      expect(ZidScreen.text(value, language: 'de'), 'Welcome');
      expect(ZidScreen.text({'fr': 'Bienvenue'}, language: 'de'), 'Bienvenue');
      expect(ZidScreen.text('plain', language: 'ar'), 'plain');
      expect(ZidScreen.text(null), isNull);
    });
  });

  group('ZidScreenView', () {
    FakeApi api() => FakeApi({
      'GET /api/v1/products': {
        'count': 2,
        'results': [
          {
            'id': 'p1',
            'name': 'Bottle',
            'slug': 'bottle',
            'formatted_price': 'SAR 10',
          },
          {
            'id': 'p2',
            'name': 'Mug',
            'slug': 'mug',
            'formatted_price': 'SAR 20',
          },
        ],
      },
      'GET /api/v1/cart': cartJson(2),
    });

    final screen = ZidScreen.fromJson({
      'version': 1,
      'blocks': [
        {
          'type': 'text',
          'text': {'en': 'Welcome', 'ar': 'أهلا'},
          'style': 'title',
        },
        {'type': 'product_grid', 'limit': 2, 'columns': 2},
        {
          'type': 'cart_button',
          'label': {'en': 'Cart'},
        },
      ],
    });

    testWidgets('renders text, products and the cart count', (tester) async {
      tester.view.physicalSize = const Size(800, 3000);
      addTearDown(tester.view.reset);
      final actions = <ZidAction>[];
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: ZidScreenView(
              screen: screen,
              client: fakeClient(api()),
              language: 'ar',
              onAction: actions.add,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('أهلا'), findsOneWidget);
      expect(find.text('Bottle'), findsOneWidget);
      expect(find.text('SAR 20'), findsOneWidget);
      expect(find.text('Cart'), findsOneWidget);
      expect(find.text('2'), findsOneWidget);
    });

    testWidgets('a grid without columns takes the theme card columns', (
      tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: ZidScreenView(
              screen: ZidScreen.fromJson({
                'version': 1,
                'blocks': [
                  {'type': 'product_grid', 'limit': 2},
                ],
              }),
              client: fakeClient(api()),
              theme: readTheme({
                'settings': {
                  'product_card_columns_mobile': 1,
                  'theme_background': '#112233',
                  'theme_foreground': '#FFFFFF',
                },
              }),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      final grid = tester.widget<GridView>(find.byType(GridView));
      expect(
        (grid.gridDelegate as SliverGridDelegateWithFixedCrossAxisCount)
            .crossAxisCount,
        1,
      );
      expect(
        tester
            .widgetList<Material>(find.byType(Material))
            .any((b) => b.color == const Color(0xFF112233)),
        isTrue,
      );
      expect(
        tester
            .renderObject<RenderParagraph>(find.text('Mug').first)
            .text
            .style
            ?.color,
        const Color(0xFFFFFFFF),
      );
    });

    testWidgets('a product tap opens that product', (tester) async {
      final actions = <ZidAction>[];
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: ZidScreenView(
              screen: screen,
              client: fakeClient(api()),
              language: 'en',
              onAction: actions.add,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('Mug'));
      await tester.pump();

      expect(actions.single.type, 'open_product');
      expect(actions.single.product, 'mug');
    });

    testWidgets(
      'the blogs page lists the posts with their category filters, and a tap opens the post',
      (tester) async {
        tester.view.physicalSize = const Size(2400, 9000);
        addTearDown(tester.view.reset);
        final api = contentApi();
        final actions = <ZidAction>[];
        await tester.pumpWidget(
          _app(
            ZidScreenView(
              screen: kitPage('blogs'),
              client: fakeClient(api),
              onAction: actions.add,
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(_texts(tester), [
          'All Posts',
          'News',
          'Zid in Saudi',
          'A short look.',
        ]);
        expect(_images(tester).first, 'https://img.zid.store/large/c1');

        await tester.tap(find.text('News'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Zid in Saudi'));
        await tester.pumpAndSettle();

        expect(actions.single.type, 'open_blog');
        expect(actions.single.post, 'zid-in-saudi');
        expect(_urls(api), [
          '/api/v1/blogs-categories',
          '/api/v1/blogs-posts?page_size=48',
          '/api/v1/blogs-posts?page_size=48&category=news',
        ]);
      },
    );

    testWidgets('the blog page shows the post the app opened, its content '
        'as text', (tester) async {
      tester.view.physicalSize = const Size(2400, 9000);
      addTearDown(tester.view.reset);
      final api = contentApi();
      await tester.pumpWidget(
        _app(
          ZidScreenView(
            screen: kitPage('blog'),
            client: fakeClient(api),
            post: 'zid-in-saudi',
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(_texts(tester), ['Zid in Saudi', 'First & best\nSecond']);
      expect(_images(tester).single, 'https://img.zid.store/large/c1');
      expect(_urls(api), ['/api/v1/blogs/zid-in-saudi']);
    });

    testWidgets(
      'the page page shows the page the app opened, and the faqs page every '
      'question with its answer as text',
      (tester) async {
        tester.view.physicalSize = const Size(2400, 9000);
        addTearDown(tester.view.reset);
        final api = contentApi();
        final client = fakeClient(api);
        await tester.pumpWidget(
          _app(
            ZidScreenView(
              screen: kitPage('page'),
              client: client,
              page: 'about-us',
            ),
          ),
        );
        await tester.pumpAndSettle();
        expect(_texts(tester), ['About us', 'Who\nWe sell coffee.']);

        await tester.pumpWidget(
          _app(ZidScreenView(screen: kitPage('faqs'), client: client)),
        );
        await tester.pumpAndSettle();
        expect(_texts(tester), [
          'Refunds?',
          'Within 14 days\n. 5 work days',
          'Shipping?',
          '3 days',
        ]);
        expect(_urls(api), ['/api/v1/pages/about-us', '/api/v1/pages/faqs']);
      },
    );

    testWidgets(
      'the shipping and payment page lists shipping costs, enabled payment '
      'methods and visible banks',
      (tester) async {
        tester.view.physicalSize = const Size(2400, 9000);
        addTearDown(tester.view.reset);
        await tester.pumpWidget(
          _app(
            ZidScreenView(
              screen: kitPage('shipping_payment'),
              client: fakeClient(contentApi()),
              language: 'ar',
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(_texts(tester), [
          'Shipping',
          'SMSA',
          'Starting from 21 SAR',
          'To 105 SAR',
          'Cash on delivery 0 SAR',
          'Store Courier',
          '10 SAR',
          'Payment',
          'Cash on Delivery',
          'اس تي سي باي',
          '5.00 SAR',
          'Bank accounts',
          'Test Bank',
          'Coffee Co',
          '111',
          'SA00 0000',
        ]);
      },
    );

    testWidgets(
      'a home screen shows a category list by ids at any depth in that order, '
      'and testimonials as quotes',
      (tester) async {
        tester.view.physicalSize = const Size(2400, 9000);
        addTearDown(tester.view.reset);
        final api = FakeApi({
          'GET /api/v1/categories': [
            {
              'id': 1,
              'name': 'Phones',
              'sub_categories': [
                {
                  'id': 11,
                  'name': 'Cases',
                  'sub_categories': [
                    {'id': 111, 'name': 'Clear', 'sub_categories': <Object?>[]},
                  ],
                },
              ],
            },
            {'id': 2, 'name': 'Watches', 'sub_categories': <Object?>[]},
            {'id': 3, 'name': 'Hidden', 'sub_categories': <Object?>[]},
          ],
        });
        await tester.pumpWidget(
          _app(
            ZidScreenView(
              screen: ZidScreen.fromJson({
                'version': 1,
                'blocks': [
                  {'type': 'category_list', 'title': 'Shop', 'ids': '2,111,11'},
                  {
                    'type': 'testimonials',
                    'title': 'Reviews',
                    'items': [
                      {'text': 'Great', 'name': 'Raghad', 'rating': 5},
                      {'text': 'Fast'},
                    ],
                  },
                ],
              }),
              client: fakeClient(api),
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(_texts(tester), [
          'Shop',
          'Watches',
          'Clear',
          'Cases',
          'Reviews',
          'Great',
          'Raghad',
          '★★★★★',
          'Fast',
        ]);
        expect(
          find.byWidgetPredicate(
            (widget) => widget is Semantics && widget.properties.label == '5/5',
          ),
          findsOneWidget,
        );
      },
    );
  });
}

Widget _app(Widget child) => MaterialApp(home: Scaffold(body: child));

List<String> _texts(WidgetTester tester) => [
  for (final text in tester.widgetList<Text>(find.byType(Text)))
    text.data ?? '',
];

List<String> _images(WidgetTester tester) => [
  for (final image in tester.widgetList<Image>(find.byType(Image)))
    (image.image as NetworkImage).url,
];

List<String> _urls(FakeApi api) => [
  for (final request in api.requests)
    '${request.uri.path}${request.uri.hasQuery ? '?${request.uri.query}' : ''}',
];

FakeApi contentApi() {
  const cover = {
    'id': 'c1',
    'post_id': 'p1',
    'type': 'cover',
    'kind': 'image',
    'image': {
      'full_size': 'https://media.zid.store/blogs/c1',
      'large': 'https://img.zid.store/large/c1',
    },
  };
  return FakeApi({
    'GET /api/v1/blogs-categories': {
      'count': 2,
      'results': [
        {'id': 'k1', 'name': 'All Posts', 'slug': 'posts', 'is_default': true},
        {'id': 'k2', 'name': 'News', 'slug': 'news', 'is_default': false},
      ],
    },
    'GET /api/v1/blogs-posts': {
      'count': 1,
      'page': 1,
      'page_size': 48,
      'results': [
        {
          'id': 'p1',
          'title': 'Zid in Saudi',
          'slug': 'zid-in-saudi',
          'snippet': 'A short look.',
          'content': null,
          'cover': cover,
        },
      ],
    },
    'GET /api/v1/blogs/zid-in-saudi': {
      'id': 'p1',
      'title': 'Zid in Saudi',
      'slug': 'zid-in-saudi',
      'content': '<p>First &amp; best</p><p>Second</p>',
      'cover': cover,
    },
    'GET /api/v1/pages/faqs': {
      'id': null,
      'title': '',
      'slug': null,
      'content': [
        {
          'id': 1,
          'question': 'Refunds?',
          'answer':
              '<div>Within 14 days</div>'
              '<div>.&nbsp;<strong>5 work days</strong></div>',
        },
        {'id': 2, 'question': 'Shipping?', 'answer': '<p>3 days</p>'},
      ],
    },
    'GET /api/v1/pages/about-us': {
      'id': 7,
      'title': 'About us',
      'slug': 'about-us',
      'content': '<h2>Who</h2><p>We sell coffee.</p>',
    },
    'GET /api/v1/shipping-and-payment': {
      'shipping_methods': [
        {
          'id': 1,
          'name': 'SMSA',
          'cost': [
            {'title': 'Starting from', 'cost_string': '21 SAR'},
            {'title': 'To', 'cost_string': '105 SAR'},
          ],
          'cod_fee': [
            {'title': '', 'cod_fee_string': '0 SAR', 'is_cod_enabled': true},
          ],
        },
        {
          'id': 2,
          'name': 'Store Courier',
          'cost': [
            {'title': '', 'cost_string': '10 SAR'},
          ],
          'cod_fee': [
            {'title': '', 'cod_fee_string': '0 SAR', 'is_cod_enabled': false},
          ],
        },
      ],
      'payment_methods': [
        {
          'id': 1,
          'enabled': true,
          'code': 'zid_cod',
          'name': 'Cash on Delivery',
          'fees': 0,
          'fees_string': '0.00 SAR',
        },
        {
          'id': 2,
          'enabled': true,
          'code': 'prepaid_stcpay',
          'name': {'ar': 'اس تي سي باي', 'en': 'StcPay'},
          'fees': 5,
          'fees_string': '5.00 SAR',
        },
        {'id': 3, 'enabled': false, 'code': 'tabby', 'name': 'Tabby'},
      ],
      'banks': [
        {
          'id': 1,
          'account_number': '111',
          'iban': 'SA00 0000',
          'beneficiary_name': 'Coffee Co',
          'is_visible': 1,
          'bank': {'id': 9, 'name': 'Test Bank'},
        },
        {
          'id': 2,
          'account_number': '222',
          'iban': 'SA00 1111',
          'beneficiary_name': 'Hidden',
          'is_visible': 0,
          'bank': {'id': 9, 'name': 'Hidden Bank'},
        },
      ],
    },
  });
}
