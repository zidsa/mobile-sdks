part of 'screen.dart';

class _ProductDetail extends StatelessWidget {
  const _ProductDetail({
    required this.block,
    required this.client,
    this.slug,
    this.language,
    this.onAction,
  });

  final Map block;
  final ZidMobileSdks client;
  final String? slug;
  final String? language;
  final _Emit? onAction;

  @override
  Widget build(BuildContext context) {
    if (slug == null) return const SizedBox.shrink();
    return _Load<Response<JsonObject>>(
      load: () => client.getProductsApi().productBySlug(slug: slug!),
      builder: (context, snapshot) {
        final json = snapshot.data?.data?.value;
        if (json is! Map) {
          return snapshot.connectionState == ConnectionState.done
              ? const Padding(
                  padding: EdgeInsets.all(16),
                  child: Text('This product is not available.'),
                )
              : const Padding(
                  padding: EdgeInsets.all(16),
                  child: Center(child: CircularProgressIndicator()),
                );
        }
        final product = json;
        final images = (product['images'] as List? ?? const [])
            .map(_imageUrl)
            .whereType<String>()
            .toList();
        final price =
            product['formatted_sale_price'] ?? product['formatted_price'];
        final related = (product['related_products'] as List? ?? const [])
            .whereType<Map>()
            .toList();
        final description = switch (product['description']) {
          final String html => htmlText(html),
          _ => '',
        };
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 320,
              child: PageView(
                children: [
                  for (final image in images.isEmpty ? [null] : images)
                    image == null ? const SizedBox.shrink() : _image(image, 1),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
              child: Text(
                '${product['name'] ?? ''}',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
            ),
            if (price != null)
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 6, 16, 0),
                child: Text(
                  '$price',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: product['in_stock'] == false
                      ? null
                      : () => onAction?.call(
                          ZidAction.fromJson(<String, Object?>{
                            'type': 'add_to_cart',
                            'product': '${product['id']}',
                            'quantity': 1,
                          }),
                        ),
                  child: Text(
                    product['in_stock'] == false
                        ? 'Out of stock'
                        : 'Add to cart',
                  ),
                ),
              ),
            ),
            if (description.isNotEmpty)
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
                child: Text(description),
              ),
            if (related.isNotEmpty) ...[
              if (product['related_products_title'] case final String title
                  when title.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                  child: Text(
                    title,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
              SizedBox(
                height: 240,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: related.length,
                  separatorBuilder: (_, _) => const SizedBox(width: 12),
                  itemBuilder: (context, index) => SizedBox(
                    width: 140,
                    child: _ProductTile(
                      product: related[index],
                      onTap: () => onAction?.call(_openProduct(related[index])),
                    ),
                  ),
                ),
              ),
            ],
          ],
        );
      },
    );
  }
}

class _CartButton extends StatelessWidget {
  const _CartButton({
    required this.block,
    required this.client,
    this.language,
    this.onAction,
    this.cartChanged,
  });

  final Map block;
  final ZidMobileSdks client;
  final String? language;
  final _Emit? onAction;
  final Listenable? cartChanged;

  @override
  Widget build(BuildContext context) => _Load<int>(
    load: ZidCart(client).count,
    reload: cartChanged,
    builder: (context, snapshot) {
      final count = snapshot.data ?? 0;
      final label =
          ZidScreen.text(block['label'], language: language) ?? 'Cart';
      void open() => onAction?.call(
        ZidAction.fromJson(<String, Object?>{'type': 'open_cart'}),
      );
      final icon = Badge(
        isLabelVisible: count > 0,
        label: Text('$count'),
        child: const Icon(Icons.shopping_bag_outlined),
      );
      if (block['placement'] == 'floating') {
        return Align(
          alignment: AlignmentDirectional.centerEnd,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: FloatingActionButton.extended(
              heroTag: null,
              onPressed: open,
              icon: icon,
              label: Text(label),
            ),
          ),
        );
      }
      return Padding(
        padding: const EdgeInsets.all(16),
        child: FilledButton.tonalIcon(
          onPressed: open,
          icon: icon,
          label: Text(label),
        ),
      );
    },
  );
}

class _Links extends StatelessWidget {
  const _Links({required this.block, this.language, this.onAction});

  final Map block;
  final String? language;
  final _Emit? onAction;

  @override
  Widget build(BuildContext context) {
    final items = (block['items'] as List? ?? const []).whereType<Map>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (ZidScreen.text(block['title'], language: language)
            case final title?)
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Text(title, style: Theme.of(context).textTheme.titleMedium),
          ),
        for (final item in items)
          ListTile(
            leading: item['icon'] is String
                ? SizedBox(
                    width: 24,
                    height: 24,
                    child: Image.network(
                      item['icon'] as String,
                      errorBuilder: (context, error, stack) =>
                          const SizedBox.shrink(),
                    ),
                  )
                : null,
            title: Text(
              ZidScreen.text(item['label'], language: language) ?? '',
            ),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              final action = item['action'];
              if (action is Map) {
                onAction?.call(
                  ZidAction.fromJson(action.cast<String, Object?>()),
                );
              }
            },
          ),
      ],
    );
  }
}

class _CartView extends StatefulWidget {
  const _CartView({required this.client, this.onAction, this.onCartChange});

  final ZidMobileSdks client;
  final _Emit? onAction;
  final void Function(ScriptsEvent event, CartProduct item, int quantity)?
  onCartChange;

  @override
  State<_CartView> createState() => _CartViewState();
}

class _CartViewState extends State<_CartView> {
  late final _cart = ZidCart(widget.client);
  late Future<Cart> _future = _cart.cart();
  String? _failure;

  Future<void> _change(CartProduct item, int quantity) async {
    final id = '${item.id?.value}';
    try {
      quantity > 0
          ? await _cart.setQuantity(id, quantity)
          : await _cart.remove(id);
    } catch (e) {
      if (mounted) setState(() => _failure = '$e');
      return;
    }
    widget.onCartChange?.call(
      quantity > item.quantity
          ? ScriptsEvent.addToCart
          : ScriptsEvent.removeFromCart,
      item,
      (quantity - item.quantity).abs(),
    );
    if (mounted) {
      setState(() {
        _failure = null;
        _future = _cart.cart();
      });
    }
  }

  @override
  Widget build(BuildContext context) => FutureBuilder<Cart>(
    future: _future,
    builder: (context, snapshot) {
      if (snapshot.hasError) {
        return const Padding(
          padding: EdgeInsets.all(16),
          child: Text('The cart did not load.'),
        );
      }
      final cart = snapshot.data;
      if (cart == null) {
        return const Padding(
          padding: EdgeInsets.all(16),
          child: Center(child: CircularProgressIndicator()),
        );
      }
      final items = cart.products?.toList() ?? const <CartProduct>[];
      if (items.isEmpty) {
        return const Padding(
          padding: EdgeInsets.all(16),
          child: Text('Your cart is empty'),
        );
      }
      return Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (final item in items)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (item.images?.firstOrNull?.thumbs['small']
                        case final String src)
                      Padding(
                        padding: const EdgeInsetsDirectional.only(end: 8),
                        child: SizedBox(width: 64, child: _image(src, 1)),
                      ),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(item.name, maxLines: 2),
                          Text(item.totalString),
                          Row(
                            children: [
                              IconButton(
                                tooltip: 'Decrease quantity',
                                onPressed: () =>
                                    _change(item, item.quantity - 1),
                                icon: const Icon(Icons.remove),
                              ),
                              Text('${item.quantity}'),
                              IconButton(
                                tooltip: 'Increase quantity',
                                onPressed: () =>
                                    _change(item, item.quantity + 1),
                                icon: const Icon(Icons.add),
                              ),
                              TextButton(
                                onPressed: () => _change(item, 0),
                                child: const Text('Remove'),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            if (_failure case final String failure) Text(failure),
            for (final row in cart.totals ?? const <CartTotals>[])
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      row.title,
                      style: row.code == 'total'
                          ? const TextStyle(fontWeight: FontWeight.w600)
                          : null,
                    ),
                    Text(
                      row.valueString,
                      style: row.code == 'total'
                          ? const TextStyle(fontWeight: FontWeight.w600)
                          : null,
                    ),
                  ],
                ),
              ),
            const SizedBox(height: 12),
            FilledButton(
              onPressed: () => widget.onAction?.call(
                ZidAction.fromJson(<String, Object?>{'type': 'open_checkout'}),
              ),
              child: const Text('Checkout'),
            ),
          ],
        ),
      );
    },
  );
}

class _Feedback extends StatelessWidget {
  const _Feedback({
    required this.kind,
    required this.product,
    required this.client,
    this.limit,
    this.onAction,
  });

  final String kind;
  final String product;
  final int? limit;
  final ZidMobileSdks client;
  final _Emit? onAction;

  Future<Map> _load() async {
    final api = client.getProductsApi();
    // Both endpoints match the product id only, while open_product may name the product by slug.
    final id = _uuid.hasMatch(product)
        ? product
        : '${((await api.productBySlug(slug: product)).data?.value as Map?)?['id']}';
    final size = '${limit ?? 48}';
    final page = kind == 'reviews'
        ? await api.listProductReviews(productId: id, pageSize: size)
        : await api.listProductQuestions(productId: id, pageSize: size);
    return page.data?.value as Map? ?? const {};
  }

  @override
  Widget build(BuildContext context) => _Load<Map>(
    load: _load,
    builder: (context, snapshot) {
      final data = snapshot.data;
      if (data == null) return const SizedBox.shrink();
      final results = (data['results'] as List? ?? const []).whereType<Map>();
      final count = (data['count'] as num?)?.toInt() ?? 0;
      return Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${kind == 'reviews' ? 'Reviews' : 'Questions'} ($count)',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            for (final r in results)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: kind == 'reviews'
                      ? [
                          Text(
                            '${'★' * ((r['rating'] as num?) ?? 0).round()} ${r['is_anonymous'] == true ? '' : (r['customer'] as Map?)?['name'] ?? ''}'
                                .trim(),
                          ),
                          if (r['comment'] case final String comment
                              when comment.isNotEmpty)
                            Text(comment),
                          if ((r['reply'] as Map?)?['text']
                              case final String reply)
                            Padding(
                              padding: const EdgeInsetsDirectional.only(
                                start: 12,
                              ),
                              child: Text(reply),
                            ),
                        ]
                      : [
                          Text(
                            '${r['question'] ?? ''}',
                            style: const TextStyle(fontWeight: FontWeight.w600),
                          ),
                          for (final a
                              in (r['answers'] as List? ?? const [])
                                  .whereType<Map>())
                            Padding(
                              padding: const EdgeInsetsDirectional.only(
                                start: 12,
                              ),
                              child: Text('${a['answer'] ?? ''}'),
                            ),
                        ],
                ),
              ),
            if (limit != null && count > 0)
              TextButton(
                onPressed: () => onAction?.call(
                  ZidAction.fromJson(<String, Object?>{
                    'type': 'open_screen',
                    'url': kind,
                  }),
                ),
                child: const Text('See all'),
              ),
          ],
        ),
      );
    },
  );
}

class _BlogList extends StatefulWidget {
  const _BlogList({required this.block, required this.client, this.onAction});

  final Map block;
  final ZidMobileSdks client;
  final _Emit? onAction;

  @override
  State<_BlogList> createState() => _BlogListState();
}

class _BlogListState extends State<_BlogList> {
  String? _category;

  @override
  Widget build(BuildContext context) {
    final client = widget.client;
    final limit = (widget.block['limit'] as num?)?.toInt() ?? 48;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _Load<Response<Object>>(
          load: () => client.dio.get<Object>('/blogs-categories'),
          builder: (context, snapshot) {
            final categories = _results(snapshot.data?.data);
            if (categories.isEmpty) return const SizedBox.shrink();
            final outline = Theme.of(context).colorScheme.outline;
            final primary = Theme.of(context).colorScheme.primary;
            return SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
              child: Row(
                children: [
                  for (final category in categories)
                    Padding(
                      padding: const EdgeInsetsDirectional.only(end: 8),
                      child: Semantics(
                        label: '${category['name'] ?? ''}',
                        button: true,
                        excludeSemantics: true,
                        child: InkWell(
                          onTap: () =>
                              setState(() => _category = '${category['slug']}'),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: category['slug'] == _category
                                    ? primary
                                    : outline,
                              ),
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Text('${category['name'] ?? ''}'),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            );
          },
        ),
        KeyedSubtree(
          key: ValueKey(_category),
          child: _Load<Response<Object>>(
            // The generated list model requires pages_count, which a posts response may omit.
            // shortcut: the filter shows the first limit posts, add load-more when a store needs more.
            load: () => client.dio.get<Object>(
              '/blogs-posts',
              queryParameters: {
                'page_size': limit,
                if (_category case final String category) 'category': category,
              },
            ),
            builder: (context, snapshot) {
              if (snapshot.hasError) return _note('The posts did not load.');
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  for (final post in _results(snapshot.data?.data))
                    _blogRow(context, post),
                ],
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _blogRow(BuildContext context, Map post) {
    final title = '${post['title'] ?? ''}';
    final snippet = '${post['snippet'] ?? ''}';
    final cover = _imageUrl(post['cover']);
    return Semantics(
      label: title,
      button: true,
      excludeSemantics: true,
      child: InkWell(
        onTap: () => widget.onAction?.call(
          ZidAction.fromJson(<String, Object?>{
            'type': 'open_blog',
            'post': '${post['slug'] ?? post['id']}',
          }),
        ),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (cover != null) _image(cover, 16 / 9),
              Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Text(
                  title,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
              if (snippet.isNotEmpty) Text(snippet),
            ],
          ),
        ),
      ),
    );
  }
}

class _BlogPostView extends StatelessWidget {
  const _BlogPostView({required this.client, required this.slug});

  final ZidMobileSdks client;
  final String slug;

  @override
  Widget build(BuildContext context) => _Load<BlogPost>(
    load: () async => (await client.getStorefrontApi().blogs(slug: slug)).data!,
    builder: (context, snapshot) {
      if (snapshot.hasError) return _note('The post did not load.');
      final post = snapshot.data;
      if (post == null) return const SizedBox.shrink();
      final image = post.cover?.image;
      return _Article(
        cover: image?.large ?? image?.fullSize,
        title: post.title,
        html: post.content,
      );
    },
  );
}

class _PageView extends StatelessWidget {
  const _PageView({required this.client, required this.slug});

  final ZidMobileSdks client;
  final String slug;

  @override
  Widget build(BuildContext context) => _Load<Response<Object>>(
    load: () => client.dio.get<Object>('/pages/$slug'),
    builder: (context, snapshot) {
      if (snapshot.hasError) return _note('The page did not load.');
      final page = snapshot.data?.data;
      if (page is! Map) return const SizedBox.shrink();
      final content = page['content'];
      return _Article(
        title: '${page['title'] ?? ''}',
        html: content is String ? content : null,
      );
    },
  );
}

class _Faqs extends StatelessWidget {
  const _Faqs({required this.client});

  final ZidMobileSdks client;

  @override
  Widget build(BuildContext context) => _Load<Response<Object>>(
    load: () => client.dio.get<Object>('/pages/faqs'),
    builder: (context, snapshot) {
      if (snapshot.hasError) return _note('The FAQs did not load.');
      final page = snapshot.data?.data;
      final content = page is Map ? page['content'] : null;
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (final faq in _results(content))
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${faq['question'] ?? ''}',
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  Text(htmlText('${faq['answer'] ?? ''}')),
                ],
              ),
            ),
        ],
      );
    },
  );
}

class _ShippingPayment extends StatelessWidget {
  const _ShippingPayment({required this.client, this.language});

  final ZidMobileSdks client;
  final String? language;

  String _localized(Object? value) =>
      ZidScreen.text(value, language: language) ?? '';

  @override
  Widget build(BuildContext context) => _Load<Response<JsonObject>>(
    load: client.getStorefrontApi().shippingPayment,
    builder: (context, snapshot) {
      if (snapshot.hasError) {
        return _note('Shipping and payment did not load.');
      }
      final data = snapshot.data?.data?.value;
      if (data is! Map) return const SizedBox.shrink();
      final shipping = _results(data['shipping_methods']);
      final payment = _results(
        data['payment_methods'],
      ).where((method) => _truthy(method['enabled']));
      final banks = _results(
        data['banks'],
      ).where((bank) => _truthy(bank['is_visible']));
      return Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _header(context, 'Shipping'),
            for (final method in shipping) ...[
              _line(_localized(method['name']), bold: true),
              for (final cost in _results(method['cost']))
                _line(
                  '${cost['title'] ?? ''} ${cost['cost_string'] ?? ''}'.trim(),
                ),
              for (final cod in _results(method['cod_fee']))
                if (_truthy(cod['is_cod_enabled']))
                  _line(
                    '${'Cash on delivery ${cod['title'] ?? ''}'.trim()} '
                            '${cod['cod_fee_string'] ?? ''}'
                        .trim(),
                  ),
            ],
            _header(context, 'Payment'),
            for (final method in payment) ...[
              _line(_localized(method['name']), bold: true),
              if (_truthy(method['fees']) && _truthy(method['fees_string']))
                _line('${method['fees_string']}'),
            ],
            if (banks.isNotEmpty) ...[
              _header(context, 'Bank accounts'),
              for (final bank in banks) ...[
                _line('${(bank['bank'] as Map?)?['name'] ?? ''}', bold: true),
                for (final value in [
                  bank['beneficiary_name'],
                  bank['account_number'],
                  bank['iban'],
                ])
                  if (value is String && value.isNotEmpty) _line(value),
              ],
            ],
          ],
        ),
      );
    },
  );
}

class _Article extends StatelessWidget {
  const _Article({this.cover, this.title, this.html});

  final String? cover;
  final String? title;
  final String? html;

  @override
  Widget build(BuildContext context) {
    final body = htmlText(html ?? '');
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (cover case final String src) _image(src, 16 / 9),
        if (title case final String text when text.isNotEmpty)
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
            child: Text(text, style: Theme.of(context).textTheme.headlineSmall),
          ),
        if (body.isNotEmpty)
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
            child: Text(body),
          ),
      ],
    );
  }
}

class _Testimonials extends StatelessWidget {
  const _Testimonials({required this.block, this.language, this.theme});

  final Map block;
  final String? language;
  final KitTheme? theme;

  @override
  Widget build(BuildContext context) {
    final kit = theme ?? readTheme(null);
    final foreground = _hexColor(kit.colors['foreground'] ?? '');
    final border = _hexColor(kit.colors['border'] ?? '');
    return Padding(
      padding: const EdgeInsets.all(8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (ZidScreen.text(block['title'], language: language)
              case final title?)
            Padding(
              padding: const EdgeInsets.all(4),
              child: Semantics(
                header: true,
                child: Text(
                  title,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: foreground,
                  ),
                ),
              ),
            ),
          for (final item in (block['items'] as List).whereType<Map>())
            Container(
              margin: const EdgeInsets.symmetric(vertical: 4),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                border: border == null ? null : Border.all(color: border),
                borderRadius: BorderRadius.circular(kit.radius.toDouble()),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    ZidScreen.text(item['text'], language: language) ?? '',
                    style: TextStyle(color: foreground),
                  ),
                  if (ZidScreen.text(item['name'], language: language)
                      case final name?)
                    Text(
                      name,
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: foreground,
                      ),
                    ),
                  if (item['rating'] case final num rating
                      when rating >= 1 && rating <= 5)
                    Semantics(
                      label: '${rating.toInt()}/5',
                      excludeSemantics: true,
                      child: Text(
                        '★' * rating.toInt(),
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.primary,
                        ),
                      ),
                    ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

Widget _note(String text) =>
    Padding(padding: const EdgeInsets.all(16), child: Text(text));

Widget _header(BuildContext context, String text) => Padding(
  padding: const EdgeInsets.only(top: 12),
  child: Text(text, style: Theme.of(context).textTheme.titleMedium),
);

Widget _line(String text, {bool bold = false}) => Padding(
  padding: EdgeInsets.only(top: bold ? 4 : 0),
  child: Text(
    text,
    style: bold ? const TextStyle(fontWeight: FontWeight.w600) : null,
  ),
);

bool _truthy(Object? v) => v != null && v != false && v != '' && v != 0;
