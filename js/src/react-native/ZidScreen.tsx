import { useEffect, useMemo, useState } from 'react';
import { Image, Pressable, ScrollView, Text, View, useWindowDimensions, type ViewStyle } from 'react-native';
import { BrandsApi, CategoriesApi, CheckoutApi, ProductsApi, StorefrontApi, htmlText, localize, parseScreen, readTheme, storefrontConfig, type Action, type Block, type KitTheme, type ScriptsEvent } from '../index.js';
import { categoryId, productQuery, type ScreenContext } from './screen.js';

type Item = { id: string; slug?: string; name?: string | null; image?: string | null; price?: string };
type Props = {
  screen: unknown;
  storeHost: string;
  onAction: (action: Action) => void;
  language?: string;
  context?: ScreenContext;
  theme?: KitTheme;
  style?: ViewStyle;
  /** Called after the cart block changed a quantity, so the host can forward it to the scripts bridge. */
  onCartChange?: (event: Exclude<ScriptsEvent, 'product_view'>, item: Record<string, unknown>, quantity: number) => void;
};
type Ctx = Omit<Props, 'screen' | 'style' | 'theme'> & { language: string; theme: KitTheme };

const DEFAULT_THEME = readTheme(null);

const TEXT_SIZE = { title: 22, subtitle: 18, body: 15, caption: 12 } as const;

export function ZidScreen({ screen, style, language = 'en', theme = DEFAULT_THEME, ...rest }: Props) {
  const ctx = { ...rest, language, theme };
  // The JSON comes from any server: parse here so a block that breaks the contract is skipped, never rendered.
  const parsed = useMemo(() => {
    try {
      return parseScreen(screen, (_, i) => console.warn(`ZidScreen: skipped invalid block ${i}`));
    } catch (error) {
      return { error: String((error as Error).message ?? error) };
    }
  }, [screen]);
  if ('error' in parsed) return <Text style={{ padding: 12 }}>This screen cannot be shown: {parsed.error}</Text>;
  return (
    <ScrollView style={[{ backgroundColor: theme.colors.background }, style]}>
      {parsed.blocks.map((block, i) => <BlockView key={`${i}:${block.type}`} block={block} ctx={ctx} />)}
    </ScrollView>
  );
}

function Tappable({ action, onAction, children }: { action?: Action; onAction: Props['onAction']; children: React.ReactNode }) {
  if (!action) return <>{children}</>;
  return <Pressable accessibilityRole="button" onPress={() => onAction(action)}>{children}</Pressable>;
}

function BlockView({ block, ctx }: { block: Block; ctx: Ctx }) {
  const t = (text: Parameters<typeof localize>[0]) => localize(text, ctx.language);
  switch (block.type) {
    case 'text':
      return (
        <Tappable action={block.action} onAction={ctx.onAction}>
          <Text style={{ padding: 12, color: ctx.theme.colors.foreground, fontSize: TEXT_SIZE[block.style ?? 'body'], textAlign: block.align === 'end' ? 'right' : block.align === 'center' ? 'center' : 'left' }}>{t(block.text)}</Text>
        </Tappable>
      );
    case 'image':
      return (
        <Tappable action={block.action} onAction={ctx.onAction}>
          <Image source={{ uri: block.src }} style={{ width: '100%', aspectRatio: block.aspect_ratio ?? 2 }} accessibilityLabel={t(block.alt)} />
        </Tappable>
      );
    case 'banner':
      return <Banner block={block} ctx={ctx} />;
    case 'product_grid': {
      const query = productQuery(block.source, block.limit, ctx.context);
      return (
        <Grid
          title={t(block.title)}
          titleAction={block.action}
          carousel={block.layout === 'carousel'}
          columns={block.columns ?? ctx.theme.cardColumns}
          loadKey={`products:${ctx.storeHost}:${JSON.stringify(query)}`}
          load={() => loadProducts(ctx.storeHost, query)}
          toAction={(item) => ({ type: 'open_product', product: item.slug ?? item.id })}
          onAction={ctx.onAction}
          theme={ctx.theme}
        />
      );
    }
    case 'brand_list':
      return (
        <Grid
          title={t(block.title)}
          carousel={block.layout === 'carousel'}
          columns={block.layout === 'list' ? 1 : block.columns ?? 3}
          loadKey={`brands:${ctx.storeHost}`}
          load={() => loadBrands(ctx.storeHost)}
          toAction={(item) => ({ type: 'open_brand', brand: item.slug ?? item.id })}
          onAction={ctx.onAction}
          theme={ctx.theme}
        />
      );
    case 'category_list':
      return (
        <Grid
          title={t(block.title)}
          carousel={block.layout === 'carousel'}
          columns={block.layout === 'list' ? 1 : block.columns ?? 3}
          loadKey={`categories:${ctx.storeHost}:${block.parent ?? ''}:${block.ids ?? ''}`}
          load={() => loadCategories(ctx.storeHost, block.parent, block.ids)}
          toAction={(item) => ({ type: 'open_category', category: item.id })}
          onAction={ctx.onAction}
          theme={ctx.theme}
        />
      );
    case 'product_detail': {
      const slug = block.product ?? ctx.context?.product;
      return slug ? <ProductDetail slug={slug} ctx={ctx} /> : null;
    }
    case 'cart_button':
      return <CartButton label={t(block.label) ?? 'Cart'} floating={block.placement === 'floating'} ctx={ctx} />;
    case 'cart':
      return <CartView ctx={ctx} />;
    case 'reviews':
    case 'questions': {
      const product = ctx.context?.product;
      return product ? <Feedback kind={block.type} product={product} limit={block.limit} ctx={ctx} /> : null;
    }
    case 'blog_list':
      return <BlogList limit={block.limit ?? 48} ctx={ctx} />;
    case 'blog_post': {
      const post = block.post ?? ctx.context?.post;
      return post ? <BlogPostView slug={post} ctx={ctx} /> : null;
    }
    case 'page': {
      const page = block.page ?? ctx.context?.page;
      return page ? <PageView slug={page} ctx={ctx} /> : null;
    }
    case 'faqs':
      return <Faqs ctx={ctx} />;
    case 'shipping_payment':
      return <ShippingPayment ctx={ctx} />;
    case 'testimonials':
      return (
        <View style={{ padding: 8 }}>
          {block.title ? <Text accessibilityRole="header" style={{ fontSize: 18, fontWeight: '600', padding: 4, color: ctx.theme.colors.foreground }}>{t(block.title)}</Text> : null}
          {block.items.map((item, i) => (
            <View key={i} style={{ padding: 12, marginVertical: 4, borderRadius: ctx.theme.radius, borderWidth: 1, borderColor: ctx.theme.colors.border }}>
              <Text style={{ color: ctx.theme.colors.foreground }}>{t(item.text)}</Text>
              {item.name ? <Text style={{ fontWeight: '600', color: ctx.theme.colors.foreground }}>{t(item.name)}</Text> : null}
              {item.rating ? <Text accessibilityLabel={`${item.rating}/5`} style={{ color: ctx.theme.colors.primary }}>{'★'.repeat(item.rating)}</Text> : null}
            </View>
          ))}
        </View>
      );
    case 'links':
      return (
        <View style={{ padding: 8 }}>
          {block.title ? <Text accessibilityRole="header" style={{ fontSize: 18, fontWeight: '600', padding: 4 }}>{t(block.title)}</Text> : null}
          {block.items.map((item, i) => (
            <Pressable key={i} accessibilityRole="button" onPress={() => ctx.onAction(item.action)} style={{ flexDirection: 'row', alignItems: 'center', padding: 12 }}>
              {item.icon ? <Image source={{ uri: item.icon }} style={{ width: 20, height: 20, marginEnd: 8 }} accessibilityIgnoresInvertColors /> : null}
              <Text>{t(item.label)}</Text>
            </Pressable>
          ))}
        </View>
      );
  }
}

function Banner({ block, ctx }: { block: Extract<Block, { type: 'banner' }>; ctx: Ctx }) {
  const { width } = useWindowDimensions();
  const t = (text: Parameters<typeof localize>[0]) => localize(text, ctx.language);
  // shortcut: autoplay_seconds is ignored, the shopper swipes; add a timer when a builder asks for it.
  return (
    <ScrollView horizontal pagingEnabled showsHorizontalScrollIndicator={false}>
      {block.slides.map((slide, i) => (
        <View key={i} style={{ width }}>
          <Tappable action={slide.action} onAction={ctx.onAction}>
            <Image source={{ uri: slide.image }} style={{ width: '100%', aspectRatio: block.aspect_ratio ?? 2 }} accessibilityLabel={t(slide.alt) ?? t(slide.title)} />
            {slide.title ? <Text style={{ padding: 8, fontWeight: '600' }}>{t(slide.title)}</Text> : null}
            {slide.subtitle ? <Text style={{ paddingHorizontal: 8 }}>{t(slide.subtitle)}</Text> : null}
          </Tappable>
        </View>
      ))}
    </ScrollView>
  );
}

function useLoad<T>(key: string, load: () => Promise<T>): { data: T | null; error: string | null } {
  const [state, setState] = useState<{ key: string; data: T | null; error: string | null }>({ key, data: null, error: null });
  useEffect(() => {
    let live = true;
    load().then(
      (data) => live && setState({ key, data, error: null }),
      (e) => live && setState({ key, data: null, error: String(e?.message ?? e) }),
    );
    return () => { live = false; };
  }, [key]);
  return state.key === key ? state : { data: null, error: null };
}

type GridProps = {
  title?: string;
  titleAction?: Action;
  carousel: boolean;
  columns: number;
  loadKey: string;
  load: () => Promise<Item[]>;
  toAction: (item: Item) => Action;
  onAction: Props['onAction'];
  theme: KitTheme;
};

function Grid({ title, titleAction, carousel, columns, loadKey, load, toAction, onAction, theme }: GridProps) {
  const { data, error } = useLoad(loadKey, load);
  const cells = (data ?? []).map((item) => (
    <Pressable key={item.id} accessibilityRole="button" accessibilityLabel={item.name ?? undefined} onPress={() => onAction(toAction(item))} style={carousel ? { width: 140, padding: 4 } : { width: `${100 / columns}%`, padding: 4 }}>
      {item.image ? <Image source={{ uri: item.image }} style={{ width: '100%', aspectRatio: 1, borderRadius: theme.radius }} accessibilityIgnoresInvertColors /> : null}
      <Text numberOfLines={2} style={{ color: theme.colors.foreground }}>{item.name}</Text>
      {item.price ? <Text style={{ color: theme.colors.foreground }}>{item.price}</Text> : null}
    </Pressable>
  ));
  return (
    <View style={{ padding: 8 }}>
      {title ? (
        <Tappable action={titleAction} onAction={onAction}>
          <Text accessibilityRole="header" style={{ fontSize: 18, fontWeight: '600', padding: 4, color: theme.colors.foreground }}>{title}</Text>
        </Tappable>
      ) : null}
      {error ? <Text>{error}</Text> : null}
      {carousel ? <ScrollView horizontal showsHorizontalScrollIndicator={false}>{cells}</ScrollView> : <View style={{ flexDirection: 'row', flexWrap: 'wrap' }}>{cells}</View>}
    </View>
  );
}

function ProductDetail({ slug, ctx }: { slug: string; ctx: Ctx }) {
  const { data: product, error } = useLoad(`product:${ctx.storeHost}:${slug}`, () => new ProductsApi(storefrontConfig(ctx.storeHost)).productBySlug({ slug }));
  if (error) return <Text style={{ padding: 12 }}>{error}</Text>;
  if (!product) return null;
  const { colors, radius } = ctx.theme;
  const description = product.description ? htmlText(product.description) : '';
  const related = (product.related_products ?? []).map(toItem);
  return (
    <View>
      <View style={{ padding: 12 }}>
        {product.images?.[0]?.image?.large ? <Image source={{ uri: product.images[0].image.large }} style={{ width: '100%', aspectRatio: 1, borderRadius: radius }} accessibilityLabel={product.name} /> : null}
        <Text style={{ fontSize: 20, fontWeight: '600', paddingVertical: 8, color: colors.foreground }}>{product.name}</Text>
        {product.formatted_price ? <Text style={{ color: colors.foreground }}>{product.formatted_price}</Text> : null}
        <Pressable accessibilityRole="button" onPress={() => ctx.onAction({ type: 'add_to_cart', product: String(product.id) })} style={{ marginTop: 12, padding: 12, borderRadius: radius, backgroundColor: colors.primary }}>
          <Text style={{ color: colors.primaryForeground, textAlign: 'center' }}>Add to cart</Text>
        </Pressable>
        {description ? <Text style={{ paddingTop: 12, color: colors.foreground }}>{description}</Text> : null}
      </View>
      {related.length ? (
        <Grid
          title={product.related_products_title ?? undefined}
          carousel
          columns={ctx.theme.cardColumns}
          loadKey={`related:${ctx.storeHost}:${slug}`}
          load={async () => related}
          toAction={(item) => ({ type: 'open_product', product: item.slug ?? item.id })}
          onAction={ctx.onAction}
          theme={ctx.theme}
        />
      ) : null}
    </View>
  );
}

function CartButton({ label, floating, ctx }: { label: string; floating: boolean; ctx: Ctx }) {
  const { data: cart } = useLoad(`cart:${ctx.storeHost}`, () => new CheckoutApi(storefrontConfig(ctx.storeHost)).getCart());
  const count = cart?.products_count;
  return (
    <Pressable accessibilityRole="button" onPress={() => ctx.onAction({ type: 'open_cart' })} style={{ margin: 12, padding: 12, borderRadius: ctx.theme.radius, backgroundColor: ctx.theme.colors.primary, alignSelf: floating ? 'flex-end' : 'stretch' }}>
      <Text style={{ color: ctx.theme.colors.primaryForeground, textAlign: 'center' }}>{count ? `${label} (${count})` : label}</Text>
    </Pressable>
  );
}

async function loadProducts(storeHost: string, query: ReturnType<typeof productQuery>): Promise<Item[]> {
  if (query.categories && !/^\d+(,\d+)*$/.test(query.categories)) {
    const id = categoryId(await categoryTree(storeHost), query.categories);
    if (!id) return [];
    query = { ...query, categories: id };
  }
  if (query.brand && !UUID.test(query.brand)) {
    // The products API's `brand` filter matches ids only, while open_brand may name a brand by slug.
    const brand = await new BrandsApi(storefrontConfig(storeHost)).brandDetails({ slug: query.brand });
    query = { ...query, brand: brand.id };
  }
  const page = await new ProductsApi(storefrontConfig(storeHost)).listProducts(query);
  return (page?.results ?? []).map(toItem);
}

const UUID = /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i;

function toItem(p: any): Item {
  return { id: String(p.id), slug: p.slug, name: p.name, price: p.formatted_price, image: p.images?.[0]?.image?.medium ?? null };
}

async function loadBrands(storeHost: string): Promise<Item[]> {
  const page = await new BrandsApi(storefrontConfig(storeHost)).listBrands();
  return (page?.results ?? []).map((b: any) => ({ id: String(b.id), slug: b.slug, name: b.name, image: b.logo }));
}

async function categoryTree(storeHost: string): Promise<any[]> {
  const list: any = await new CategoriesApi(storefrontConfig(storeHost)).listCategories();
  return Array.isArray(list) ? list : list?.results ?? [];
}

async function loadCategories(storeHost: string, parent?: string, ids?: string): Promise<Item[]> {
  const all = await categoryTree(storeHost);
  const flat = (cs: any[]): any[] => cs.flatMap((c) => [c, ...flat(c.sub_categories ?? [])]);
  const level = ids
    ? ids.split(',').map((id) => flat(all).find((c) => String(c.id) === id)).filter(Boolean)
    : parent ? all.find((c) => String(c.id) === parent || c.slug === parent)?.sub_categories ?? [] : all;
  return level.map((c: any) => ({ id: String(c.id), name: c.name, image: c.image }));
}

type CartItem = { id: number; name?: string; quantity?: number; price_string?: string; total_string?: string; images?: { thumbs?: { small?: string } }[] } & Record<string, unknown>;

function CartView({ ctx }: { ctx: Ctx }) {
  const api = new CheckoutApi(storefrontConfig(ctx.storeHost));
  const [version, setVersion] = useState(0);
  const [failure, setFailure] = useState<string | null>(null);
  const { data: cart, error } = useLoad(`cart:${ctx.storeHost}:${version}`, () => api.getCart());
  const { colors, radius } = ctx.theme;
  if (error) return <Text style={{ padding: 12 }}>{error}</Text>;
  if (!cart) return null;
  const items = (cart.products ?? []) as unknown as CartItem[];
  const change = (item: CartItem, quantity: number) => {
    const before = item.quantity ?? 1;
    const write = quantity > 0 ? api.updateCartItem({ itemId: String(item.id), quantity }) : api.removeCartItem({ itemId: String(item.id) });
    write.then(
      () => {
        ctx.onCartChange?.(quantity > before ? 'add_to_cart' : 'remove_from_cart', item, Math.abs(quantity - before));
        setFailure(null);
        setVersion((v) => v + 1);
      },
      (e) => setFailure(String(e?.message ?? e)),
    );
  };
  const button = (label: string, a11y: string, onPress: () => void) => (
    <Pressable accessibilityRole="button" accessibilityLabel={a11y} onPress={onPress} style={{ paddingHorizontal: 12, paddingVertical: 6, borderRadius: radius, borderWidth: 1, borderColor: colors.primary }}>
      <Text style={{ color: colors.foreground }}>{label}</Text>
    </Pressable>
  );
  if (!items.length) return <Text style={{ padding: 12, color: colors.foreground }}>Your cart is empty</Text>;
  return (
    <View style={{ padding: 12 }}>
      {items.map((item) => (
        <View key={item.id} style={{ flexDirection: 'row', paddingVertical: 8 }}>
          {item.images?.[0]?.thumbs?.small ? <Image source={{ uri: item.images[0].thumbs.small }} style={{ width: 64, height: 64, borderRadius: radius, marginEnd: 8 }} accessibilityIgnoresInvertColors /> : null}
          <View style={{ flex: 1 }}>
            <Text numberOfLines={2} style={{ color: colors.foreground }}>{item.name}</Text>
            <Text style={{ color: colors.foreground }}>{item.total_string ?? item.price_string}</Text>
            <View style={{ flexDirection: 'row', alignItems: 'center', gap: 8, paddingTop: 4 }}>
              {button('-', 'Decrease quantity', () => change(item, (item.quantity ?? 1) - 1))}
              <Text style={{ color: colors.foreground }}>{item.quantity}</Text>
              {button('+', 'Increase quantity', () => change(item, (item.quantity ?? 1) + 1))}
              {button('Remove', 'Remove', () => change(item, 0))}
            </View>
          </View>
        </View>
      ))}
      {failure ? <Text style={{ paddingVertical: 8 }}>{failure}</Text> : null}
      {(cart.totals ?? []).map((row: any) => (
        <View key={row.code} style={{ flexDirection: 'row', justifyContent: 'space-between', paddingVertical: 4 }}>
          <Text style={{ color: colors.foreground, fontWeight: row.code === 'total' ? '600' : 'normal' }}>{row.title}</Text>
          <Text style={{ color: colors.foreground, fontWeight: row.code === 'total' ? '600' : 'normal' }}>{row.value_string}</Text>
        </View>
      ))}
      <Pressable accessibilityRole="button" onPress={() => ctx.onAction({ type: 'open_checkout' })} style={{ marginTop: 12, padding: 12, borderRadius: radius, backgroundColor: colors.primary }}>
        <Text style={{ color: colors.primaryForeground, textAlign: 'center' }}>Checkout</Text>
      </Pressable>
    </View>
  );
}

function Feedback({ kind, product, limit, ctx }: { kind: 'reviews' | 'questions'; product: string; limit?: number; ctx: Ctx }) {
  const { data, error } = useLoad(`${kind}:${ctx.storeHost}:${product}:${limit ?? ''}`, () => loadFeedback(ctx.storeHost, kind, product, limit ?? 48));
  const { colors } = ctx.theme;
  if (error) return <Text style={{ padding: 12 }}>{error}</Text>;
  if (!data) return null;
  const title = `${kind === 'reviews' ? 'Reviews' : 'Questions'} (${data.count ?? 0})`;
  return (
    <View style={{ padding: 12 }}>
      <Text accessibilityRole="header" style={{ fontSize: 18, fontWeight: '600', color: colors.foreground }}>{title}</Text>
      {data.results.map((r: any) => kind === 'reviews' ? (
        <View key={r.id} style={{ paddingVertical: 6 }}>
          <Text style={{ color: colors.foreground }}>{`${'★'.repeat(Math.round(r.rating ?? 0))} ${r.is_anonymous ? '' : r.customer?.name ?? ''}`.trim()}</Text>
          {r.comment ? <Text style={{ color: colors.foreground }}>{r.comment}</Text> : null}
          {r.reply?.text ? <Text style={{ color: colors.foreground, paddingStart: 12 }}>{r.reply.text}</Text> : null}
        </View>
      ) : (
        <View key={r.id} style={{ paddingVertical: 6 }}>
          <Text style={{ color: colors.foreground, fontWeight: '600' }}>{r.question}</Text>
          {(r.answers ?? []).map((a: any) => <Text key={a.id} style={{ color: colors.foreground, paddingStart: 12 }}>{a.answer}</Text>)}
        </View>
      ))}
      {limit && data.count ? (
        <Pressable accessibilityRole="button" onPress={() => ctx.onAction({ type: 'open_screen', url: kind })} style={{ paddingVertical: 8 }}>
          <Text style={{ color: colors.primary }}>See all</Text>
        </Pressable>
      ) : null}
    </View>
  );
}

async function loadFeedback(storeHost: string, kind: 'reviews' | 'questions', product: string, limit: number): Promise<{ results: any[]; count?: number }> {
  const api = new ProductsApi(storefrontConfig(storeHost));
  // Both endpoints match the product id only, while open_product may name the product by slug.
  const productId = UUID.test(product) ? product : String((await api.productBySlug({ slug: product })).id);
  const request = { productId, pageSize: String(limit) };
  const page: any = kind === 'reviews' ? await api.listProductReviews(request) : await api.listProductQuestions(request);
  return { results: page?.results ?? [], count: page?.count };
}

const coverUri = (post: any): string | undefined => post?.cover?.image?.large ?? post?.cover?.image?.full_size;

// shortcut: a category filter shows the first `limit` posts, add load-more when a store needs more.
function BlogList({ limit, ctx }: { limit: number; ctx: Ctx }) {
  const api = new StorefrontApi(storefrontConfig(ctx.storeHost));
  const [category, setCategory] = useState<string>();
  const { data: categories } = useLoad(`blog-categories:${ctx.storeHost}`, () => api.listBlogCategories());
  const { data: posts, error } = useLoad(`blog-posts:${ctx.storeHost}:${limit}:${category ?? ''}`, () => api.listBlogsPosts({ pageSize: limit, ...(category && { category }) }));
  const { colors, radius } = ctx.theme;
  return (
    <View style={{ padding: 12 }}>
      <ScrollView horizontal showsHorizontalScrollIndicator={false}>
        {(categories?.results ?? []).map((c: any) => (
          <Pressable key={c.id} accessibilityRole="button" accessibilityLabel={c.name} onPress={() => setCategory(c.slug)} style={{ padding: 8, marginEnd: 8, borderRadius: radius, borderWidth: 1, borderColor: c.slug === category ? colors.primary : colors.border }}>
            <Text style={{ color: colors.foreground }}>{c.name}</Text>
          </Pressable>
        ))}
      </ScrollView>
      {error ? <Text style={{ padding: 12 }}>{error}</Text> : null}
      {(posts?.results ?? []).map((p: any) => (
        <Pressable key={p.id} accessibilityRole="button" accessibilityLabel={p.title} onPress={() => ctx.onAction({ type: 'open_blog', post: p.slug })} style={{ paddingVertical: 8 }}>
          {coverUri(p) ? <Image source={{ uri: coverUri(p) }} style={{ width: '100%', aspectRatio: 16 / 9, borderRadius: radius }} accessibilityIgnoresInvertColors /> : null}
          <Text style={{ fontSize: 16, fontWeight: '600', color: colors.foreground, paddingTop: 6 }}>{p.title}</Text>
          {p.snippet ? <Text style={{ color: colors.foreground }}>{p.snippet}</Text> : null}
        </Pressable>
      ))}
    </View>
  );
}

function BlogPostView({ slug, ctx }: { slug: string; ctx: Ctx }) {
  const { data: post, error } = useLoad(`blog:${ctx.storeHost}:${slug}`, () => new StorefrontApi(storefrontConfig(ctx.storeHost)).blogs({ slug }));
  if (error) return <Text style={{ padding: 12 }}>{error}</Text>;
  if (!post) return null;
  return (
    <View>
      {coverUri(post) ? <Image source={{ uri: coverUri(post) }} style={{ width: '100%', aspectRatio: 16 / 9 }} accessibilityIgnoresInvertColors /> : null}
      <Article title={post.title} html={post.content} ctx={ctx} />
    </View>
  );
}

function PageView({ slug, ctx }: { slug: string; ctx: Ctx }) {
  const { data: page, error } = useLoad(`page:${ctx.storeHost}:${slug}`, () => new StorefrontApi(storefrontConfig(ctx.storeHost)).pages({ slug }));
  if (error) return <Text style={{ padding: 12 }}>{error}</Text>;
  return page ? <Article title={page.title} html={typeof page.content === 'string' ? page.content : ''} ctx={ctx} /> : null;
}

function Article({ title, html, ctx }: { title?: string | null; html?: string | null; ctx: Ctx }) {
  const body = html ? htmlText(html) : '';
  return (
    <View style={{ padding: 12 }}>
      {title ? <Text accessibilityRole="header" style={{ fontSize: 22, fontWeight: '600', color: ctx.theme.colors.foreground }}>{title}</Text> : null}
      {body ? <Text style={{ color: ctx.theme.colors.foreground, paddingTop: 8 }}>{body}</Text> : null}
    </View>
  );
}

function Faqs({ ctx }: { ctx: Ctx }) {
  const { data, error } = useLoad(`faqs:${ctx.storeHost}`, () => new StorefrontApi(storefrontConfig(ctx.storeHost)).pages({ slug: 'faqs' }));
  const { colors } = ctx.theme;
  if (error) return <Text style={{ padding: 12 }}>{error}</Text>;
  const items: any[] = Array.isArray(data?.content) ? data.content : [];
  return (
    <View style={{ padding: 12 }}>
      {items.map((f) => (
        <View key={f.id} style={{ paddingVertical: 6 }}>
          <Text style={{ fontWeight: '600', color: colors.foreground }}>{f.question}</Text>
          <Text style={{ color: colors.foreground }}>{htmlText(f.answer ?? '')}</Text>
        </View>
      ))}
    </View>
  );
}

function ShippingPayment({ ctx }: { ctx: Ctx }) {
  const { data, error } = useLoad(`shipping-payment:${ctx.storeHost}`, () => new StorefrontApi(storefrontConfig(ctx.storeHost)).shippingPayment());
  const { colors } = ctx.theme;
  if (error) return <Text style={{ padding: 12 }}>{error}</Text>;
  if (!data) return null;
  const header = (title: string) => <Text accessibilityRole="header" style={{ fontSize: 18, fontWeight: '600', color: colors.foreground, paddingTop: 12 }}>{title}</Text>;
  const line = (key: string, text: string, bold = false) => <Text key={key} style={{ color: colors.foreground, fontWeight: bold ? '600' : 'normal', paddingTop: bold ? 6 : 0 }}>{text}</Text>;
  const { shipping, payment, banks } = shippingPayment(data, ctx.language);
  return (
    <View style={{ padding: 12 }}>
      {header('Shipping')}
      {shipping.flatMap((m, i) => [line(`s${i}`, m.name, true), ...m.lines.map((l, j) => line(`s${i}.${j}`, l))])}
      {header('Payment')}
      {payment.flatMap((m, i) => [line(`p${i}`, m.name, true), ...(m.fee ? [line(`p${i}f`, m.fee)] : [])])}
      {banks.length ? header('Bank accounts') : null}
      {banks.flatMap((b, i) => [line(`b${i}`, b.bank, true), ...[b.name, b.account, b.iban].filter(Boolean).map((l, j) => line(`b${i}.${j}`, l))])}
    </View>
  );
}

function shippingPayment(data: any, language: string) {
  const costLine = (title: string | undefined, amount: string) => `${title ?? ''} ${amount}`.trim();
  return {
    shipping: (data.shipping_methods ?? []).map((m: any) => ({
      name: localize(m.name, language) ?? '',
      lines: [
        ...(m.cost ?? []).map((c: any) => costLine(c.title, c.cost_string)),
        ...(m.cod_fee ?? []).filter((c: any) => c.is_cod_enabled).map((c: any) => costLine(`Cash on delivery ${c.title ?? ''}`.trim(), c.cod_fee_string)),
      ],
    })) as { name: string; lines: string[] }[],
    payment: (data.payment_methods ?? []).filter((m: any) => m.enabled).map((m: any) => ({ name: localize(m.name, language) ?? '', fee: m.fees ? m.fees_string : '' })) as { name: string; fee: string }[],
    banks: (data.banks ?? []).filter((b: any) => b.is_visible).map((b: any) => ({ bank: b.bank?.name ?? '', name: b.beneficiary_name ?? '', account: b.account_number ?? '', iban: b.iban ?? '' })) as { bank: string; name: string; account: string; iban: string }[],
  };
}
