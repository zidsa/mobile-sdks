// ignore: deprecated_member_use, Flutter 3.47+ moved it to material_ui; older Flutter has only this one.
import 'package:flutter/material.dart';
import 'package:zid_mobile_sdks/zid_mobile_sdks.dart';

const storeHost = String.fromEnvironment(
  'STORE',
  defaultValue: 'demo.zid.store',
);
const scripts = bool.fromEnvironment('SCRIPTS', defaultValue: true);

void main() {
  debugPrint('ZidExample: scripts=${scripts ? 'on' : 'off'}');
  runApp(const MaterialApp(home: HomePage()));
}

final screens = <String, ZidScreen>{
  'home': homeScreen(null),
  'products': kitPage('products'),
  'product': kitPage('product'),
  'categories': kitPage('categories'),
  'category': kitPage('category'),
  'brands': kitPage('brands'),
  'brand': kitPage('brand'),
  'not_found': kitPage('not_found'),
  'cart': kitPage('cart'),
  'reviews': kitPage('reviews'),
  'questions': kitPage('questions'),
  'blogs': kitPage('blogs'),
  'blog': kitPage('blog'),
  'page': kitPage('page'),
  'faqs': kitPage('faqs'),
  'shipping_payment': kitPage('shipping_payment'),
};

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final session = ZidSession();
  late final client = storefrontClient(storeHost, session: session);
  late final cart = ZidCart(client);
  ZidScreen get screen => screens['home']!;
  final _cartChanged = ValueNotifier(0);
  final _bridge = GlobalKey<ZidScriptsBridgeState>();
  KitTheme? _theme;

  @override
  void initState() {
    super.initState();
    client
        .getStorefrontApi()
        .templateSettings(template: TemplatePage.home)
        .then(
          (r) => setState(() {
            screens['home'] = homeScreen(r.data?.value);
            _theme = readTheme(r.data?.value);
          }),
          onError: (_) {},
        );
  }

  // The current screen's product, so See all can open its reviews or questions.
  Future<void> _onAction(ZidAction action, {String? product}) async {
    final messenger = ScaffoldMessenger.of(context);
    switch (action.type) {
      case 'add_to_cart':
        await cart.add(action.product!, quantity: action.quantity);
        _bridge.currentState?.send(ScriptsEvent.addToCart, {
          'id': action.product,
        }, action.quantity);
        _cartChanged.value++;
        messenger.showSnackBar(const SnackBar(content: Text('Added to cart')));
      case 'open_product':
        _bridge.currentState?.send(ScriptsEvent.productView, {
          'id': action.product,
        });
        await _open('product', product: action.product);
      case 'open_category':
        await _open('category', category: action.category);
      case 'open_brand':
        await _open('brand', brand: action.brand);
      case 'open_screen':
        await _open(
          screens.containsKey(action.url) ? action.url! : 'not_found',
          product: product,
        );
      case 'search':
        await _open('products', query: action.query);
      case 'open_cart':
        await _open('cart');
        _cartChanged.value++;
      case 'open_blog':
        await _open('blog', post: action.post);
      case 'open_page':
        await _open('page', page: action.page);
      case 'open_checkout':
        final orderId = await Navigator.of(context).push<String>(
          MaterialPageRoute(
            builder: (_) =>
                ZidCheckoutView(session: session, storeHost: storeHost),
          ),
        );
        _cartChanged.value++;
        if (orderId != null) {
          messenger.showSnackBar(
            SnackBar(content: Text('Order $orderId placed')),
          );
        }
      default:
        messenger.showSnackBar(
          SnackBar(content: Text('Action: ${action.type}')),
        );
    }
  }

  Future<void> _open(
    String name, {
    String? product,
    String? category,
    String? brand,
    String? query,
    String? post,
    String? page,
  }) => Navigator.of(context).push(
    MaterialPageRoute(
      builder: (_) => Scaffold(
        appBar: AppBar(),
        body: ZidScreenView(
          screen: screens[name]!,
          client: client,
          product: product,
          category: category,
          brand: brand,
          query: query,
          post: post,
          page: page,
          theme: _theme,
          onAction: (a) => _onAction(a, product: product),
          onCartChange: (event, item, quantity) => _bridge.currentState?.send(
            event,
            {'id': item.productId},
            quantity,
          ),
        ),
      ),
    ),
  );

  // GET /blogs lists the store's pages; the example opens the first one.
  Future<void> _openFirstPage() async {
    final data = (await client.dio.get<Object>('/blogs')).data;
    final pages = data is List ? data.whereType<Map>() : const <Map>[];
    final slug = pages.isEmpty ? null : pages.first['slug'] as String?;
    if (slug != null) await _open('page', page: slug);
  }

  Future<void> _signIn() async {
    await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        builder: (_) => ZidLoginView(session: session, storeHost: storeHost),
      ),
    );
    setState(() {});
  }

  @override
  Widget build(BuildContext context) => Stack(
    children: [
      Scaffold(
        appBar: AppBar(
          title: Text(ZidScreen.text(screen.title) ?? storeHost),
          actions: [
            IconButton(
              icon: const Icon(Icons.category_outlined),
              tooltip: 'Categories',
              onPressed: () => _open('categories'),
            ),
            IconButton(
              icon: const Icon(Icons.storefront_outlined),
              tooltip: 'Brands',
              onPressed: () => _open('brands'),
            ),
            IconButton(
              icon: const Icon(Icons.help_outline),
              tooltip: 'Page not found',
              onPressed: () => _open('not_found'),
            ),
            IconButton(
              icon: const Icon(Icons.shopping_cart_outlined),
              tooltip: 'Cart',
              onPressed: () async {
                await _open('cart');
                _cartChanged.value++;
              },
            ),
            IconButton(
              icon: Icon(session.isSignedIn ? Icons.person : Icons.login),
              onPressed: _signIn,
            ),
          ],
        ),
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
              child: TextField(
                decoration: const InputDecoration(
                  hintText: 'Search products',
                  prefixIcon: Icon(Icons.search),
                ),
                textInputAction: TextInputAction.search,
                onSubmitted: (text) => _open('products', query: text),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                TextButton(
                  onPressed: () => _open('blogs'),
                  child: const Text('Blog'),
                ),
                TextButton(
                  onPressed: () => _open('faqs'),
                  child: const Text('FAQs'),
                ),
                TextButton(
                  onPressed: () => _open('shipping_payment'),
                  child: const Text('Shipping'),
                ),
                TextButton(
                  onPressed: _openFirstPage,
                  child: const Text('Page'),
                ),
              ],
            ),
            Expanded(
              child: ZidScreenView(
                screen: screen,
                cartChanged: _cartChanged,
                client: client,
                theme: _theme,
                onAction: _onAction,
              ),
            ),
          ],
        ),
      ),
      ZidScriptsBridge(key: _bridge, storeHost: storeHost, scripts: scripts),
    ],
  );
}
