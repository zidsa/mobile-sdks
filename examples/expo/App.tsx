import { useEffect, useRef, useState } from 'react';
import { Button, Linking, SafeAreaView, StatusBar as NativeStatusBar, Text, TextInput, View } from 'react-native';
import { StatusBar } from 'expo-status-bar';
import {
  CheckoutApi,
  StorefrontApi,
  homeScreen,
  kitPage,
  parseScreen,
  readTheme,
  storefrontConfig,
  ZidCheckoutWebView,
  ZidLoginWebView,
  ZidScreen,
  ZidScriptsBridge,
  type Action,
  type KitTheme,
  type ScriptsBridgeHandle,
  type Screen,
  type ScreenContext,
} from '@zidsa/mobile-sdks/react-native';

const STORE = process.env.EXPO_PUBLIC_ZID_STORE ?? 'demo.zid.store';
const SCRIPTS = process.env.EXPO_PUBLIC_ZID_SCRIPTS !== 'off';
console.log(`ZidExample: scripts=${SCRIPTS ? 'on' : 'off'}`);

const SCREENS: Record<string, Screen> = {
  home: homeScreen(null),
  'home.json': parseScreen(require('../../spec/screens/examples/home.json')),
  'new-arrivals.json': parseScreen(require('../../spec/screens/examples/new-arrivals.json')),
  products: kitPage('products'),
  product: kitPage('product'),
  categories: kitPage('categories'),
  category: kitPage('category'),
  brands: kitPage('brands'),
  brand: kitPage('brand'),
  not_found: kitPage('not_found'),
  cart: kitPage('cart'),
  reviews: kitPage('reviews'),
  questions: kitPage('questions'),
  blogs: kitPage('blogs'),
  blog: kitPage('blog'),
  page: kitPage('page'),
  faqs: kitPage('faqs'),
  shipping_payment: kitPage('shipping_payment'),
};

const cart = new CheckoutApi(storefrontConfig(STORE));

type Route = { name: 'screen'; file: string; context?: ScreenContext } | { name: 'login' } | { name: 'checkout' };
const HOME: Route = { name: 'screen', file: 'home' };

export default function App() {
  const [route, setRoute] = useState<Route>(HOME);
  const [message, setMessage] = useState('');
  const [query, setQuery] = useState('');
  const [theme, setTheme] = useState<KitTheme>();
  useEffect(() => {
    new StorefrontApi(storefrontConfig(STORE)).templateSettings({ template: 'home' }).then((s) => { SCREENS.home = homeScreen(s); setTheme(readTheme(s)); }, () => {});
  }, []);
  const scripts = useRef<ScriptsBridgeHandle>(null);

  async function onAction(action: Action) {
    switch (action.type) {
      case 'open_product':
        scripts.current?.send('product_view', { id: action.product });
        return setRoute({ name: 'screen', file: 'product', context: { product: action.product } });
      case 'open_category': return setRoute({ name: 'screen', file: 'category', context: { category: action.category } });
      case 'open_brand': return setRoute({ name: 'screen', file: 'brand', context: { brand: action.brand } });
      // Context carries over, so the product page's See all opens that product's reviews or questions.
      case 'open_screen': return setRoute({ name: 'screen', file: SCREENS[action.url] ? action.url : 'not_found', context: route.name === 'screen' ? route.context : undefined });
      case 'open_blog': return setRoute({ name: 'screen', file: 'blog', context: { post: action.post } });
      case 'open_page': return setRoute({ name: 'screen', file: 'page', context: { page: action.page } });
      case 'open_url': return Linking.openURL(action.url);
      case 'open_cart': return setRoute({ name: 'screen', file: 'cart' });
      case 'open_checkout': return setRoute({ name: 'checkout' });
      case 'add_to_cart': {
        await cart.addCartItem({ bodyAddCartItemCartItemsPost: { product_id: action.product, quantity: action.quantity ?? 1 } });
        scripts.current?.send('add_to_cart', { id: action.product }, action.quantity ?? 1);
        const current = await cart.getCart();
        return setMessage(`Added to cart (${current.products_count ?? '?'} items)`);
      }
      case 'search': return setRoute({ name: 'screen', file: 'products', context: { query: action.query } });
    }
  }

  return (
    // SafeAreaView pads only on iOS; Android draws edge-to-edge, so the top row would sit under the status bar.
    <SafeAreaView style={{ flex: 1, paddingTop: NativeStatusBar.currentHeight }}>
      <StatusBar style="auto" />
      <ZidScriptsBridge ref={scripts} storeHost={STORE} scripts={SCRIPTS} />
      <View style={{ flexDirection: 'row', justifyContent: 'space-around' }}>
        <Button title="Home" onPress={() => setRoute(HOME)} />
        <Button title="Categories" onPress={() => setRoute({ name: 'screen', file: 'categories' })} />
        <Button title="Brands" onPress={() => setRoute({ name: 'screen', file: 'brands' })} />
        <Button title="404" onPress={() => setRoute({ name: 'screen', file: 'not_found' })} />
        <Button title="Log in" onPress={() => setRoute({ name: 'login' })} />
        <Button title="Cart" onPress={() => setRoute({ name: 'screen', file: 'cart' })} />
      </View>
      <View style={{ flexDirection: 'row', justifyContent: 'space-around' }}>
        <Button title="Blog" onPress={() => setRoute({ name: 'screen', file: 'blogs' })} />
        <Button title="FAQs" onPress={() => setRoute({ name: 'screen', file: 'faqs' })} />
        <Button title="Shipping" onPress={() => setRoute({ name: 'screen', file: 'shipping_payment' })} />
        {/* GET /blogs lists the store's pages; the example opens the first one. */}
        <Button title="Page" onPress={() => new StorefrontApi(storefrontConfig(STORE)).listBlogs().then((pages) => { if (pages[0]?.slug) onAction({ type: 'open_page', page: pages[0].slug }); }, (e) => setMessage(String(e)))} />
      </View>
      <TextInput
        placeholder="Search products"
        value={query}
        onChangeText={setQuery}
        onSubmitEditing={() => onAction({ type: 'search', query })}
        returnKeyType="search"
        style={{ margin: 8, padding: 8, borderWidth: 1, borderRadius: 4 }}
      />
      {message ? <Text style={{ padding: 8 }}>{message}</Text> : null}
      {route.name === 'screen' && (
        <ZidScreen
          screen={SCREENS[route.file]}
          key={`${route.file}:${JSON.stringify(route.context ?? {})}`}
          context={route.context}
          theme={theme}
          storeHost={STORE}
          onAction={(a) => onAction(a).catch((e) => setMessage(String(e)))}
          onCartChange={(event, item, quantity) => scripts.current?.send(event, { id: item.product_id }, quantity)}
        />
      )}
      {route.name === 'login' && <ZidLoginWebView storeHost={STORE} onLogin={() => { setMessage('Logged in'); setRoute(HOME); }} />}
      {route.name === 'checkout' && <ZidCheckoutWebView storeHost={STORE} onOrder={(code) => { setMessage(`Order ${code} placed`); setRoute(HOME); }} />}
    </SafeAreaView>
  );
}
