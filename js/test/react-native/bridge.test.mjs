import { mock, test } from 'node:test';
import assert from 'node:assert/strict';
import { readFileSync } from 'node:fs';
import { createElement, createRef, act } from 'react';

globalThis.IS_REACT_ACT_ENVIRONMENT = true;
globalThis.requestAnimationFrame = (cb) => setTimeout(cb, 0);
globalThis.cancelAnimationFrame = (id) => clearTimeout(id);

const kit = JSON.parse(readFileSync(new URL('../../../spec/kit/fixtures.json', import.meta.url), 'utf8'));
let appState = 'active';
const listeners = new Set();
mock.module('react-native', {
  namedExports: {
    AppState: {
      get currentState() { return appState; },
      addEventListener: (_, fn) => { listeners.add(fn); return { remove: () => listeners.delete(fn) }; },
    },
  },
});
const injected = [];
mock.module('react-native-webview', {
  namedExports: { WebView: (props) => createElement('WebView', props) },
});

const TestRenderer = (await import('react-test-renderer')).default;
const { ZidScriptsBridge } = await import('../../dist/react-native/ScriptsBridge.js');

let requests = [];
function serve(scripts) {
  requests = [];
  globalThis.fetch = async (url) => {
    requests.push(String(url));
    const body = String(url).endsWith('/scripts') ? JSON.stringify(scripts) : kit.scripts.settings_body;
    return new Response(body, { headers: { 'content-type': 'application/json' } });
  };
}
async function render(props, ref) {
  let tree;
  await act(async () => { tree = TestRenderer.create(createElement(ZidScriptsBridge, { storeHost: 'demo.zid.store', ref, ...props })); });
  await act(() => new Promise((r) => setTimeout(r, 20)));
  return tree;
}
const webviews = (tree) => tree.root.findAll((n) => n.type === 'WebView');

test('scripts: false never fetches and never creates a WebView', async () => {
  serve(kit.scripts.payload);
  const tree = await render({ scripts: false });
  assert.equal(webviews(tree).length, 0);
  assert.deepEqual(requests, []);
});

test('a store with no scripts gets no WebView', async () => {
  for (const empty of kit.scripts.empty_payloads) {
    serve(empty);
    assert.equal(webviews(await render({})).length, 0, JSON.stringify(empty));
  }
});

test('one 1x1 off-screen WebView mounts on the first event, unmounts in the background and after 30 s idle', async () => {
  serve(kit.scripts.payload);
  const ref = createRef();
  const tree = await render({}, ref);
  assert.equal(webviews(tree).length, 0);
  mock.timers.enable({ apis: ['setTimeout'] });
  await act(async () => ref.current.send('product_view', kit.events.product));
  const [view] = webviews(tree);
  assert.equal(webviews(tree).length, 1);
  assert.deepEqual([view.props.style.width, view.props.style.height], [1, 1]);
  assert.ok(view.props.style.left < 0 && view.props.style.top < 0);
  assert.ok(view.props.source.html.includes('ADD_SNIPPET(productCart);'));
  assert.ok(!view.props.source.html.includes('PURCHASE_SNIPPET'));
  assert.equal(view.props.source.baseUrl, 'https://demo.zid.store');
  assert.deepEqual(requests.map((u) => new URL(u).pathname).sort(), ['/api/v1/scripts', '/api/v1/settings']);

  await act(async () => { appState = 'background'; for (const fn of listeners) fn('background'); });
  assert.equal(webviews(tree).length, 0);
  await act(async () => { appState = 'active'; for (const fn of listeners) fn('active'); });
  assert.equal(webviews(tree).length, 1);
  await act(async () => mock.timers.tick(29_999));
  assert.equal(webviews(tree).length, 1);
  await act(async () => mock.timers.tick(1));
  assert.equal(webviews(tree).length, 0);
  mock.timers.reset();
});

test('send() queues until the page loads, then injects the snippet call', async () => {
  serve(kit.scripts.payload);
  const ref = createRef();
  const tree = await render({}, ref);
  await act(async () => ref.current.send('add_to_cart', kit.events.variant, 2));
  const [view] = webviews(tree);
  view.props.ref.current = { injectJavaScript: (js) => injected.push(js) };
  assert.equal(injected.length, 0);
  await act(async () => view.props.onLoadEnd());
  assert.equal(injected.length, 1);
  assert.match(injected[0], /^window\.addToCartEvent && window\.addToCartEvent\(.*"quantity":2.*\);true;$/);
  await act(async () => tree.unmount());
});

test('send() before the scripts arrive is not lost (deep link to a product)', async () => {
  let release;
  const gate = new Promise((r) => { release = r; });
  serve(kit.scripts.payload);
  const respond = globalThis.fetch;
  globalThis.fetch = async (url) => { await gate; return respond(url); };
  const ref = createRef();
  let tree;
  await act(async () => { tree = TestRenderer.create(createElement(ZidScriptsBridge, { storeHost: 'demo.zid.store', ref })); });
  await act(async () => ref.current.send('product_view', kit.events.product));
  await act(async () => { release(); await new Promise((r) => setTimeout(r, 20)); });
  const [view] = webviews(tree);
  const sent = [];
  view.props.ref.current = { injectJavaScript: (js) => sent.push(js) };
  await act(async () => view.props.onLoadEnd());
  assert.equal(sent.length, 1);
  assert.match(sent[0], /^window\.productDetailsEvent && /);
  await act(async () => tree.unmount());
});
