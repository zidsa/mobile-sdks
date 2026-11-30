#!/usr/bin/env node
import { execFileSync } from 'node:child_process';
import { cpSync, existsSync, mkdirSync, readFileSync, realpathSync, rmSync, writeFileSync } from 'node:fs';
import { basename, dirname, join, resolve } from 'node:path';
import { createInterface } from 'node:readline/promises';
import { fileURLToPath } from 'node:url';

const PKG = dirname(dirname(realpathSync(fileURLToPath(import.meta.url))));
const VERSION = JSON.parse(readFileSync(join(PKG, 'package.json'), 'utf8')).version;
const REPO_URL = 'https://github.com/zidsa/mobile-sdks';
const EXAMPLE = { expo: 'expo', flutter: 'flutter', kotlin: 'compose', swift: 'swiftui' };
const SKIP = new Set(['node_modules', '.build', 'build', '.gradle', '.dart_tool', '.swiftpm', '.expo', 'Package.resolved', 'pubspec.lock', '.flutter-plugins-dependencies']);
const copy = (from, to) => cpSync(from, to, { recursive: true, dereference: true, filter: (p) => !SKIP.has(basename(p)) });

const REPO_CHECKOUT = existsSync(join(PKG, '..', 'examples')) ? resolve(PKG, '..') : null;
const SOURCE = REPO_CHECKOUT ?? join(PKG, 'templates');

export function packTemplates() {
  rmSync(join(PKG, 'templates'), { recursive: true, force: true });
  for (const name of Object.values(EXAMPLE)) copy(join(PKG, '../examples', name), join(PKG, 'templates/examples', name));
  copy(join(PKG, '../spec/screens/examples'), join(PKG, 'templates/spec/screens/examples'));
}

export function storeHost(input) {
  const host = input.trim().replace(/^https?:\/\//i, '').replace(/\/.*$/, '');
  if (!/^[a-z0-9-]+(\.[a-z0-9-]+)+$/i.test(host)) throw new Error(`"${input}" is not a store domain, for example demo.zid.store`);
  return host;
}

function edit(file, ...pairs) {
  let text = readFileSync(file, 'utf8');
  for (const [from, to] of pairs) {
    if (!text.includes(from)) throw new Error(`${file}: starter changed, "${from}" not found`);
    text = text.replaceAll(from, to);
  }
  writeFileSync(file, text);
}

export function scaffold(kind, dir, host, repoCheckout = REPO_CHECKOUT, source = SOURCE) {
  if (!EXAMPLE[kind]) throw new Error(`Unknown app type "${kind}". Use one of: ${Object.keys(EXAMPLE).join(', ')}`);
  if (existsSync(dir)) throw new Error(`${dir} already exists`);
  copy(join(source, 'examples', EXAMPLE[kind]), dir);
  const screens = join(source, 'spec/screens/examples');
  const f = (p) => join(dir, p);

  if (kind === 'expo') {
    copy(screens, f('screens'));
    const app = readFileSync(f('App.tsx'), 'utf8').replaceAll('../../spec/screens/examples/', './screens/');
    writeFileSync(f('App.tsx'), app);
    writeFileSync(f('.env'), `EXPO_PUBLIC_ZID_STORE=${host}\n`);
    const pkg = JSON.parse(readFileSync(f('package.json'), 'utf8'));
    pkg.name = basename(dir);
    if (repoCheckout) {
      // npm cannot read pnpm's workspace:* ranges, so the local SDK goes in as packed tarballs.
      mkdirSync(f('vendor'));
      execFileSync('pnpm', ['--dir', join(repoCheckout, 'js'), 'build'], { stdio: 'inherit' });
      execFileSync('pnpm', ['--dir', join(repoCheckout, 'js'), 'pack', '--pack-destination', f('vendor')], { stdio: 'inherit' });
      pkg.dependencies['@zidsa/mobile-sdks'] = `file:vendor/zidsa-mobile-sdks-${VERSION}.tgz`;
    } else {
      pkg.dependencies['@zidsa/mobile-sdks'] = `^${VERSION}`;
    }
    writeFileSync(f('package.json'), JSON.stringify(pkg, null, 2) + '\n');
  }

  if (kind === 'flutter') {
    edit(f('pubspec.yaml'), repoCheckout ? ['path: ../../flutter', `path: ${join(repoCheckout, 'flutter')}`] : ['zid_mobile_sdks:\n    path: ../../flutter', `zid_mobile_sdks: ^${VERSION}`]);
    edit(f('lib/main.dart'), ["defaultValue: 'demo.zid.store'", `defaultValue: '${host}'`]);
  }

  if (kind === 'kotlin') {
    copy(screens, f('app/src/main/assets'));
    edit(f('app/build.gradle.kts'), ['    sourceSets["main"].assets.srcDir("../../../spec/screens/examples")\n', '']);
    edit(f('app/src/main/java/sa/zid/storefront/example/MainActivity.kt'), ['?: "shop.zid.store"', `?: "${host}"`]);
    if (repoCheckout) {
      edit(f('settings.gradle.kts'), ['includeBuild("../../android")', `includeBuild("${join(repoCheckout, 'android')}")`]);
    } else {
      writeFileSync(f('settings.gradle.kts'), readFileSync(f('settings.gradle.kts'), 'utf8').replace(/includeBuild\([\s\S]*$/, ''));
      edit(f('app/build.gradle.kts'), ['implementation("sa.zid:mobile-sdks")', `implementation("sa.zid:mobile-sdks:${VERSION}")`]);
    }
  }

  if (kind === 'swift') {
    if (repoCheckout) edit(f('Package.swift'), ['path: "../.."', `path: "${repoCheckout}"`]);
    else edit(f('Package.swift'), ['.package(name: "ZidMobileSDKs", path: "../..")', `.package(url: "${REPO_URL}", from: "${VERSION}")`],
      ['package: "ZidMobileSDKs")', 'package: "mobile-sdks")']);
    edit(f('Sources/ZidStorefrontExample/App.swift'), ['?? "shop.zid.store"', `?? "${host}"`]);
    edit(f('run-ios-simulator.sh'), ['store="${1:-shop.zid.store}"', `store="\${1:-${host}}"`]);
  }
}

const INSTALL = {
  expo: [['npm', ['install']]],
  flutter: [['flutter', ['create', '--empty', '--platforms=android,ios', '.']], ['flutter', ['pub', 'get']]],
  kotlin: [['gradle', ['wrapper']], ['./gradlew', ['--console=plain', ':app:dependencies', '--configuration', 'debugRuntimeClasspath']]],
  swift: [['swift', ['package', 'resolve']]],
};
const RUN = { expo: 'npx expo run:ios', flutter: 'flutter run', kotlin: './gradlew :app:installDebug', swift: './run-ios-simulator.sh' };

async function main([command, kind, folder]) {
  if (command !== 'create' || !EXAMPLE[kind]) {
    console.error('Usage: npx @zidsa/mobile-sdks create <expo|flutter|kotlin|swift> [folder]');
    process.exit(2);
  }
  const dir = resolve(folder ?? `zid-${kind}-app`);
  const rl = createInterface({ input: process.stdin, output: process.stdout });
  const host = storeHost(await rl.question('Store domain (for example demo.zid.store): '));
  rl.close();
  scaffold(kind, dir, host);
  console.log(`Created ${dir} for ${host}${REPO_CHECKOUT ? ` (SDK from ${REPO_CHECKOUT})` : ''}`);
  for (const [cmd, args] of INSTALL[kind]) {
    console.log(`$ ${cmd} ${args.join(' ')}`);
    execFileSync(cmd, args, { cwd: dir, stdio: 'inherit' });
  }
  console.log(`Done. cd ${folder ?? basename(dir)} && ${RUN[kind]}`);
}

if (process.argv[1] && realpathSync(process.argv[1]) === realpathSync(fileURLToPath(import.meta.url))) {
  main(process.argv.slice(2)).catch((e) => { console.error(e.message); process.exit(1); });
}
