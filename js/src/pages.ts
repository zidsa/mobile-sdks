export const KIT_PAGES = {
  blog: {"version":1,"blocks":[{"type":"blog_post"}]},
  blogs: {"version":1,"title":{"en":"Blog","ar":"المدونة"},"blocks":[{"type":"blog_list"}]},
  brand: {"version":1,"blocks":[{"type":"product_grid","limit":48}]},
  brands: {"version":1,"title":{"en":"Brands","ar":"العلامات التجارية"},"blocks":[{"type":"brand_list","layout":"grid"}]},
  cart: {"version":1,"title":{"en":"Cart","ar":"السلة"},"blocks":[{"type":"cart"}]},
  categories: {"version":1,"title":{"en":"Categories","ar":"التصنيفات"},"blocks":[{"type":"category_list","layout":"grid"}]},
  category: {"version":1,"blocks":[{"type":"product_grid","limit":48}]},
  faqs: {"version":1,"title":{"en":"FAQs","ar":"الأسئلة الشائعة"},"blocks":[{"type":"faqs"}]},
  not_found: {"version":1,"blocks":[{"type":"text","text":{"en":"Page not found","ar":"الصفحة غير موجودة"},"style":"title","align":"center"},{"type":"text","text":{"en":"The page you are looking for does not exist.","ar":"الصفحة التي تبحث عنها غير موجودة."},"align":"center"},{"type":"text","text":{"en":"Back to home","ar":"العودة إلى الرئيسية"},"align":"center","action":{"type":"open_screen","url":"home"}}]},
  page: {"version":1,"blocks":[{"type":"page"}]},
  product: {"version":1,"blocks":[{"type":"product_detail"},{"type":"reviews","limit":3},{"type":"questions","limit":3},{"type":"cart_button","placement":"floating"}]},
  products: {"version":1,"title":{"en":"Products","ar":"المنتجات"},"blocks":[{"type":"product_grid","limit":48}]},
  questions: {"version":1,"title":{"en":"Questions","ar":"الأسئلة"},"blocks":[{"type":"questions"}]},
  reviews: {"version":1,"title":{"en":"Reviews","ar":"التقييمات"},"blocks":[{"type":"reviews"}]},
  shipping_payment: {"version":1,"title":{"en":"Shipping & Payment","ar":"الشحن والدفع"},"blocks":[{"type":"shipping_payment"}]},
} as const;

export type KitPageName = keyof typeof KIT_PAGES;
