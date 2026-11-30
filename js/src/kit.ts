import { KIT_PAGES, type KitPageName } from './pages.js';
import { parseScreen, type Action, type Screen } from './screen.js';

type Json = Record<string, unknown>;

const COLOR_DEFAULTS = {
  primary: '#0B0A09', primaryForeground: '#FFFFFF', secondary: '#F6F5F4', accent: '#A89C90',
  background: '#FFFFFF', foreground: '#0B0A09', muted: '#545352', border: '#B5B5B5', input: '#545352', ring: '#0B0A09',
};
export type ThemeColor = keyof typeof COLOR_DEFAULTS;
export type KitTheme = {
  colors: Record<ThemeColor, string>;
  fontFamily: string;
  radius: number;
  cardColumns: number;
  cardImageAspectRatio: 'adapt' | 'portrait' | 'square';
  gifting: { cartPage: boolean; productPage: boolean; addToCartPopup: boolean };
};

const isObject = (v: unknown): v is Json => typeof v === 'object' && v !== null && !Array.isArray(v);
const snake = (camel: string) => camel.replace(/[A-Z]/g, (c) => `_${c.toLowerCase()}`);
const flag = (v: unknown, fallback: boolean) =>
  v === true || v === 'true' || v === 1 || v === '1' ? true : v === false || v === 'false' || v === 0 || v === '0' ? false : fallback;

/** Theme from a `GET /template-settings` response. Keys and defaults are Growth's layout.schema.json. */
export function readTheme(templateSettings: unknown): KitTheme {
  const s = isObject(templateSettings) && isObject(templateSettings.settings) ? templateSettings.settings : {};
  const colors = { ...COLOR_DEFAULTS };
  for (const key of Object.keys(colors) as ThemeColor[]) {
    const v = s[`theme_${snake(key)}`];
    if (typeof v === 'string' && /^#[0-9a-f]{3,8}$/i.test(v)) colors[key] = v;
  }
  const radius = Number(s.theme_radius);
  const columns = Number(s.product_card_columns_mobile);
  const ratio = s.product_card_image_aspect_ratio;
  return {
    colors,
    fontFamily: typeof s.font_family === 'string' && s.font_family ? s.font_family.replace(/\+/g, ' ') : 'IBM Plex Sans Arabic',
    radius: s.theme_radius != null && Number.isFinite(radius) && radius >= 0 ? radius : 4,
    cardColumns: columns === 1 || columns === 2 ? columns : 2,
    cardImageAspectRatio: ratio === 'portrait' || ratio === 'square' || ratio === 'adapt' ? ratio : 'adapt',
    gifting: {
      cartPage: flag(s.gifting_cart_page, true),
      productPage: flag(s.gifting_product_page, true),
      addToCartPopup: flag(s.gifting_add_to_cart_popup, true),
    },
  };
}

/** A template-settings component's section type: `meta.type`, else the Growth section file name. */
export function sectionType(component: unknown): string | null {
  if (!isObject(component)) return null;
  const meta = component.meta;
  if (isObject(meta) && typeof meta.type === 'string' && meta.type) return meta.type;
  if (typeof component.template !== 'string') return null;
  return component.template.split('/').pop()!.replace(/\.jinja$/, '') || null;
}

export function sectionRenderer<R>(registry: Record<string, R>, component: unknown): R | undefined {
  const type = sectionType(component);
  return type !== null && Object.hasOwn(registry, type) ? registry[type] : undefined;
}

// The events native pages forward. Checkout start and purchase are left out on purpose: the checkout page runs its own.
const EVENTS = {
  product_view: { key: 'product_details_event', fn: 'productDetailsEvent', param: 'productViewd' },
  add_to_cart: { key: 'add_to_cart_event', fn: 'addToCartEvent', param: 'productCart' },
  remove_from_cart: { key: 'remove_from_cart_event', fn: 'removeFromCartEvent', param: 'productCart' },
} as const;
export type ScriptsEvent = keyof typeof EVENTS;

const strings = (v: unknown): string[] => (Array.isArray(v) ? v.filter((x): x is string => typeof x === 'string' && x !== '') : []);
const attr = (v: string) => v.replace(/&/g, '&amp;').replace(/"/g, '&quot;').replace(/</g, '&lt;');
const jsString = (v: string) => JSON.stringify(v).replace(/</g, '\\u003c');
// Vitrin prints the version with Python's str(): the API sends the decimal column as 2.0, and the web URL says `?v=2.0`.
const version = (v: unknown) => (typeof v === 'number' ? (Number.isInteger(v) ? v.toFixed(1) : String(v)) : typeof v === 'string' ? v : '');
const PIXELS = [['snapchat_pixel', 'SNAP_PIXEL_ID'], ['facebook_pixel', 'FB_PIXEL_ID'], ['tiktok_pixel', 'TIKTOK_PIXEL_ID'], ['openai_pixel', 'OPENAI_PIXEL_ID']] as const;

/**
 * The bridge page built from a `GET /scripts` response, the way Vitrin's head_scripts.jinja renders it.
 * Null when the store has nothing the bridge would run, so no WebView is ever created.
 */
export function scriptsBridgeHtml(scripts: unknown, storeUuid: string): string | null {
  const payload = isObject(scripts) ? scripts : {};
  const rawBundle = isObject(payload.app_scripts_bundle) ? payload.app_scripts_bundle : {};
  const bundle = isObject(rawBundle.scripts) ? rawBundle.scripts : {};
  const params = isObject(rawBundle.params) ? rawBundle.params : {};
  const external = (Array.isArray(payload.external_scripts) ? payload.external_scripts : [])
    .filter((s): s is Json => isObject(s) && typeof s.url === 'string' && s.url !== '')
    .map((s) => `<script async src="${attr(`${s.url}?v=${version(s.version)}&store=${storeUuid}&vitrin=true`)}"></script>`);
  const head = [...strings(bundle.global_head_script), ...strings(bundle.head)];
  const handlers = Object.values(EVENTS).flatMap(({ key, fn, param }) => {
    const snippets = strings(bundle[key]);
    return snippets.length ? [`window.${fn} = function ${fn}(${param}) {\n${snippets.join('\n')}\n};`] : [];
  });
  if (!external.length && !head.length && !handlers.length) return null;
  const events = handlers.length ? `<script>\n${handlers.join('\n')}\n</script>` : '';
  // The globals Vitrin's head_scripts.jinja sets before the snippets run. shortcut: no customer and no ScCid reach the bridge, so snippets see a guest with no click id; pass them in when the app has a login.
  const pixels = PIXELS.flatMap(([param, global]) => (typeof params[param] === 'string' && params[param] ? [`window.${global} = ${jsString(params[param] as string)};`] : []));
  const preamble = `<script>window.vitrin = true;window.customerLazyLoadingStores = true;window.ScCid = null;window.store_uuid = ${jsString(storeUuid)};window.customerAsync = Promise.resolve(null);${pixels.join('')}</script>`;
  return `<!doctype html><html><head><meta charset="utf-8">${preamble}${external.join('')}${head.join('\n')}${events}</head><body></body></html>`;
}

function firstCategory(product: Json): string | null {
  const c = Array.isArray(product.categories) && isObject(product.categories[0]) ? product.categories[0] : isObject(product.category) ? product.category : null;
  return c ? ((c.name || c.title || null) as string | null) : null;
}
const dashed = (id: unknown) => {
  const s = id == null || id === '' ? null : String(id);
  return s && s.length === 32 ? s.replace(/(.{8})(.{4})(.{4})(.{4})(.{12})/, '$1-$2-$3-$4-$5') : s;
};

/** The JavaScript that sends one native event to the matching store snippet, with Vitrin's payload shape. */
export function scriptsEventCall(event: ScriptsEvent, product: Json, quantity = 1): string {
  const { fn } = EVENTS[event];
  const view = event === 'product_view';
  const arg: Json = {
    id: dashed(view ? product.parent_id || product.id : product.parent_id || product.product_id || product.id),
    name: typeof product.name === 'string' ? product.name.substring(0, 50) : null,
    price: (view ? product.sale_price ?? product.price : product.price) ?? null,
    sku: product.sku ?? null,
    category: firstCategory(product),
    position: product.display_order ?? null,
  };
  if (!view) arg.quantity = quantity;
  // `<` escaped so a product name can never close the script it is injected into.
  return `window.${fn} && window.${fn}(${JSON.stringify(arg).replace(/</g, '\\u003c')});`;
}

/** A built-in page (spec/kit/pages) as a parsed screen. */
export function kitPage(name: KitPageName): Screen {
  if (!Object.hasOwn(KIT_PAGES, name)) throw new Error(`screen: unknown kit page ${name}`);
  return parseScreen(KIT_PAGES[name]);
}

const BLOCK_TAG = /<\/?(?:p|div|li|ul|ol|h[1-6]|tr|table|blockquote)\b[^>]*>|<br\b[^>]*>/gi;
const ENTITIES: [RegExp, string][] = [[/&nbsp;/g, ' '], [/&lt;/g, '<'], [/&gt;/g, '>'], [/&quot;/g, '"'], [/&#39;/g, "'"], [/&amp;/g, '&']];

/** API HTML as plain text: block tags become line breaks, other tags are dropped, the common entities decoded. */
export function htmlText(html: string): string {
  let s = html.replace(/\s+/g, ' ').replace(BLOCK_TAG, '\n').replace(/<[^>]*>/g, '');
  for (const [re, ch] of ENTITIES) s = s.replace(re, ch);
  return s.split('\n').map((line) => line.replace(/\s+/g, ' ').trim()).filter(Boolean).join('\n');
}

const URL_ACTIONS: Record<string, (ref: string) => Json> = {
  products: (product) => ({ type: 'open_product', product }),
  categories: (category) => ({ type: 'open_category', category }),
  brands: (brand) => ({ type: 'open_brand', brand }),
  blogs: (post) => ({ type: 'open_blog', post }),
  pages: (page) => ({ type: 'open_page', page }),
};

/** A storefront link from template settings as a screen action: store paths open native pages, https opens a WebView. */
export function urlAction(url: unknown): Action | null {
  if (typeof url !== 'string') return null;
  const u = url.trim();
  if (/^https:\/\/\S+$/.test(u)) return { type: 'open_url', url: u };
  if (!u.startsWith('/')) return null;
  const [section, ref] = u.split(/[?#]/)[0].split('/').filter(Boolean);
  if (section === 'cart' && ref === undefined) return { type: 'open_cart' };
  if (section === 'products' && ref === undefined) return { type: 'open_screen', url: 'products' };
  return ref && Object.hasOwn(URL_ACTIONS, section) ? (URL_ACTIONS[section](ref) as Action) : null;
}

const str = (v: unknown) => (typeof v === 'string' && v.trim() ? v.trim() : undefined);
const https = (...vs: unknown[]) => vs.map(str).find((v) => v && /^https:\/\/\S+$/.test(v));
const list = (v: unknown): Json[] => (Array.isArray(v) ? v.filter(isObject) : []);
const title = (text: unknown): Json[] => (str(text) ? [{ type: 'text', text: str(text), style: 'title' }] : []);
const SORTS = ['popularity_order', 'price', 'display_order', 'created_at'];

function slideBlocks(items: Json[], autoplay?: number): Json[] {
  const withImage = items.filter((i) => https(i.background_image_mobile, i.background_image));
  const banner = withImage.length
    ? [{ type: 'banner', ...(autoplay ? { autoplay_seconds: autoplay } : {}), slides: withImage.map((i) => ({
        image: https(i.background_image_mobile, i.background_image),
        ...(str(i.heading ?? i.title) ? { title: str(i.heading ?? i.title) } : {}),
        ...(str(i.description) ? { subtitle: str(i.description) } : {}),
        ...(urlAction(i.button_url) ? { action: urlAction(i.button_url) } : {}),
      })) }]
    : [];
  const plain = items.filter((i) => !withImage.includes(i)).flatMap((i) => {
    const action = urlAction(i.button_url);
    return [
      ...title(i.heading ?? i.title),
      ...(str(i.description) ? [{ type: 'text', text: str(i.description) }] : []),
      ...(action && str(i.button_text) ? [{ type: 'links', items: [{ label: str(i.button_text), action }] }] : []),
    ];
  });
  return [...banner, ...plain];
}

function products(s: Json): Json[] {
  const p = isObject(s.products) ? s.products : {};
  const url = str(p.url) ?? '';
  const [path, query = ''] = url.split('?');
  const category = /^\/categories\/(\d+)(\/|$)/.exec(path)?.[1];
  if (!category && path !== '/products') return [];
  const sort = new URLSearchParams(query).get('sort_by') ?? '';
  const sortBy = sort.replace(/^-/, '');
  const size = Number(p.page_size);
  const more = flag(s.display_more, false) ? urlAction(url) : null;
  return [{
    type: 'product_grid',
    ...(str(s.title) ? { title: str(s.title) } : {}),
    source: { ...(category ? { categories: category } : {}), ...(SORTS.includes(sortBy) ? { sort_by: sortBy, order: sort.startsWith('-') ? 'desc' : 'asc' } : {}) },
    limit: Number.isInteger(size) && size > 0 ? Math.min(size, 48) : 12,
    ...(s.layout === 'carousel' ? { layout: 'carousel' } : s.layout === 'list' ? { columns: 1 } : {}),
    ...(more ? { action: more } : {}),
  }];
}

const SECTIONS: Record<string, (s: Json) => Json[]> = {
  hero: (s) => slideBlocks([s]),
  carousel: (s) => slideBlocks(list(s.slides), flag(s.autoplay_enabled, false) && Number(s.autoplay_delay) > 0 ? Number(s.autoplay_delay) / 1000 : undefined),
  countdown: (s) => slideBlocks([s]),
  'call-to-action': (s) => slideBlocks([s]),
  gallery: (s) => {
    const items = list(s.gallery).filter((i) => https(i.src_mobile, i.src));
    return items.length ? [...title(s.title), { type: 'banner', slides: items.map((i) => ({
      image: https(i.src_mobile, i.src),
      ...(str(i.alt) ? { alt: str(i.alt) } : {}),
      ...(str(i.image_title) ? { title: str(i.image_title) } : {}),
      ...(urlAction(i.primary_button_url) ? { action: urlAction(i.primary_button_url) } : {}),
    })) }] : [];
  },
  partners: (s) => {
    const items = list(s.store_partners).filter((i) => https(i.image_mobile, i.image));
    return items.length ? [...title(s.title), { type: 'banner', slides: items.map((i) => ({
      image: https(i.image_mobile, i.image),
      ...(str(i.name) ? { alt: str(i.name) } : {}),
      ...(urlAction(i.url) ? { action: urlAction(i.url) } : {}),
    })) }] : [];
  },
  benefits: (s) => list(s.store_features).flatMap((i) => [
    ...(https(i.image_mobile, i.image) ? [{ type: 'image', src: https(i.image_mobile, i.image), ...(str(i.title) ? { alt: str(i.title) } : {}) }] : []),
    ...(str(i.title) ? [{ type: 'text', text: str(i.title), style: 'subtitle' }] : []),
    ...(str(i.description) ? [{ type: 'text', text: str(i.description) }] : []),
  ]),
  products,
  categories: (s) => {
    const ids = list(s.categories).map((i) => (isObject(i.category) ? i.category.id : i.category)).map(String).filter((id) => /^\d+$/.test(id));
    return ids.length ? [{ type: 'category_list', ...(str(s.title) ? { title: str(s.title) } : {}), ids: ids.join(',') }] : [];
  },
  testimonials: (s) => {
    const items = list(s.testimonials).filter((i) => str(i.text)).map((i) => ({
      text: str(i.text),
      ...(str(i.name) ? { name: str(i.name) } : {}),
      ...(Number.isInteger(i.rating) && (i.rating as number) >= 1 && (i.rating as number) <= 5 ? { rating: i.rating } : {}),
    }));
    return items.length ? [{ type: 'testimonials', ...(str(s.title) ? { title: str(s.title) } : {}), items }] : [];
  },
  video: (s) => {
    const video = https(s.video);
    if (!video) return [];
    const poster = https(s.poster_image);
    const action = { type: 'open_url', url: video };
    return poster
      ? [...title(s.title), { type: 'image', src: poster, ...(str(s.title) ? { alt: str(s.title) } : {}), action }]
      : str(s.title) ? [{ type: 'text', text: str(s.title), style: 'title', action }] : [];
  },
};
// meta.type aliases seen on published Growth home pages (Vitrin, Nov 2026): carousel and hero as slider, benefits as feature.
SECTIONS.slider = (s) => (Array.isArray(s.slides) ? SECTIONS.carousel(s) : SECTIONS.hero(s));
SECTIONS.feature = SECTIONS.benefits;

/** The home page from `GET /template-settings?template=home`: each shown section becomes blocks, unknown or empty ones are skipped. */
export function homeScreen(templateSettings: unknown): Screen {
  const components = isObject(templateSettings) && Array.isArray(templateSettings.components) ? templateSettings.components : [];
  const blocks = components.flatMap((c) => {
    if (!isObject(c) || !flag(c.display, true)) return [];
    const section = sectionRenderer(SECTIONS, c);
    return section ? section(isObject(c.settings) ? c.settings : {}) : [];
  });
  return parseScreen({ version: 1, blocks });
}
