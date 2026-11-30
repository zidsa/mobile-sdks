import test from 'node:test';
import assert from 'node:assert/strict';
import {
  storeApiBase, storeOrigin, loginUrl, checkoutUrl, isLoginDone, orderCodeFromUrl,
  parseScreen, localize, loadScreen,
  memorySession, sessionFromCookie, sessionMiddleware,
  createStorefront,
} from '../dist/index.js';

test('storeApiBase accepts host or URL', () => {
  assert.equal(storeApiBase('demo.zid.store'), 'https://demo.zid.store/api/v1');
  assert.equal(storeApiBase('https://demo.zid.store/foo'), 'https://demo.zid.store/api/v1');
  assert.throws(() => storeApiBase('https://'), /storeHost is empty/);
});

test('urls: login/checkout and thank-you detection', () => {
  const host = 'demo.zid.store';
  assert.equal(storeOrigin(host), 'https://demo.zid.store');
  assert.equal(loginUrl(host), 'https://demo.zid.store/auth/login?redirect_to=%2F');
  assert.equal(checkoutUrl(host), 'https://demo.zid.store/checkout');
  assert.equal(orderCodeFromUrl('https://demo.zid.store/order-completed/ABC123/invoice', host), 'ABC123');
  assert.equal(orderCodeFromUrl('https://demo.zid.store/orders/XYZ/completed', host), 'XYZ');
  assert.equal(orderCodeFromUrl('https://demo.zid.store/ar/order-completed/ABC/invoice', host), 'ABC');
  assert.equal(orderCodeFromUrl('https://demo.zid.store/products/1', host), null);
  assert.equal(orderCodeFromUrl('https://demo.zid.store/order-completed/AB%ZZ/invoice', host), null);
  assert.equal(isLoginDone('https://demo.zid.store/', host), true);
  assert.equal(isLoginDone('https://demo.zid.store/auth/login', host), false);
  assert.equal(isLoginDone('https://other.example/', host), false);
});

test('parseScreen validates top level and skips bad blocks', () => {
  const screen = parseScreen({ version: 1, title: { en: 'Home', ar: 'الرئيسية' }, blocks: [
    { type: 'text', text: 'hi' },
    { type: 'unknown_block' },
    { type: 'image', src: 'https://x/y.png' },
    { type: 'text' },
  ] }, () => {});
  assert.equal(screen.blocks.length, 2);
  assert.equal(screen.blocks[0].type, 'text');
  assert.equal(screen.blocks[1].type, 'image');
  assert.throws(() => parseScreen({ version: 2, blocks: [] }), /version must be 1/);
  assert.throws(() => parseScreen({ version: 1 }), /blocks must be an array/);
  assert.throws(() => parseScreen({ version: 1, blocks: [], store_id: 1 }), /unknown top-level field store_id/);
  assert.throws(() => parseScreen({ version: 1, blocks: [], $schema: 5 }), /\$schema must be a string/);
  assert.equal(parseScreen({ $schema: 'https://x/screen.v1.json', version: 1, blocks: [] }).version, 1);
});

test('parseScreen skips blocks that break the contract and reports each', () => {
  const bad = [
    { type: 'text', text: null },
    { type: 'text', text: { en: null } },
    { type: 'text', text: '' },
    { type: 'image', src: 'javascript:alert(1)' },
    { type: 'image', src: 'http://insecure.example/a.png' },
    { type: 'image', src: 'https://x/y.png', action: { type: 'open_url', url: 'http://x' } },
    { type: 'image', src: 'https://x/y.png', action: { type: 'open_screen', url: 'javascript:alert(1)' } },
    { type: 'links', items: [{ label: 'a', icon: 'file:///x', action: { type: 'open_cart' } }] },
    { type: 'product_grid', source: { sort_by: 'pricee' } },
    { type: 'product_grid', limit: 49 },
    { type: 'category_list', columns: 5 },
    { type: 'cart_button', placement: 'top' },
    { type: 'text', text: 'x', colour: 'red' },
    { type: 'banner', slides: [] },
    { type: 'brand_list', layout: 'table' },
    { type: 'text', text: 'x', action: { type: 'open_brand' } },
    { type: 'cart', limit: 3 },
    { type: 'reviews', limit: 49 },
    { type: 'questions', limit: 0 },
    { type: 'text', text: 'x', action: { type: 'open_checkout', url: 'https://x' } },
    { type: 'blog_list', limit: 49 },
    { type: 'blog_post', post: '' },
    { type: 'page', color: 'red' },
    { type: 'faqs', limit: 3 },
    { type: 'shipping_payment', title: 'x' },
    { type: 'text', text: 'x', action: { type: 'open_blog' } },
    { type: 'text', text: 'x', action: { type: 'open_page', page: 'a', url: 'https://x' } },
    { type: 'constructor' },
    { type: 'product_grid', source: { brand: 'nike' } },
    { type: 'product_grid', source: { categories: 'winter' } },
    { type: 'product_grid', source: { categories: '1,,2' } },
    { type: 'product_grid', source: { categories: 30807 } },
    { type: 'product_grid', source: { category: '30807' } },
    { type: 'text', text: 'hi', constructor: 'x' },
    JSON.parse('{"type":"text","text":"hi","__proto__":"x"}'),
  ];
  const good = [
    { type: 'text', text: { en: 'Hi', ar: 'أهلا' }, style: 'title', action: { type: 'open_screen', url: 'category.json' } },
    { type: 'product_grid', title: 'New', source: { sort_by: 'created_at', order: 'desc' }, limit: 8, action: { type: 'search' } },
    { type: 'links', items: [{ label: 'Cart', icon: 'https://x/i.png', action: { type: 'open_cart' } }] },
    { type: 'banner', slides: [{ image: 'https://x/s.jpg', action: { type: 'open_category', category: 'sale' } }] },
    { type: 'product_detail' },
    { type: 'product_grid', source: { brand: '6f1a2b3c-4d5e-6f70-8192-a3b4c5d6e7f8' } },
    { type: 'product_grid', source: { categories: '30807' } },
    { type: 'product_grid', source: { categories: '30807,12' } },
    { type: 'brand_list', title: 'Brands', layout: 'list', columns: 2 },
    { type: 'text', text: 'x', action: { type: 'open_brand', brand: 'addidas' } },
    { type: 'cart' },
    { type: 'reviews', limit: 3 },
    { type: 'questions' },
    { type: 'text', text: 'x', action: { type: 'open_checkout' } },
    { type: 'blog_list', limit: 12 },
    { type: 'blog_post', post: 'hello-world' },
    { type: 'page' },
    { type: 'faqs' },
    { type: 'shipping_payment' },
    { type: 'text', text: 'x', action: { type: 'open_blog', post: 'hello-world' } },
    { type: 'text', text: 'x', action: { type: 'open_page', page: 'about-us' } },
  ];
  const skipped = [];
  const screen = parseScreen({ version: 1, blocks: [...bad, ...good] }, (block, index) => skipped.push(index));
  assert.deepEqual(screen.blocks.map((b) => b.type), good.map((b) => b.type));
  assert.deepEqual(skipped, bad.map((_, i) => i));
  assert.throws(() => parseScreen({ version: 1, title: { en: null }, blocks: [] }), /title must be text/);
});

test('parseScreen ignores inherited properties', () => {
  const polluted = { text: 'polluted', version: 1, blocks: [], title: 'x' };
  Object.assign(Object.prototype, polluted);
  try {
    const skipped = [];
    const screen = parseScreen(JSON.parse('{"version":1,"blocks":[{"type":"text"}]}'), (_, index) => skipped.push(index));
    assert.deepEqual(skipped, [0]);
    assert.equal(Object.hasOwn(screen, 'title'), false);
    assert.throws(() => parseScreen({}), /version must be 1/);
    assert.throws(() => parseScreen({ version: 1 }), /blocks must be an array/);
  } finally {
    for (const k of Object.keys(polluted)) delete Object.prototype[k];
  }
});

test('localize picks lang then en then first', () => {
  assert.equal(localize({ en: 'Home', ar: 'الرئيسية' }, 'ar-SA'), 'الرئيسية');
  assert.equal(localize({ en: 'Home', ar: 'الرئيسية' }, 'AR'), 'الرئيسية');
  assert.equal(localize({ en: 'Hello', ar: 'مرحبا' }, 'ar'), 'مرحبا');
  assert.equal(localize({ en: 'Hello' }, 'fr'), 'Hello');
  assert.equal(localize({ fr: 'Bonjour' }, 'ar'), 'Bonjour');
  assert.equal(localize('plain', 'ar'), 'plain');
});

test('loadScreen fetches and parses', async () => {
  const fakeFetch = async () => ({ ok: true, status: 200, json: async () => ({ version: 1, blocks: [{ type: 'text', text: 'x' }] }) });
  const screen = await loadScreen('https://example.com/s.json', fakeFetch);
  assert.equal(screen.blocks.length, 1);
});

test('session store + cookie parsing', () => {
  const store = memorySession('abc');
  assert.equal(store.get(), 'abc');
  store.set('xyz'); assert.equal(store.get(), 'xyz');
  store.set(null); assert.equal(store.get(), null);
  assert.equal(sessionFromCookie('foo=bar; session=secret%20value'), 'secret value');
  assert.equal(sessionFromCookie('foo=bar'), null);
});

test('sessionMiddleware attaches and captures cookie', async () => {
  const store = memorySession(null);
  const mw = sessionMiddleware(store);
  const ctx = { init: { headers: {} } };
  await mw.pre(ctx);
  assert.equal(ctx.init.headers.cookie, undefined);
  store.set('tok123');
  const ctx2 = { init: { headers: {} } };
  await mw.pre(ctx2);
  assert.equal(ctx2.init.headers.get('cookie'), 'session=tok123');
  const resHeaders = new Headers();
  resHeaders.set('set-cookie', 'session=newtok; Path=/; HttpOnly');
  await mw.post({ response: { headers: resHeaders } });
  assert.equal(store.get(), 'newtok');
  for (const cleared of ['session=deleted; Path=/; Max-Age=0', 'session=; Path=/', 'session=']) {
    store.set('tok');
    await mw.post({ response: { headers: new Headers({ 'set-cookie': cleared }) } });
    assert.equal(store.get(), null, cleared);
  }
  store.set('tok');
  await mw.post({ response: { headers: new Headers({ 'set-cookie': 'session=deletedish; Path=/' }) } });
  assert.equal(store.get(), 'deletedish');
});

test('createStorefront wires all apis to one base', () => {
  const s = createStorefront('demo.zid.store');
  assert.equal(s.products.configuration.basePath, 'https://demo.zid.store/api/v1');
  assert.equal(s.checkout.configuration.basePath, 'https://demo.zid.store/api/v1');
  assert.equal(typeof s.products.listProducts, 'function');
});

const kit = JSON.parse(await (await import('node:fs/promises')).readFile(new URL('../../spec/kit/fixtures.json', import.meta.url), 'utf8'));
const { readTheme, sectionType, sectionRenderer, scriptsBridgeHtml, scriptsEventCall, htmlText, kitPage, urlAction, homeScreen } = await import('../dist/index.js');

test('readTheme maps Growth layout settings and falls back to its defaults', () => {
  assert.deepEqual(readTheme(kit.theme.template_settings), kit.theme.expected);
  assert.deepEqual(readTheme({}), kit.theme.expected_defaults);
  assert.deepEqual(readTheme(null), kit.theme.expected_defaults);
});

test('sectionType reads meta.type, then the Growth section file name', () => {
  for (const { component, type } of kit.sections) assert.equal(sectionType(component), type);
  const products = () => 'products';
  assert.equal(sectionRenderer({ products }, kit.sections[0].component), products);
  assert.equal(sectionRenderer({ products }, { template: 'sections/toString.jinja' }), undefined);
});

test('scriptsBridgeHtml loads store scripts only and never checkout or purchase snippets', () => {
  const html = scriptsBridgeHtml(kit.scripts.payload, kit.scripts.store_uuid);
  assert.equal(html, kit.scripts.html);
  for (const part of kit.scripts.html_contains) assert.ok(html.includes(part), part);
  for (const part of kit.scripts.html_excludes) assert.ok(!html.includes(part), part);
  for (const empty of kit.scripts.empty_payloads) assert.equal(scriptsBridgeHtml(empty, kit.scripts.store_uuid), null);
});

test('scriptsEventCall builds the payload the storefront snippets expect', () => {
  const parse = (js) => {
    const m = /^window\.(\w+) && window\.\1\((.*)\);$/s.exec(js);
    return { function: m[1], arg: JSON.parse(m[2]) };
  };
  assert.deepEqual(parse(scriptsEventCall('product_view', kit.events.product)), kit.events.product_view);
  assert.deepEqual(parse(scriptsEventCall('add_to_cart', kit.events.variant, 2)), kit.events.add_to_cart_variant_qty_2);
  assert.equal(parse(scriptsEventCall('remove_from_cart', kit.events.variant, 2)).function, 'removeFromCartEvent');
  assert.ok(!scriptsEventCall('add_to_cart', { id: '1', name: '</script><script>x' }).includes('</script>'));
});

test('kitPage returns every built-in page, parsed, with the blocks the shared fixtures pin', () => {
  for (const [name, types] of Object.entries(kit.pages)) assert.deepEqual(kitPage(name).blocks.map((b) => b.type), types, name);
  assert.throws(() => kitPage('nope'), /unknown kit page nope/);
});

test('htmlText turns API HTML into plain text the same way in every SDK', () => {
  for (const { html, text } of kit.html_text) assert.equal(htmlText(html), text, html);
});

test('urlAction maps storefront links to screen actions the same way in every SDK', () => {
  for (const { url, action } of kit.url_action) assert.deepEqual(urlAction(url), action, String(url));
});

test('homeScreen maps template-settings home sections to the blocks the shared fixtures pin', () => {
  for (const { name, template_settings, blocks } of kit.home) {
    assert.deepEqual(homeScreen(template_settings), parseScreen({ version: 1, blocks }), name);
  }
  assert.deepEqual(homeScreen(null).blocks, []);
});
