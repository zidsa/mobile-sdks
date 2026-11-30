import { test } from 'node:test';
import assert from 'node:assert/strict';
import { readFileSync, readdirSync } from 'node:fs';
import { parseScreen } from '../../dist/index.js';
// index.js pulls in react-native, which Node cannot load: test the plain module the renderer uses.
import { categoryId, productQuery } from '../../dist/react-native/screen.js';

const examples = new URL('../../../spec/screens/examples/', import.meta.url);

test('every contract example parses with no block skipped', () => {
  const files = readdirSync(examples).filter((f) => f.endsWith('.json'));
  assert.ok(files.length >= 4);
  for (const file of files) {
    const raw = JSON.parse(readFileSync(new URL(file, examples), 'utf8'));
    const skipped = [];
    parseScreen(raw, (_, i) => skipped.push(i));
    assert.deepEqual(skipped, [], file);
  }
});

test('productQuery maps the contract source onto the products API', () => {
  assert.deepEqual(productQuery({ sort_by: 'created_at', order: 'desc', on_sale: false, availability: 'in_stock' }, 8), {
    pageSize: '8', sortBy: 'created_at', order: 'desc', onSale: 'false', availability: 'in_stock',
  });
  assert.deepEqual(productQuery({ categories: '30807,12' }, 6, { category: 'winter' }), { pageSize: '6', categories: '30807,12' });
  assert.deepEqual(productQuery(undefined, undefined, { category: 'winter' }), { pageSize: '12', categories: 'winter' });
});

test('categoryId resolves a slug or an id to the id the products filter needs', () => {
  const tree = [{ id: 1, slug: 'men', sub_categories: [{ id: 30807, slug: 'winter', sub_categories: [] }] }];
  assert.equal(categoryId(tree, 'winter'), '30807');
  assert.equal(categoryId(tree, '1'), '1');
  assert.equal(categoryId(tree, 'nope'), undefined);
});
