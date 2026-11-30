import { test } from 'node:test';
import assert from 'node:assert/strict';
import { BrandsApi, CheckoutApi, EventsApi, storeApiBase, storefrontConfig } from '../dist/index.js';

test('storeApiBase takes a host or a URL', () => {
  assert.equal(storeApiBase('demo.zid.store'), 'https://demo.zid.store/api/v1');
  assert.equal(storeApiBase(' https://demo.zid.store/products/x '), 'https://demo.zid.store/api/v1');
  assert.throws(() => storeApiBase('https://'));
});

test('a generated API calls the store domain', async () => {
  let url;
  const fetchApi = async (u) => { url = u; return new Response('{"results":[],"count":0}', { headers: { 'content-type': 'application/json' } }); };
  await new BrandsApi(storefrontConfig('demo.zid.store', { fetchApi })).listBrands();
  assert.match(url, /^https:\/\/demo\.zid\.store\/api\/v1\/brands/);
});

test('a form write sends its fields as a string body any fetch can send, and keeps the caller middleware', async () => {
  let init, seen = 0;
  const fetchApi = async (_u, i) => { init = i; return new Response('{}', { headers: { 'content-type': 'application/json' } }); };
  const middleware = [{ post: async () => { seen += 1; } }];
  const caller = new Headers({ Authorization: 'Bearer t' });
  await new CheckoutApi(storefrontConfig('demo.zid.store', { fetchApi, middleware })).updateCartItem({ itemId: '185679430', quantity: 2 }, { headers: caller });
  assert.equal(seen, 1);
  assert.equal(init.method, 'PATCH');
  assert.equal(init.body, 'quantity=2');
  const headers = new Headers(init.headers);
  assert.equal(headers.get('content-type'), 'application/x-www-form-urlencoded;charset=UTF-8');
  assert.equal(headers.get('authorization'), 'Bearer t');
});

test('a JSON write keeps its JSON body and type', async () => {
  let init;
  const fetchApi = async (_u, i) => { init = i; return new Response('"ok"', { headers: { 'content-type': 'application/json' } }); };
  await new EventsApi(storefrontConfig('demo.zid.store', { fetchApi })).createEvent({ bodyCreateEventEventsPost: { event_id: 'e1', event_type: 'page_view', url: 'https://demo.zid.store/' } });
  assert.equal(new Headers(init.headers).get('content-type'), 'application/json');
  assert.equal(JSON.parse(init.body).event_id, 'e1');
});
