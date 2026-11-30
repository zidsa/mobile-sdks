import assert from 'node:assert/strict';
import { cpSync, existsSync, mkdtempSync, readFileSync, readdirSync, rmSync, statSync, writeFileSync } from 'node:fs';
import { tmpdir } from 'node:os';
import { join, resolve } from 'node:path';
import { test } from 'node:test';
import { spawnSync } from 'node:child_process';
import { packTemplates, scaffold, storeHost } from '../bin/create.mjs';

const repo = resolve(import.meta.dirname, '../..');
const templates = join(repo, 'js/templates');
const version = JSON.parse(readFileSync(join(repo, 'js/package.json'), 'utf8')).version;

function files(dir) {
  return readdirSync(dir, { recursive: true }).map((p) => join(dir, p)).filter((p) => statSync(p).isFile() && !p.endsWith('.json'));
}
const text = (dir) => files(dir).map((p) => readFileSync(p, 'utf8')).join('\n');

test('storeHost keeps only the domain', () => {
  assert.equal(storeHost(' https://demo.zid.store/ar/products '), 'demo.zid.store');
  assert.throws(() => storeHost('not a store'), /not a store domain/);
});

test('every starter points at the store and at the published SDK, with no path back into the repo', () => {
  packTemplates();
  const out = mkdtempSync(join(tmpdir(), 'zid-create-'));
  try {
    for (const kind of ['expo', 'flutter', 'kotlin', 'swift']) {
      const dir = join(out, kind);
      scaffold(kind, dir, 'demo.zid.store', null, templates);
      const all = text(dir);
      assert.ok(all.includes('demo.zid.store'), `${kind}: store host`);
      assert.doesNotMatch(all, /\.\.\/\.\.\//, `${kind}: path into the repo`);
    }
    assert.equal(JSON.parse(readFileSync(join(out, 'expo/package.json'), 'utf8')).dependencies['@zidsa/mobile-sdks'], `^${version}`);
    assert.ok(existsSync(join(out, 'expo/screens/home.json')) && existsSync(join(out, 'kotlin/app/src/main/assets/home.json')));
    assert.ok(statSync(join(out, 'swift/Sources/ZidStorefrontExample/screens')).isDirectory());
    assert.match(readFileSync(join(out, 'flutter/pubspec.yaml'), 'utf8'), new RegExp(`zid_mobile_sdks: \\^${version}`));
    assert.match(readFileSync(join(out, 'kotlin/app/build.gradle.kts'), 'utf8'), new RegExp(`sa.zid:mobile-sdks:${version}`));
    assert.match(readFileSync(join(out, 'swift/Sources/ZidStorefrontExample/App.swift'), 'utf8'), /\?\? "demo\.zid\.store"/);
    assert.match(readFileSync(join(out, 'flutter/lib/main.dart'), 'utf8'), /defaultValue: 'demo\.zid\.store'/);
    assert.match(readFileSync(join(out, 'swift/Package.swift'), 'utf8'), new RegExp(`from: "${version}"\\)][\\s\\S]*package: "mobile-sdks"`));
    assert.ok(readFileSync(join(out, 'swift/run-ios-simulator.sh'), 'utf8').includes('store="${1:-demo.zid.store}"'));
    assert.ok(!existsSync(join(out, 'expo/.npmrc')), 'expo: public npm needs no registry config');
    assert.doesNotMatch(readFileSync(join(out, 'kotlin/settings.gradle.kts'), 'utf8'), /includeBuild|maven\.pkg\.github\.com/);
  } finally {
    rmSync(out, { recursive: true, force: true });
    rmSync(templates, { recursive: true, force: true });
  }
});

test('inside a repo checkout the starters link the local SDK sources', () => {
  const out = mkdtempSync(join(tmpdir(), 'zid-create-'));
  try {
    scaffold('flutter', join(out, 'flutter'), 'demo.zid.store');
    assert.match(readFileSync(join(out, 'flutter/pubspec.yaml'), 'utf8'), new RegExp(`path: ${join(repo, 'flutter')}`));
    scaffold('kotlin', join(out, 'kotlin'), 'demo.zid.store', repo, repo);
    assert.match(readFileSync(join(out, 'kotlin/settings.gradle.kts'), 'utf8'), new RegExp(`includeBuild\\("${join(repo, 'android')}"\\)`));
    scaffold('swift', join(out, 'swift'), 'demo.zid.store', repo, repo);
    assert.ok(readFileSync(join(out, 'swift/Package.swift'), 'utf8').includes(`path: "${repo}"`));
    assert.throws(() => scaffold('kotlin', join(out, 'kotlin'), 'demo.zid.store', repo, repo), /already exists/);
    assert.throws(() => scaffold('react', join(out, 'react'), 'demo.zid.store', repo, repo), /Unknown app type/);
  } finally {
    rmSync(out, { recursive: true, force: true });
  }
});

test('a starter that no longer matches the edits fails loudly', () => {
  const out = mkdtempSync(join(tmpdir(), 'zid-create-'));
  try {
    cpSync(join(repo, 'examples/flutter'), join(out, 'src/examples/flutter'), { recursive: true });
    writeFileSync(join(out, 'src/examples/flutter/pubspec.yaml'), 'name: moved\n');
    assert.throws(() => scaffold('flutter', join(out, 'app'), 'demo.zid.store', repo, join(out, 'src')), /starter changed/);
  } finally {
    rmSync(out, { recursive: true, force: true });
  }
});

test('the CLI prints usage for an unknown command', () => {
  const r = spawnSync(process.execPath, [join(repo, 'js/bin/create.mjs'), 'create', 'react'], { encoding: 'utf8' });
  assert.equal(r.status, 2);
  assert.match(r.stderr, /Usage: npx @zidsa\/mobile-sdks create <expo\|flutter\|kotlin\|swift>/);
});
