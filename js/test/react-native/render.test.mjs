import { mock, test } from 'node:test';
import assert from 'node:assert/strict';
import { createElement, act } from 'react';

globalThis.IS_REACT_ACT_ENVIRONMENT = true;

mock.module('react-native', {
  namedExports: {
    View: 'View', Text: 'Text', Image: 'Image', ScrollView: 'ScrollView', Pressable: 'Pressable',
    useWindowDimensions: () => ({ width: 390, height: 844 }),
  },
});
const webviews = [];
mock.module('react-native-webview', {
  namedExports: { WebView: (props) => { webviews.push(props); return createElement('WebView', props); } },
});

const TestRenderer = (await import('react-test-renderer')).default;
const { ZidScreen } = await import('../../dist/react-native/ZidScreen.js');
const { ZidCheckoutWebView, ZidLoginWebView } = await import('../../dist/react-native/webviews.js');

const host = 'demo.zid.store';
async function render(element) {
  let tree;
  await act(async () => { tree = TestRenderer.create(element); });
  return tree;
}
const texts = (tree) => tree.root.findAllByType('Text').map((n) => [].concat(n.props.children).join(''));

test('ZidScreen renders valid blocks and skips invalid ones', async (t) => {
  const warn = t.mock.method(console, 'warn', () => {});
  const tree = await render(createElement(ZidScreen, {
    screen: { version: 1, blocks: [{ type: 'text', text: { en: 'Hi', ar: 'اهلا' } }, { type: 'future_block' }, { type: 'text', text: null }] },
    storeHost: host, onAction: () => {}, language: 'ar',
  }));
  assert.deepEqual(texts(tree), ['اهلا']);
  assert.equal(warn.mock.callCount(), 2);
});

test('an invalid screen shows an error view instead of throwing', async () => {
  const shapes = [null, { version: 2, blocks: [] }, { version: 1 }, { version: 1, blocks: [], extra: 1 }, { version: 1, blocks: [], title: 5 }];
  for (const screen of shapes) {
    const tree = await render(createElement(ZidScreen, { screen, storeHost: host, onAction: () => {} }));
    assert.match(texts(tree)[0], /^This screen cannot be shown: screen: /, JSON.stringify(screen));
  }
});

test('a banner slide is as wide as the screen and a tap sends its action', async () => {
  const actions = [];
  const action = { type: 'open_category', category: 'winter' };
  const tree = await render(createElement(ZidScreen, {
    screen: { version: 1, blocks: [{ type: 'banner', slides: [{ image: 'https://x/y.png', action }] }] },
    storeHost: host, onAction: (a) => actions.push(a),
  }));
  assert.equal(tree.root.findByType('ScrollView').findAllByType('View')[0].props.style.width, 390);
  tree.root.findByType('Pressable').props.onPress();
  assert.deepEqual(actions, [action]);
});

function stubStore(t) {
  const urls = [];
  t.mock.method(globalThis, 'fetch', async (url) => {
    urls.push(String(url));
    const body = String(url).includes('/categories') ? [{ id: 30807, slug: 'winter', sub_categories: [] }] : { results: [{ id: 1, slug: 'coat', name: 'Coat' }] };
    return new Response(JSON.stringify(body), { headers: { 'content-type': 'application/json' } });
  });
  return urls;
}
const gridScreen = (source) => ({ version: 1, blocks: [{ type: 'product_grid', source }] });
const productCalls = (urls) => urls.filter((u) => u.includes('/products'));

test('a product grid sends the contract category ids as they are', async (t) => {
  const urls = stubStore(t);
  const tree = await render(createElement(ZidScreen, { screen: gridScreen({ categories: '30807,12' }), storeHost: host, onAction: () => {} }));
  assert.deepEqual(texts(tree), ['Coat']);
  assert.match(productCalls(urls)[0], /categories=30807%2C12|categories=30807,12/);
  assert.equal(urls.some((u) => u.includes('/categories')), false);
});

test('a template grid resolves the context category slug to its id, and an unknown slug shows nothing', async (t) => {
  const urls = stubStore(t);
  const grid = async (category) => texts(await render(createElement(ZidScreen, {
    screen: gridScreen(undefined), storeHost: host, onAction: () => {}, context: { category },
  })));
  assert.deepEqual(await grid('winter'), ['Coat']);
  assert.match(productCalls(urls)[0], /categories=30807(&|$)/);
  urls.length = 0;
  assert.deepEqual(await grid('nope'), []);
  assert.deepEqual(productCalls(urls), []);
});

test('a new screen refetches its grid', async (t) => {
  const urls = stubStore(t);
  const props = { storeHost: host, onAction: () => {} };
  const tree = await render(createElement(ZidScreen, { ...props, screen: gridScreen({ categories: '1' }) }));
  await act(async () => tree.update(createElement(ZidScreen, { ...props, screen: gridScreen({ categories: '2' }) })));
  assert.deepEqual(productCalls(urls).map((u) => new URL(u).searchParams.get('categories')), ['1', '2']);
});

test('a block whose action URL is not https is skipped, so it never reaches onAction', async (t) => {
  t.mock.method(console, 'warn', () => {});
  const actions = [];
  const tree = await render(createElement(ZidScreen, {
    screen: { version: 1, blocks: [
      { type: 'text', text: 'bad', action: { type: 'open_url', url: 'javascript:alert(1)' } },
      { type: 'text', text: 'ok', action: { type: 'open_url', url: 'https://zid.sa' } },
    ] },
    storeHost: host, onAction: (a) => actions.push(a),
  }));
  assert.deepEqual(texts(tree), ['ok']);
  for (const p of tree.root.findAllByType('Pressable')) p.props.onPress();
  assert.deepEqual(actions, [{ type: 'open_url', url: 'https://zid.sa' }]);
});

const { kitPage, readTheme } = await import('../../dist/index.js');
const brandId = '01a0c8da-3c7d-7a40-83dd-22dd7a3f372d';
function stubCatalog(t) {
  const urls = [];
  t.mock.method(globalThis, 'fetch', async (url) => {
    const u = String(url);
    urls.push(u);
    const body = u.includes('/brands/addidas') ? { id: brandId, slug: 'addidas', name: 'addidas' }
      : u.includes('/brands') ? { results: [{ id: brandId, slug: 'addidas', name: 'addidas', logo: 'https://x/l.png' }] }
      : u.includes('/products/coat') ? { id: 7, slug: 'coat', name: 'Coat', description: '<p>Warm<br>wool &amp; silk</p>',
        related_products: [{ id: 8, slug: 'hat', name: 'Hat', formatted_price: '10 SAR', images: [] }] }
      : { results: [{ id: 1, slug: 'coat', name: 'Coat' }] };
    return new Response(JSON.stringify(body), { headers: { 'content-type': 'application/json' } });
  });
  return urls;
}

test('the brands page lists brands and a tap opens the brand by slug', async (t) => {
  stubCatalog(t);
  const actions = [];
  const tree = await render(createElement(ZidScreen, { screen: kitPage('brands'), storeHost: host, onAction: (a) => actions.push(a) }));
  assert.deepEqual(texts(tree), ['addidas']);
  tree.root.findAllByType('Pressable')[0].props.onPress();
  assert.deepEqual(actions, [{ type: 'open_brand', brand: 'addidas' }]);
});

test('the brand page resolves a brand slug to its id, the products page searches context.query', async (t) => {
  const urls = stubCatalog(t);
  await render(createElement(ZidScreen, { screen: kitPage('brand'), storeHost: host, onAction: () => {}, context: { brand: 'addidas' } }));
  assert.equal(new URL(productCalls(urls).at(-1)).searchParams.get('brand'), brandId);
  urls.length = 0;
  await render(createElement(ZidScreen, { screen: kitPage('brand'), storeHost: host, onAction: () => {}, context: { brand: brandId } }));
  assert.equal(urls.some((u) => u.includes('/brands')), false);
  await render(createElement(ZidScreen, { screen: kitPage('products'), storeHost: host, onAction: () => {}, context: { query: 'mug' } }));
  assert.equal(new URL(productCalls(urls).at(-1)).searchParams.get('q'), 'mug');
});

test('the product page shows the description as text, its related products, and the theme colours', async (t) => {
  stubCatalog(t);
  const actions = [];
  const theme = readTheme({ settings: { theme_primary: '#9c7b63', theme_primary_foreground: '#ffffff' } });
  const tree = await render(createElement(ZidScreen, { screen: kitPage('product'), storeHost: host, theme, onAction: (a) => actions.push(a), context: { product: 'coat' } }));
  assert.ok(texts(tree).includes('Warm\nwool & silk'));
  assert.ok(texts(tree).includes('Hat'));
  const button = tree.root.findAll((n) => n.type === 'Pressable' && n.props.style?.backgroundColor === '#9c7b63');
  assert.equal(button.length > 0, true);
  tree.root.findByProps({ accessibilityLabel: 'Hat' }).props.onPress();
  assert.deepEqual(actions.at(-1), { type: 'open_product', product: 'hat' });
});

function stubCart(t, quantity = 2) {
  const calls = [];
  t.mock.method(globalThis, 'fetch', async (url, init = {}) => {
    const method = init.method ?? 'GET';
    calls.push(`${method} ${new URL(String(url)).pathname}${method === 'PATCH' ? ` ${new URLSearchParams(init.body).get('quantity')}` : ''}`);
    const body = method !== 'GET' ? {} : {
      products_count: 1,
      products: quantity ? [{ id: 11, product_id: 'p1', name: 'Coat', quantity, price: 50, total_string: `${50 * quantity} SAR`, images: [] }] : [],
      totals: [{ code: 'total', title: 'Total', value_string: `${50 * quantity} SAR` }],
    };
    return new Response(JSON.stringify(body), { headers: { 'content-type': 'application/json' } });
  });
  return calls;
}
const press = async (tree, label) => act(async () => tree.root.findByProps({ accessibilityLabel: label }).props.onPress());

test('the cart page lists items and totals, writes each quantity change, then tells the scripts bridge', async (t) => {
  const calls = stubCart(t);
  const changes = [];
  const actions = [];
  const tree = await render(createElement(ZidScreen, {
    screen: kitPage('cart'), storeHost: host, onAction: (a) => actions.push(a),
    onCartChange: (event, item, quantity) => changes.push([event, item.product_id, quantity]),
  }));
  assert.deepEqual(texts(tree), ['Coat', '100 SAR', '-', '2', '+', 'Remove', 'Total', '100 SAR', 'Checkout']);
  await press(tree, 'Increase quantity');
  await press(tree, 'Decrease quantity');
  await press(tree, 'Remove');
  assert.deepEqual(calls.filter((c) => !c.startsWith('GET')), ['PATCH /api/v1/cart/items/11 3', 'PATCH /api/v1/cart/items/11 1', 'DELETE /api/v1/cart/items/11']);
  assert.deepEqual(changes, [['add_to_cart', 'p1', 1], ['remove_from_cart', 'p1', 1], ['remove_from_cart', 'p1', 2]]);
  assert.equal(calls.filter((c) => c === 'GET /api/v1/cart').length, 4);
  tree.root.findAll((n) => n.type === 'Pressable').at(-1).props.onPress();
  assert.deepEqual(actions, [{ type: 'open_checkout' }]);
});

test('a refused cart write shows the error and tells the scripts bridge nothing', async (t) => {
  t.mock.method(globalThis, 'fetch', async (url, init = {}) => init.method === 'PATCH'
    ? new Response('{"message":"no stock"}', { status: 400, headers: { 'content-type': 'application/json' } })
    : new Response(JSON.stringify({ products: [{ id: 11, name: 'Coat', quantity: 1 }], totals: [] }), { headers: { 'content-type': 'application/json' } }));
  const changes = [];
  const tree = await render(createElement(ZidScreen, { screen: kitPage('cart'), storeHost: host, onAction: () => {}, onCartChange: (...a) => changes.push(a) }));
  await press(tree, 'Increase quantity');
  assert.deepEqual(changes, []);
  assert.equal(texts(tree).some((x) => /Response returned an error code/.test(x)), true);
});

test('an empty cart says so', async (t) => {
  stubCart(t, 0);
  const tree = await render(createElement(ZidScreen, { screen: kitPage('cart'), storeHost: host, onAction: () => {} }));
  assert.deepEqual(texts(tree), ['Your cart is empty']);
});

const productId = '9890636a-01fb-4287-a613-e07e896c6a1c';
function stubFeedback(t) {
  const urls = [];
  t.mock.method(globalThis, 'fetch', async (url) => {
    const u = new URL(String(url));
    urls.push(`${u.pathname}${u.search}`);
    const body = u.pathname.endsWith('/reviews')
      ? { count: 5, results: [{ id: 'r1', rating: 4, comment: 'Great', is_anonymous: false, customer: { name: 'Sara' }, reply: { text: 'Thanks' } }, { id: 'r2', rating: 5, is_anonymous: true, customer: { name: 'Hidden' } }] }
      : u.pathname.endsWith('/questions')
        ? { count: 1, results: [{ id: 'q1', question: 'Size?', answers: [{ id: 'a1', answer: 'M' }] }] }
        : { id: productId, slug: 'new', name: 'New' };
    return new Response(JSON.stringify(body), { headers: { 'content-type': 'application/json' } });
  });
  return urls;
}

test('the reviews and questions pages resolve a product slug to its id and list everything', async (t) => {
  const urls = stubFeedback(t);
  const reviews = await render(createElement(ZidScreen, { screen: kitPage('reviews'), storeHost: host, onAction: () => {}, context: { product: 'new' } }));
  assert.deepEqual(texts(reviews), ['Reviews (5)', '★★★★ Sara', 'Great', 'Thanks', '★★★★★']);
  const questions = await render(createElement(ZidScreen, { screen: kitPage('questions'), storeHost: host, onAction: () => {}, context: { product: productId } }));
  assert.deepEqual(texts(questions), ['Questions (1)', 'Size?', 'M']);
  assert.deepEqual(urls, ['/api/v1/products/new', `/api/v1/products/${productId}/reviews?page_size=48`, `/api/v1/products/${productId}/questions?page_size=48`]);
});

test('a reviews preview asks for its limit and its See all opens the reviews screen', async (t) => {
  const urls = stubFeedback(t);
  const actions = [];
  const tree = await render(createElement(ZidScreen, {
    screen: { version: 1, blocks: [{ type: 'reviews', limit: 3 }] }, storeHost: host, onAction: (a) => actions.push(a), context: { product: productId },
  }));
  assert.equal(texts(tree).at(-1), 'See all');
  assert.deepEqual(urls, [`/api/v1/products/${productId}/reviews?page_size=3`]);
  tree.root.findAll((n) => n.type === 'Pressable').at(-1).props.onPress();
  assert.deepEqual(actions, [{ type: 'open_screen', url: 'reviews' }]);
});

function stubContent(t) {
  const urls = [];
  const json = (body) => new Response(JSON.stringify(body), { headers: { 'content-type': 'application/json' } });
  const cover = { id: 'c1', post_id: 'p1', type: 'cover', kind: 'image', image: { full_size: 'https://media.zid.store/blogs/c1', large: 'https://img.zid.store/large/c1' } };
  t.mock.method(globalThis, 'fetch', async (url) => {
    const u = new URL(String(url));
    urls.push(`${u.pathname}${u.search}`);
    switch (u.pathname) {
      case '/api/v1/blogs-categories':
        return json({ count: 2, results: [{ id: 'k1', name: 'All Posts', slug: 'posts', is_default: true }, { id: 'k2', name: 'News', slug: 'news', is_default: false }] });
      case '/api/v1/blogs-posts':
        return json({ count: 1, page: 1, page_size: 48, results: [{ id: 'p1', title: 'Zid in Saudi', slug: 'zid-in-saudi', snippet: 'A short look.', content: null, cover }] });
      case '/api/v1/blogs/zid-in-saudi':
        return json({ id: 'p1', title: 'Zid in Saudi', slug: 'zid-in-saudi', content: '<p>First &amp; best</p><p>Second</p>', cover });
      case '/api/v1/pages/faqs':
        return json({ id: null, title: '', slug: null, content: [{ id: 1, question: 'Refunds?', answer: '<div>Within 14 days</div><div>.&nbsp;<strong>5 work days</strong></div>' }, { id: 2, question: 'Shipping?', answer: '<p>3 days</p>' }] });
      case '/api/v1/pages/about-us':
        return json({ id: 7, title: 'About us', slug: 'about-us', content: '<h2>Who</h2><p>We sell coffee.</p>' });
      case '/api/v1/shipping-and-payment':
        return json({
          shipping_methods: [
            { id: 1, name: 'SMSA', cost: [{ title: 'Starting from', cost_string: '21 SAR' }, { title: 'To', cost_string: '105 SAR' }], cod_fee: [{ title: '', cod_fee_string: '0 SAR', is_cod_enabled: true }] },
            { id: 2, name: 'Store Courier', cost: [{ title: '', cost_string: '10 SAR' }], cod_fee: [{ title: '', cod_fee_string: '0 SAR', is_cod_enabled: false }] },
          ],
          payment_methods: [
            { id: 1, enabled: true, code: 'zid_cod', name: 'Cash on Delivery', fees: 0, fees_string: '0.00 SAR' },
            { id: 2, enabled: true, code: 'prepaid_stcpay', name: { ar: 'اس تي سي باي', en: 'StcPay' }, fees: 5, fees_string: '5.00 SAR' },
            { id: 3, enabled: false, code: 'tabby', name: 'Tabby' },
          ],
          banks: [
            { id: 1, account_number: '111', iban: 'SA00 0000', beneficiary_name: 'Coffee Co', is_visible: 1, bank: { id: 9, name: 'Test Bank' } },
            { id: 2, account_number: '222', iban: 'SA00 1111', beneficiary_name: 'Hidden', is_visible: 0, bank: { id: 9, name: 'Hidden Bank' } },
          ],
        });
    }
    return new Response('{}', { status: 404, headers: { 'content-type': 'application/json' } });
  });
  return urls;
}

test('the blogs page lists the posts with their category filters, and a tap opens the post', async (t) => {
  const urls = stubContent(t);
  const actions = [];
  const tree = await render(createElement(ZidScreen, { screen: kitPage('blogs'), storeHost: host, onAction: (a) => actions.push(a) }));
  assert.deepEqual(texts(tree), ['All Posts', 'News', 'Zid in Saudi', 'A short look.']);
  assert.equal(tree.root.findAllByType('Image')[0].props.source.uri, 'https://img.zid.store/large/c1');
  await act(async () => tree.root.findByProps({ accessibilityLabel: 'News' }).props.onPress());
  await act(async () => tree.root.findByProps({ accessibilityLabel: 'Zid in Saudi' }).props.onPress());
  assert.deepEqual(actions, [{ type: 'open_blog', post: 'zid-in-saudi' }]);
  assert.deepEqual(urls, ['/api/v1/blogs-categories', '/api/v1/blogs-posts?page_size=48', '/api/v1/blogs-posts?page_size=48&category=news']);
});

test('the blog page shows the post the app opened, its content as text', async (t) => {
  const urls = stubContent(t);
  const tree = await render(createElement(ZidScreen, { screen: kitPage('blog'), storeHost: host, onAction: () => {}, context: { post: 'zid-in-saudi' } }));
  assert.deepEqual(texts(tree), ['Zid in Saudi', 'First & best\nSecond']);
  assert.equal(tree.root.findByType('Image').props.source.uri, 'https://img.zid.store/large/c1');
  assert.deepEqual(urls, ['/api/v1/blogs/zid-in-saudi']);
});

test('the page page shows the page the app opened, and the faqs page every question with its answer as text', async (t) => {
  const urls = stubContent(t);
  const page = await render(createElement(ZidScreen, { screen: kitPage('page'), storeHost: host, onAction: () => {}, context: { page: 'about-us' } }));
  assert.deepEqual(texts(page), ['About us', 'Who\nWe sell coffee.']);
  const faqs = await render(createElement(ZidScreen, { screen: kitPage('faqs'), storeHost: host, onAction: () => {} }));
  assert.deepEqual(texts(faqs), ['Refunds?', 'Within 14 days\n. 5 work days', 'Shipping?', '3 days']);
  assert.deepEqual(urls, ['/api/v1/pages/about-us', '/api/v1/pages/faqs']);
});

test('the shipping and payment page lists shipping costs, enabled payment methods and visible banks', async (t) => {
  stubContent(t);
  const tree = await render(createElement(ZidScreen, { screen: kitPage('shipping_payment'), storeHost: host, onAction: () => {}, language: 'ar' }));
  assert.deepEqual(texts(tree), [
    'Shipping', 'SMSA', 'Starting from 21 SAR', 'To 105 SAR', 'Cash on delivery 0 SAR', 'Store Courier', '10 SAR',
    'Payment', 'Cash on Delivery', 'اس تي سي باي', '5.00 SAR',
    'Bank accounts', 'Test Bank', 'Coffee Co', '111', 'SA00 0000',
  ]);
});

test('the login WebView opens the store login with the shared cookie jar and reports login once', async () => {
  webviews.length = 0;
  let logins = 0;
  await render(createElement(ZidLoginWebView, { storeHost: host, onLogin: () => logins++ }));
  const props = webviews.at(-1);
  assert.equal(props.source.uri, 'https://demo.zid.store/auth/login?redirect_to=%2F');
  assert.equal(props.sharedCookiesEnabled, true);
  assert.equal(props.thirdPartyCookiesEnabled, true);
  props.onNavigationStateChange({ url: 'https://demo.zid.store/auth/login', loading: false });
  props.onNavigationStateChange({ url: 'https://demo.zid.store/', loading: true });
  assert.equal(logins, 0);
  props.onNavigationStateChange({ url: 'https://demo.zid.store/', loading: false });
  props.onNavigationStateChange({ url: 'https://demo.zid.store/account', loading: false });
  assert.equal(logins, 1);
});

test('the checkout WebView returns the order code once, from the thank-you page', async () => {
  webviews.length = 0;
  const orders = [];
  await render(createElement(ZidCheckoutWebView, { storeHost: host, onOrder: (code) => orders.push(code) }));
  const props = webviews.at(-1);
  assert.equal(props.source.uri, 'https://demo.zid.store/checkout');
  assert.equal(props.sharedCookiesEnabled, true);
  props.onNavigationStateChange({ url: 'https://demo.zid.store/checkout', loading: false });
  props.onNavigationStateChange({ url: 'https://demo.zid.store/order-completed/A1/invoice', loading: true });
  props.onNavigationStateChange({ url: 'https://demo.zid.store/order-completed/A1/invoice', loading: false });
  assert.deepEqual(orders, ['A1']);
});

test('the home page renders a Growth store home: testimonials as quotes, a category list by ids in their order at any depth', async (t) => {
  const urls = [];
  const tree_ = [{ id: 1, name: 'Phones', sub_categories: [{ id: 11, name: 'Cases', sub_categories: [{ id: 111, name: 'Clear', sub_categories: [] }] }] }, { id: 2, name: 'Watches', sub_categories: [] }, { id: 3, name: 'Hidden', sub_categories: [] }];
  t.mock.method(globalThis, 'fetch', async (url) => {
    urls.push(String(url));
    const body = String(url).includes('/categories') ? tree_ : { results: [] };
    return new Response(JSON.stringify(body), { headers: { 'content-type': 'application/json' } });
  });
  const screen = { version: 1, blocks: [
    { type: 'category_list', title: 'Shop', ids: '2,111,11' },
    { type: 'testimonials', title: 'Reviews', items: [{ text: 'Great', name: 'Raghad', rating: 5 }, { text: 'Fast' }] },
  ] };
  const actions = [];
  const tree = await render(createElement(ZidScreen, { screen, storeHost: 'other.zid.store', onAction: (a) => actions.push(a) }));
  assert.deepEqual(texts(tree), ['Shop', 'Watches', 'Clear', 'Cases', 'Reviews', 'Great', 'Raghad', '★★★★★', 'Fast']);
  tree.root.findAllByType('Pressable')[1].props.onPress();
  assert.deepEqual(actions, [{ type: 'open_category', category: '111' }]);
});

test('every shared home fixture renders without throwing', async (t) => {
  stubStore(t);
  const { homeScreen } = await import('../../dist/index.js');
  const kit = JSON.parse(await (await import('node:fs/promises')).readFile(new URL('../../../spec/kit/fixtures.json', import.meta.url), 'utf8'));
  for (const { name, template_settings } of kit.home) {
    const tree = await render(createElement(ZidScreen, { screen: homeScreen(template_settings), storeHost: host, onAction: () => {} }));
    assert.ok(tree.toJSON() !== undefined, name);
  }
});
