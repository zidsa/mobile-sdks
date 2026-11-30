import type { ListProductsRequest, ProductSource } from '../index.js';

// What a template screen was opened for: product_detail and product_grid fall back to these.
export type ScreenContext = { product?: string; category?: string; brand?: string; query?: string; post?: string; page?: string };

export function productQuery(source: ProductSource = {}, limit = 12, context: ScreenContext = {}): ListProductsRequest {
  const categories = source.categories ?? context.category;
  return {
    pageSize: String(limit),
    ...(categories && { categories }),
    ...((source.q ?? context.query) && { q: source.q ?? context.query }),
    ...((source.brand ?? context.brand) && { brand: source.brand ?? context.brand }),
    ...(source.sort_by && { sortBy: source.sort_by }),
    ...(source.order && { order: source.order }),
    ...(source.on_sale !== undefined && { onSale: String(source.on_sale) }),
    ...(source.availability && { availability: source.availability }),
  };
}

type CategoryNode = { id: number | string; slug?: string | null; sub_categories?: CategoryNode[] | null };

// The products API's `categories` filter matches ids only, while open_category may name a category by slug.
export function categoryId(tree: CategoryNode[], ref: string): string | undefined {
  for (const c of tree) {
    if (String(c.id) === ref || c.slug === ref) return String(c.id);
    const found = categoryId(c.sub_categories ?? [], ref);
    if (found) return found;
  }
  return undefined;
}
