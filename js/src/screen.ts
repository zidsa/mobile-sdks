
export type LocalizedText = string | Record<string, string>;

export type Action =
  | { type: 'open_product'; product: string }
  | { type: 'open_category'; category: string }
  | { type: 'open_brand'; brand: string }
  | { type: 'open_screen'; url: string }
  | { type: 'open_url'; url: string; external?: boolean }
  | { type: 'open_cart' }
  | { type: 'open_checkout' }
  | { type: 'open_blog'; post: string }
  | { type: 'open_page'; page: string }
  | { type: 'add_to_cart'; product: string; quantity?: number }
  | { type: 'search'; query?: string };

export type Slide = {
  image: string;
  alt?: LocalizedText;
  title?: LocalizedText;
  subtitle?: LocalizedText;
  action?: Action;
};

export type ProductSource = {
  categories?: string;
  q?: string;
  brand?: string;
  sort_by?: 'popularity_order' | 'price' | 'display_order' | 'created_at';
  order?: 'asc' | 'desc';
  on_sale?: boolean;
  availability?: 'in_stock' | 'out_of_stock';
};

export type Block =
  | { type: 'text'; text: LocalizedText; style?: 'title' | 'subtitle' | 'body' | 'caption'; align?: 'start' | 'center' | 'end'; action?: Action }
  | { type: 'image'; src: string; alt?: LocalizedText; aspect_ratio?: number; action?: Action }
  | { type: 'banner'; slides: Slide[]; aspect_ratio?: number; autoplay_seconds?: number }
  | { type: 'product_grid'; title?: LocalizedText; source?: ProductSource; limit?: number; layout?: 'grid' | 'carousel'; columns?: number; action?: Action }
  | { type: 'category_list'; title?: LocalizedText; parent?: string; ids?: string; layout?: 'grid' | 'carousel' | 'list'; columns?: number }
  | { type: 'brand_list'; title?: LocalizedText; layout?: 'grid' | 'carousel' | 'list'; columns?: number }
  | { type: 'product_detail'; product?: string }
  | { type: 'cart_button'; label?: LocalizedText; placement?: 'inline' | 'floating' }
  | { type: 'cart' }
  | { type: 'reviews'; limit?: number }
  | { type: 'questions'; limit?: number }
  | { type: 'blog_list'; limit?: number }
  | { type: 'blog_post'; post?: string }
  | { type: 'page'; page?: string }
  | { type: 'faqs' }
  | { type: 'shipping_payment' }
  | { type: 'links'; title?: LocalizedText; items: { label: LocalizedText; icon?: string; action: Action }[] }
  | { type: 'testimonials'; title?: LocalizedText; items: { text: LocalizedText; name?: LocalizedText; rating?: number }[] };

export type Screen = { version: 1; title?: LocalizedText; blocks: Block[] };

type Check = (v: unknown) => boolean;

const isObject = (v: unknown): v is Record<string, unknown> => typeof v === 'object' && v !== null && !Array.isArray(v);
const str: Check = (v) => typeof v === 'string';
const ref: Check = (v) => typeof v === 'string' && v.length > 0;
const bool: Check = (v) => typeof v === 'boolean';
const https: Check = (v) => typeof v === 'string' && /^https:\/\/\S+$/.test(v);
const categoryIds: Check = (v) => typeof v === 'string' && /^[0-9]+(,[0-9]+)*$/.test(v);
const uuid: Check = (v) => typeof v === 'string' && /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i.test(v);
const positive: Check = (v) => typeof v === 'number' && v > 0;
const int = (min: number, max = Infinity): Check => (v) => Number.isInteger(v) && (v as number) >= min && (v as number) <= max;
const oneOf = (...values: string[]): Check => (v) => values.includes(v as string);
const text: Check = (v) =>
  (typeof v === 'string' && v.length > 0) ||
  (isObject(v) && Object.keys(v).length > 0 &&
    Object.entries(v).every(([k, s]) => /^[a-z]{2}$/.test(k) && typeof s === 'string' && s.length > 0));

type Shape = Record<string, Check>;
const fits = (shape: Shape, required: string[] = []) => (v: unknown): boolean =>
  isObject(v) &&
  required.every((k) => Object.hasOwn(v, k) && v[k] !== undefined) &&
  Object.entries(v).every(([k, value]) => Object.hasOwn(shape, k) && (value === undefined || shape[k](value)));
const list = (item: Check): Check => (v) => Array.isArray(v) && v.length > 0 && v.every(item);

const ACTIONS: Record<string, [Shape, string[]?]> = {
  open_product: [{ product: ref }, ['product']],
  open_category: [{ category: ref }, ['category']],
  open_brand: [{ brand: ref }, ['brand']],
  open_screen: [{ url: (v) => https(v) || (typeof v === 'string' && /^[^\s:]+$/.test(v)) }, ['url']],
  open_url: [{ url: https, external: bool }, ['url']],
  open_cart: [{}],
  open_checkout: [{}],
  open_blog: [{ post: ref }, ['post']],
  open_page: [{ page: ref }, ['page']],
  add_to_cart: [{ product: ref, quantity: int(1) }, ['product']],
  search: [{ query: str }],
};
const tagged = (table: Record<string, [Shape, string[]?]>): Check => (v) => {
  if (!isObject(v) || typeof v.type !== 'string' || !Object.hasOwn(table, v.type)) return false;
  const [shape, required = []] = table[v.type];
  return fits({ type: str, ...shape }, required)(v);
};
const action = tagged(ACTIONS);

const BLOCKS: Record<string, [Shape, string[]?]> = {
  text: [{ text, style: oneOf('title', 'subtitle', 'body', 'caption'), align: oneOf('start', 'center', 'end'), action }, ['text']],
  image: [{ src: https, alt: text, aspect_ratio: positive, action }, ['src']],
  banner: [{
    slides: list(fits({ image: https, alt: text, title: text, subtitle: text, action }, ['image'])),
    aspect_ratio: positive,
    autoplay_seconds: positive,
  }, ['slides']],
  product_grid: [{
    title: text,
    source: fits({
      categories: categoryIds, q: str, brand: uuid,
      sort_by: oneOf('popularity_order', 'price', 'display_order', 'created_at'),
      order: oneOf('asc', 'desc'), on_sale: bool, availability: oneOf('in_stock', 'out_of_stock'),
    }),
    limit: int(1, 48),
    layout: oneOf('grid', 'carousel'),
    columns: int(1, 4),
    action,
  }],
  category_list: [{ title: text, parent: ref, ids: categoryIds, layout: oneOf('grid', 'carousel', 'list'), columns: int(1, 4) }],
  brand_list: [{ title: text, layout: oneOf('grid', 'carousel', 'list'), columns: int(1, 4) }],
  product_detail: [{ product: ref }],
  cart_button: [{ label: text, placement: oneOf('inline', 'floating') }],
  cart: [{}],
  reviews: [{ limit: int(1, 48) }],
  questions: [{ limit: int(1, 48) }],
  blog_list: [{ limit: int(1, 48) }],
  blog_post: [{ post: ref }],
  page: [{ page: ref }],
  faqs: [{}],
  shipping_payment: [{}],
  links: [{ title: text, items: list(fits({ label: text, icon: https, action }, ['label', 'action'])) }, ['items']],
  testimonials: [{ title: text, items: list(fits({ text, name: text, rating: int(1, 5) }, ['text'])) }, ['items']],
};

const isBlock = tagged(BLOCKS) as (v: unknown) => v is Block;

export function parseScreen(json: unknown, onSkip: (block: unknown, index: number) => void = (block, index) => console.warn(`screen: skipped invalid block ${index}`, block)): Screen {
  if (!isObject(json)) throw new Error('screen: top level must be an object');
  if (!Object.hasOwn(json, 'version') || json.version !== 1) throw new Error('screen: version must be 1');
  if (!Object.hasOwn(json, 'blocks') || !Array.isArray(json.blocks)) throw new Error('screen: blocks must be an array');
  const unknown = Object.keys(json).find((k) => !['$schema', 'version', 'title', 'blocks'].includes(k));
  if (unknown !== undefined) throw new Error(`screen: unknown top-level field ${unknown}`);
  if (Object.hasOwn(json, '$schema') && typeof json.$schema !== 'string') throw new Error('screen: $schema must be a string');
  const blocks: Block[] = [];
  json.blocks.forEach((raw: unknown, index: number) => (isBlock(raw) ? blocks.push(raw) : onSkip(raw, index)));
  const screen: Screen = { version: 1, blocks };
  if (Object.hasOwn(json, 'title') && json.title !== undefined) {
    if (!text(json.title)) throw new Error('screen: title must be text');
    screen.title = json.title as LocalizedText;
  }
  return screen;
}

export async function loadScreen(url: string, fetchApi: typeof fetch = fetch): Promise<Screen> {
  const response = await fetchApi(url);
  if (!response.ok) throw new Error(`screen: ${url} answered ${response.status}`);
  return parseScreen(await response.json());
}

export function localize(value: LocalizedText | undefined, lang: string): string | undefined {
  if (value === undefined) return undefined;
  if (typeof value === 'string') return value;
  const own = value[lang.toLowerCase().split('-')[0]];
  if (own) return own;
  if (value.en) return value.en;
  const first = Object.values(value)[0];
  return typeof first === 'string' ? first : undefined;
}
