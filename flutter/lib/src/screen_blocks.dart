part of 'screen.dart';

typedef _Emit = void Function(ZidAction action);

class _Load<T> extends StatefulWidget {
  const _Load({required this.load, required this.builder, this.reload});

  final Future<T> Function() load;
  final AsyncWidgetBuilder<T> builder;
  final Listenable? reload;

  @override
  State<_Load<T>> createState() => _LoadState<T>();
}

class _LoadState<T> extends State<_Load<T>> {
  late Future<T> _future = widget.load();

  void _again() => setState(() {
    _future = widget.load();
  });

  @override
  void initState() {
    super.initState();
    widget.reload?.addListener(_again);
  }

  @override
  void dispose() {
    widget.reload?.removeListener(_again);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) =>
      FutureBuilder<T>(future: _future, builder: widget.builder);
}

class _ProductGrid extends StatelessWidget {
  const _ProductGrid({
    required this.block,
    required this.client,
    this.language,
    this.category,
    this.brand,
    this.query,
    this.cardColumns = 2,
    this.onAction,
  });

  final Map block;
  final ZidMobileSdks client;
  final String? language;
  final String? category;
  final String? brand;
  final int cardColumns;
  final String? query;
  final _Emit? onAction;

  @override
  Widget build(BuildContext context) {
    final source =
        (block['source'] as Map?)?.cast<String, Object?>() ??
        const <String, Object?>{};
    final limit = (block['limit'] as num?)?.toInt() ?? 12;
    final columns = (block['columns'] as num?)?.toInt() ?? cardColumns;
    final brandRef = (source['brand'] as String?) ?? brand;
    final search = (source['q'] as String?) ?? query;
    Future<Response<JsonObject>?> load() async {
      var productBrand = brandRef;
      if (productBrand != null && !_uuid.hasMatch(productBrand)) {
        // The products API's `brand` filter matches ids only, while open_brand may name a brand by slug.
        productBrand = (await client.getBrandsApi().brandDetails(
          slug: productBrand,
        )).data?.id;
      }
      var productCategories = (source['categories'] as String?) ?? category;
      if (productCategories != null &&
          !RegExp(r'^\d+(,\d+)*$').hasMatch(productCategories)) {
        // The products API's `categories` filter matches ids only, while open_category may name a category by slug.
        final tree = (await client.getCategoriesApi().listCategories()).data;
        final id = _findCategory(_results(tree), productCategories)?['id'];
        if (id == null) return null;
        productCategories = '$id';
      }
      return client.getProductsApi().listProducts(
        pageSize: '$limit',
        q: search,
        sortBy: source['sort_by'] as String?,
        order: source['order'] as String?,
        categories: productCategories,
        brand: productBrand,
        onSale: switch (source['on_sale']) {
          true => 'true',
          false => 'false',
          _ => null,
        },
        availability: source['availability'] as String?,
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (ZidScreen.text(block['title'], language: language)
            case final title?)
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    title,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
                if (block['action'] case final Map action)
                  TextButton(
                    onPressed: () => onAction?.call(
                      ZidAction.fromJson(action.cast<String, Object?>()),
                    ),
                    child: const Text('See all'),
                  ),
              ],
            ),
          ),
        _Load<Response<JsonObject>?>(
          load: load,
          builder: (context, snapshot) {
            final products = _results(snapshot.data?.data);
            if (snapshot.hasError) {
              return const Padding(
                padding: EdgeInsets.all(16),
                child: Text('The products did not load.'),
              );
            }
            if (products.isEmpty) {
              return snapshot.connectionState == ConnectionState.done
                  ? const Padding(
                      padding: EdgeInsets.all(16),
                      child: Text('No products yet.'),
                    )
                  : const Padding(
                      padding: EdgeInsets.all(16),
                      child: Center(child: CircularProgressIndicator()),
                    );
            }
            if (block['layout'] == 'carousel') {
              return SizedBox(
                height: 240,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: products.length,
                  separatorBuilder: (_, _) => const SizedBox(width: 12),
                  itemBuilder: (context, index) => SizedBox(
                    width: 140,
                    child: _ProductTile(
                      product: products[index],
                      onTap: () =>
                          onAction?.call(_openProduct(products[index])),
                    ),
                  ),
                ),
              );
            }
            return GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 16),
              crossAxisCount: columns,
              childAspectRatio: 0.62,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              children: [
                for (final product in products)
                  _ProductTile(
                    product: product,
                    onTap: () => onAction?.call(_openProduct(product)),
                  ),
              ],
            );
          },
        ),
      ],
    );
  }
}

ZidAction _openProduct(Map product) => ZidAction.fromJson(<String, Object?>{
  'type': 'open_product',
  'product': '${product['slug'] ?? product['id']}',
});

List<Map> _results(Object? body) {
  final value = body is JsonObject ? body.value : body;
  if (value is List) return value.whereType<Map>().toList();
  if (value is Map && value['results'] is List) {
    return (value['results'] as List).whereType<Map>().toList();
  }
  return const [];
}

String? _imageUrl(Object? image) {
  if (image is! Map) return null;
  final sizes = image['image'];
  if (sizes is! Map) return null;
  return (sizes['large'] ?? sizes['full_size'] ?? sizes['original']) as String?;
}

String? _productImage(Map product) {
  final main = _imageUrl(product['main_image']);
  if (main != null) return main;
  final images = product['images'];
  if (images is List && images.isNotEmpty) return _imageUrl(images.first);
  return null;
}

class _ProductTile extends StatelessWidget {
  const _ProductTile({required this.product, this.onTap});

  final Map product;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final image = _productImage(product);
    return InkWell(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (image != null)
            Expanded(
              child: Image.network(
                image,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stack) =>
                    const SizedBox.shrink(),
              ),
            ),
          const SizedBox(height: 8),
          Text(
            '${product['name'] ?? ''}',
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          Text(
            '${product['formatted_sale_price'] ?? product['formatted_price'] ?? product['price'] ?? ''}',
            style: Theme.of(context).textTheme.titleSmall,
          ),
        ],
      ),
    );
  }
}

class _CategoryList extends StatelessWidget {
  const _CategoryList({
    required this.block,
    required this.client,
    this.language,
    this.onAction,
  });

  final Map block;
  final ZidMobileSdks client;
  final String? language;
  final _Emit? onAction;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      if (ZidScreen.text(block['title'], language: language) case final title?)
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
          child: Text(title, style: Theme.of(context).textTheme.titleMedium),
        ),
      _Load<Response<JsonObject>>(
        load: client.getCategoriesApi().listCategories,
        builder: (context, snapshot) {
          final tree = _results(snapshot.data?.data);
          final parent = block['parent'];
          final List<Map> categories;
          if (block['ids'] case final String ids) {
            categories = [];
            for (final id in ids.split(',')) {
              final category = _categoryById(tree, id);
              if (category != null) categories.add(category);
            }
          } else {
            categories = parent == null
                ? tree
                : _results(_findCategory(tree, '$parent')?['sub_categories']);
          }
          if (categories.isEmpty) return const SizedBox.shrink();
          void open(Map category) => onAction?.call(
            ZidAction.fromJson(<String, Object?>{
              'type': 'open_category',
              'category': '${category['slug'] ?? category['id']}',
            }),
          );
          Widget? image(Map category) =>
              switch (category['image'] ?? category['image_full_size']) {
                final String src => _network(src),
                _ => null,
              };
          Widget name(Map category) => Text(
            '${category['name'] ?? ''}',
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          );
          if (block['layout'] == 'list') {
            return Column(
              children: [
                for (final category in categories)
                  ListTile(
                    leading: switch (image(category)) {
                      final Widget picture => SizedBox.square(
                        dimension: 48,
                        child: picture,
                      ),
                      null => null,
                    },
                    title: name(category),
                    onTap: () => open(category),
                  ),
              ],
            );
          }
          final tiles = [
            for (final category in categories)
              InkWell(
                onTap: () => open(category),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Expanded(child: image(category) ?? const SizedBox()),
                    const SizedBox(height: 6),
                    name(category),
                  ],
                ),
              ),
          ];
          if (block['layout'] == 'carousel') {
            return SizedBox(
              height: 140,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: tiles.length,
                separatorBuilder: (_, _) => const SizedBox(width: 12),
                itemBuilder: (context, index) =>
                    SizedBox(width: 96, child: tiles[index]),
              ),
            );
          }
          return GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 16),
            crossAxisCount: (block['columns'] as num?)?.toInt() ?? 3,
            childAspectRatio: 0.75,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            children: tiles,
          );
        },
      ),
    ],
  );
}

class _BrandList extends StatelessWidget {
  const _BrandList({
    required this.block,
    required this.client,
    this.language,
    this.onAction,
  });

  final Map block;
  final ZidMobileSdks client;
  final String? language;
  final _Emit? onAction;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      if (ZidScreen.text(block['title'], language: language) case final title?)
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
          child: Text(title, style: Theme.of(context).textTheme.titleMedium),
        ),
      _Load<Response<PaginatedBrands>>(
        load: client.getBrandsApi().listBrands,
        builder: (context, snapshot) {
          final brands =
              snapshot.data?.data?.results.toList() ?? const <Brand>[];
          if (snapshot.hasError) {
            return const Padding(
              padding: EdgeInsets.all(16),
              child: Text('The brands did not load.'),
            );
          }
          if (brands.isEmpty) {
            return snapshot.connectionState == ConnectionState.done
                ? const Padding(
                    padding: EdgeInsets.all(16),
                    child: Text('No brands yet.'),
                  )
                : const Padding(
                    padding: EdgeInsets.all(16),
                    child: Center(child: CircularProgressIndicator()),
                  );
          }
          void open(Brand brand) => onAction?.call(
            ZidAction.fromJson(<String, Object?>{
              'type': 'open_brand',
              'brand': brand.slug,
            }),
          );
          Widget tile(Brand brand) => InkWell(
            onTap: () => open(brand),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(child: _network(brand.logo, alt: brand.name)),
                const SizedBox(height: 6),
                Text(brand.name, maxLines: 2, overflow: TextOverflow.ellipsis),
              ],
            ),
          );
          if (block['layout'] == 'list') {
            return Column(
              children: [
                for (final brand in brands)
                  ListTile(
                    leading: SizedBox.square(
                      dimension: 48,
                      child: _network(brand.logo, alt: brand.name),
                    ),
                    title: Text(brand.name),
                    onTap: () => open(brand),
                  ),
              ],
            );
          }
          if (block['layout'] == 'carousel') {
            return SizedBox(
              height: 140,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: brands.length,
                separatorBuilder: (_, _) => const SizedBox(width: 12),
                itemBuilder: (context, index) =>
                    SizedBox(width: 96, child: tile(brands[index])),
              ),
            );
          }
          return GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 16),
            crossAxisCount: (block['columns'] as num?)?.toInt() ?? 3,
            childAspectRatio: 0.75,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            children: [for (final brand in brands) tile(brand)],
          );
        },
      ),
    ],
  );
}

Map? _findCategory(List<Map> tree, String ref) {
  for (final category in tree) {
    if ('${category['id']}' == ref || category['slug'] == ref) return category;
    final found = _findCategory(_results(category['sub_categories']), ref);
    if (found != null) return found;
  }
  return null;
}

Map? _categoryById(List<Map> tree, String id) {
  for (final category in tree) {
    if ('${category['id']}' == id) return category;
    final found = _categoryById(_results(category['sub_categories']), id);
    if (found != null) return found;
  }
  return null;
}
