import 'dart:async';
import 'dart:convert';

import 'package:built_value/json_object.dart';
import 'package:dio/dio.dart';
// ignore: deprecated_member_use, Flutter 3.47+ moved it to material_ui; older Flutter has only this one.
import 'package:flutter/material.dart';

import 'cart.dart';
import 'generated/generated.dart' hide Image, Theme;
import 'kit.dart';
import 'kit_pages.dart';

part 'screen_blocks.dart';
part 'screen_more.dart';

Color? _hexColor(String css) {
  var h = css.startsWith('#') ? css.substring(1) : css;
  if (h.length <= 4) h = h.split('').map((c) => '$c$c').join();
  final v = int.tryParse(h, radix: 16);
  if (v == null) return null;
  return switch (h.length) {
    6 => Color(0xFF000000 | v),
    8 => Color((v >> 8) | ((v & 0xFF) << 24)),
    _ => null,
  };
}

/// A screen JSON that cannot be rendered: not an object, no `version: 1`, or no `blocks`.
class ZidScreenException implements Exception {
  ZidScreenException(this.message);

  final String message;

  @override
  String toString() => 'ZidScreenException: $message';
}

final _uuid = RegExp(
  r'^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$',
  caseSensitive: false,
);

/// A built-in page (spec/kit/pages) as a parsed screen.
ZidScreen kitPage(String name) {
  final json = kitPagesJson[name];
  if (json == null) throw ZidScreenException('unknown kit page $name');
  return ZidScreen.parse(json);
}

/// One action a block can carry (spec/screens/screen.v1.schema.json, `action`).
class ZidAction {
  ZidAction.fromJson(Map<String, Object?> json)
    : type = json['type'] as String,
      product = json['product'] as String?,
      category = json['category'] as String?,
      brand = json['brand'] as String?,
      post = json['post'] as String?,
      page = json['page'] as String?,
      url = json['url'] as String?,
      query = json['query'] as String?,
      quantity = (json['quantity'] as num?)?.toInt() ?? 1,
      external = (json['external'] as bool?) ?? false;

  final String type;
  final String? product;
  final String? category;
  final String? brand;
  final String? post;
  final String? page;
  final String? url;
  final String? query;
  final int quantity;
  final bool external;
}

/// A builder screen: an ordered list of blocks the app renders. Zid stores none.
class ZidScreen {
  ZidScreen.fromJson(Object? json) : blocks = [] {
    if (json is! Map) throw ZidScreenException('a screen is a JSON object');
    if (json['version'] != 1) {
      throw ZidScreenException('version ${json['version']} is not 1');
    }
    final raw = json['blocks'];
    if (raw is! List) throw ZidScreenException('blocks is not a list');
    title = json['title'];
    for (final block in raw) {
      if (block is! Map) continue;
      if (!blockTypes.contains(block['type'])) {
        debugPrint('ZidScreen: skipped unknown block ${block['type']}');
        continue;
      }
      if (!_valid(block)) {
        debugPrint('ZidScreen: skipped invalid ${block['type']} block $block');
        continue;
      }
      blocks.add(block);
    }
  }

  ZidScreen.parse(String source) : this.fromJson(jsonDecode(source));

  static const Set<String> blockTypes = {
    'text',
    'image',
    'banner',
    'product_grid',
    'category_list',
    'brand_list',
    'product_detail',
    'cart_button',
    'cart',
    'reviews',
    'questions',
    'links',
    'blog_list',
    'blog_post',
    'page',
    'faqs',
    'shipping_payment',
    'testimonials',
  };

  static bool _valid(Map block) => _tagged(_blocks, block);

  static List<Map> _slides(Map block) => (block['slides'] as List).cast<Map>();

  static bool _str(Object? v) => v is String;
  static bool _ref(Object? v) => v is String && v.isNotEmpty;
  static bool _bool(Object? v) => v is bool;
  static bool _https(Object? v) =>
      v is String && RegExp(r'^https://\S+$').hasMatch(v);
  static bool _positive(Object? v) => v is num && v > 0;
  static bool _categoryIds(Object? v) =>
      v is String && RegExp(r'^[0-9]+(,[0-9]+)*$').hasMatch(v);
  static bool Function(Object?) _int(int min, [int max = 1 << 31]) =>
      (v) => v is num && v == v.roundToDouble() && v >= min && v <= max;
  static bool Function(Object?) _oneOf(List<String> values) =>
      (v) => values.contains(v);
  static bool _text(Object? v) =>
      (v is String && v.isNotEmpty) ||
      (v is Map &&
          v.isNotEmpty &&
          v.entries.every(
            (e) =>
                e.key is String &&
                RegExp(r'^[a-z]{2}$').hasMatch(e.key as String) &&
                _ref(e.value),
          ));
  static bool Function(Object?) _fits(
    Map<String, bool Function(Object?)> shape, [
    List<String> required = const [],
  ]) =>
      (v) =>
          v is Map &&
          required.every((k) => v[k] != null) &&
          v.entries.every(
            (e) =>
                shape.containsKey(e.key) &&
                (e.value == null || shape[e.key]!(e.value)),
          );
  static bool Function(Object?) _list(bool Function(Object?) item) =>
      (v) => v is List && v.isNotEmpty && v.every(item);
  static bool _tagged(
    Map<String, (Map<String, bool Function(Object?)>, List<String>)> table,
    Object? v,
  ) {
    if (v is! Map) return false;
    final entry = table[v['type']];
    if (entry == null) return false;
    final (shape, required) = entry;
    return _fits({'type': _str, ...shape}, required)(v);
  }

  static bool _action(Object? v) => _tagged(_actions, v);

  static final _actions =
      <String, (Map<String, bool Function(Object?)>, List<String>)>{
        'open_product': ({'product': _ref}, ['product']),
        'open_category': ({'category': _ref}, ['category']),
        'open_brand': ({'brand': _ref}, ['brand']),
        'open_screen': (
          {
            'url': (v) =>
                _https(v) || (v is String && RegExp(r'^[^\s:]+$').hasMatch(v)),
          },
          ['url'],
        ),
        'open_url': ({'url': _https, 'external': _bool}, ['url']),
        'open_cart': ({}, []),
        'open_checkout': ({}, []),
        'open_blog': ({'post': _ref}, ['post']),
        'open_page': ({'page': _ref}, ['page']),
        'add_to_cart': ({'product': _ref, 'quantity': _int(1)}, ['product']),
        'search': ({'query': _str}, []),
      };

  static final _blocks =
      <String, (Map<String, bool Function(Object?)>, List<String>)>{
        'text': (
          {
            'text': _text,
            'style': _oneOf(['title', 'subtitle', 'body', 'caption']),
            'align': _oneOf(['start', 'center', 'end']),
            'action': _action,
          },
          ['text'],
        ),
        'image': (
          {
            'src': _https,
            'alt': _text,
            'aspect_ratio': _positive,
            'action': _action,
          },
          ['src'],
        ),
        'banner': (
          {
            'slides': _list(
              _fits(
                {
                  'image': _https,
                  'alt': _text,
                  'title': _text,
                  'subtitle': _text,
                  'action': _action,
                },
                ['image'],
              ),
            ),
            'aspect_ratio': _positive,
            'autoplay_seconds': _positive,
          },
          ['slides'],
        ),
        'product_grid': (
          {
            'title': _text,
            'source': _fits({
              'categories': _categoryIds,
              'q': _str,
              'brand': (v) => v is String && _uuid.hasMatch(v),
              'sort_by': _oneOf([
                'popularity_order',
                'price',
                'display_order',
                'created_at',
              ]),
              'order': _oneOf(['asc', 'desc']),
              'on_sale': _bool,
              'availability': _oneOf(['in_stock', 'out_of_stock']),
            }),
            'limit': _int(1, 48),
            'layout': _oneOf(['grid', 'carousel']),
            'columns': _int(1, 4),
            'action': _action,
          },
          [],
        ),
        'category_list': (
          {
            'title': _text,
            'parent': _ref,
            'ids': _categoryIds,
            'layout': _oneOf(['grid', 'carousel', 'list']),
            'columns': _int(1, 4),
          },
          [],
        ),
        'brand_list': (
          {
            'title': _text,
            'layout': _oneOf(['grid', 'carousel', 'list']),
            'columns': _int(1, 4),
          },
          [],
        ),
        'product_detail': ({'product': _ref}, []),
        'cart_button': (
          {
            'label': _text,
            'placement': _oneOf(['inline', 'floating']),
          },
          [],
        ),
        'cart': ({}, []),
        'reviews': ({'limit': _int(1, 48)}, []),
        'questions': ({'limit': _int(1, 48)}, []),
        'links': (
          {
            'title': _text,
            'items': _list(
              _fits(
                {'label': _text, 'icon': _https, 'action': _action},
                ['label', 'action'],
              ),
            ),
          },
          ['items'],
        ),
        'blog_list': ({'limit': _int(1, 48)}, []),
        'blog_post': ({'post': _ref}, []),
        'page': ({'page': _ref}, []),
        'faqs': ({}, []),
        'shipping_payment': ({}, []),
        'testimonials': (
          {
            'title': _text,
            'items': _list(
              _fits(
                {'text': _text, 'name': _text, 'rating': _int(1, 5)},
                ['text'],
              ),
            ),
          },
          ['items'],
        ),
      };

  /// The blocks this SDK renders, in order. A block it does not know is skipped.
  final List<Map> blocks;

  Object? title;

  /// The block's text in [language], then in English, then in the first language it carries.
  static String? text(Object? value, {String? language}) {
    if (value is String) return value;
    if (value is! Map || value.isEmpty) return null;
    final pick = value[language] ?? value['en'] ?? value.values.first;
    return pick is String ? pick : null;
  }
}

/// Renders a [ZidScreen] from the storefront API. Every shopper action goes to [onAction]; the app
/// decides what `open_product`, `open_cart`, `search` and the rest mean in its own navigation.
class ZidScreenView extends StatelessWidget {
  const ZidScreenView({
    super.key,
    required this.screen,
    required this.client,
    this.onAction,
    this.language,
    this.product,
    this.category,
    this.brand,
    this.query,
    this.post,
    this.page,
    this.cartChanged,
    this.theme,
    this.onCartChange,
  });

  final ZidScreen screen;
  final ZidMobileSdks client;
  final void Function(ZidAction action)? onAction;
  final String? language;

  /// The product slug, category, brand, search text, blog post slug and page slug the screen
  /// was opened for.
  final String? product;
  final String? category;
  final String? brand;
  final String? query;
  final String? post;
  final String? page;

  /// Notify it after the app changes the cart, so every cart_button reloads its count.
  final Listenable? cartChanged;

  /// Colors and card columns, from [readTheme]; null means its defaults.
  final KitTheme? theme;

  /// Called after the cart block changed a quantity, with the add or remove event, the
  /// item and the quantity changed, so the app can forward it to the scripts bridge.
  final void Function(ScriptsEvent event, CartProduct item, int quantity)?
  onCartChange;

  @override
  Widget build(BuildContext context) {
    final colors = (theme ?? readTheme(null)).colors;
    final base = Theme.of(context);
    Color pick(String key, Color fallback) =>
        _hexColor(colors[key] ?? '') ?? fallback;
    final background = pick('background', base.colorScheme.surface);
    final foreground = pick('foreground', base.colorScheme.onSurface);
    return Theme(
      data: base.copyWith(
        colorScheme: base.colorScheme.copyWith(
          primary: pick('primary', base.colorScheme.primary),
          onPrimary: pick('primaryForeground', base.colorScheme.onPrimary),
          surface: background,
          onSurface: foreground,
        ),
        // Block text takes its color from textTheme, not onSurface.
        textTheme: base.textTheme.apply(
          bodyColor: foreground,
          displayColor: foreground,
        ),
      ),
      child: Material(
        color: background,
        child: Builder(
          builder: (context) => ListView(
            children: [
              for (final block in screen.blocks)
                KeyedSubtree(
                  // The product, category, brand, query, post and page are in the key, so changing one reloads a mounted page's blocks.
                  key: ValueKey((
                    block,
                    product,
                    category,
                    brand,
                    query,
                    post,
                    page,
                  )),
                  child: _block(context, block),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _block(BuildContext context, Map block) {
    switch (block['type']) {
      case 'text':
        return Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
          child: _tappable(
            _action(block['action']),
            Text(
              ZidScreen.text(block['text'], language: language) ?? '',
              style: _textStyle(context, block['style'] as String?),
              textAlign: _align(block['align'] as String?),
            ),
          ),
        );
      case 'image':
        return _tappable(
          _action(block['action']),
          _image(
            block['src'] as String,
            block['aspect_ratio'] as num?,
            alt: ZidScreen.text(block['alt'], language: language),
          ),
        );
      case 'testimonials':
        return _Testimonials(block: block, language: language, theme: theme);
      case 'banner':
        return _Banner(block: block, language: language, onAction: _emit);
      case 'product_grid':
        return _ProductGrid(
          block: block,
          client: client,
          language: language,
          category: category,
          brand: brand,
          query: query,
          cardColumns: (theme ?? readTheme(null)).cardColumns,
          onAction: _emit,
        );
      case 'category_list':
        return _CategoryList(
          block: block,
          client: client,
          language: language,
          onAction: _emit,
        );
      case 'brand_list':
        return _BrandList(
          block: block,
          client: client,
          language: language,
          onAction: _emit,
        );
      case 'product_detail':
        return _ProductDetail(
          block: block,
          client: client,
          slug: (block['product'] as String?) ?? product,
          language: language,
          onAction: _emit,
        );
      case 'cart_button':
        return _CartButton(
          block: block,
          client: client,
          language: language,
          onAction: _emit,
          cartChanged: cartChanged,
        );
      case 'cart':
        return _CartView(
          client: client,
          onAction: _emit,
          onCartChange: onCartChange,
        );
      case 'reviews':
      case 'questions':
        return product == null
            ? const SizedBox.shrink()
            : _Feedback(
                kind: block['type'] as String,
                limit: (block['limit'] as num?)?.toInt(),
                product: product!,
                client: client,
                onAction: _emit,
              );
      case 'links':
        return _Links(block: block, language: language, onAction: _emit);
      case 'blog_list':
        return _BlogList(block: block, client: client, onAction: _emit);
      case 'blog_post':
        final post = (block['post'] as String?) ?? this.post;
        return post == null
            ? const SizedBox.shrink()
            : _BlogPostView(client: client, slug: post);
      case 'page':
        final page = (block['page'] as String?) ?? this.page;
        return page == null
            ? const SizedBox.shrink()
            : _PageView(client: client, slug: page);
      case 'faqs':
        return _Faqs(client: client);
      case 'shipping_payment':
        return _ShippingPayment(client: client, language: language);
      default:
        return const SizedBox.shrink();
    }
  }

  void _emit(ZidAction action) => onAction?.call(action);

  ZidAction? _action(Object? json) =>
      json is Map ? ZidAction.fromJson(json.cast<String, Object?>()) : null;

  Widget _tappable(ZidAction? action, Widget child) => action == null
      ? child
      : GestureDetector(onTap: () => _emit(action), child: child);

  static TextStyle? _textStyle(BuildContext context, String? style) {
    final theme = Theme.of(context).textTheme;
    switch (style) {
      case 'title':
        return theme.headlineSmall;
      case 'subtitle':
        return theme.titleMedium;
      case 'caption':
        return theme.bodySmall;
      default:
        return theme.bodyMedium;
    }
  }

  static TextAlign _align(String? align) => switch (align) {
    'center' => TextAlign.center,
    'end' => TextAlign.end,
    _ => TextAlign.start,
  };
}

Widget _image(String src, num? aspectRatio, {String? alt}) => AspectRatio(
  aspectRatio: (aspectRatio ?? 1).toDouble(),
  child: _network(src, alt: alt),
);

Widget _network(String src, {String? alt}) => Image.network(
  src,
  fit: BoxFit.cover,
  semanticLabel: alt,
  errorBuilder: (context, error, stack) => const SizedBox.shrink(),
);

class _Banner extends StatefulWidget {
  const _Banner({required this.block, this.language, this.onAction});

  final Map block;
  final String? language;
  final _Emit? onAction;

  @override
  State<_Banner> createState() => _BannerState();
}

class _BannerState extends State<_Banner> {
  final _pages = PageController();
  Timer? _autoplay;

  @override
  void initState() {
    super.initState();
    final seconds = widget.block['autoplay_seconds'] as num?;
    final count = ZidScreen._slides(widget.block).length;
    if (seconds != null && count > 1) {
      _autoplay = Timer.periodic(
        Duration(milliseconds: (seconds * 1000).round()),
        (_) {
          if (!_pages.hasClients) return;
          final next = ((_pages.page?.round() ?? 0) + 1) % count;
          _pages.animateToPage(
            next,
            duration: const Duration(milliseconds: 400),
            curve: Curves.easeInOut,
          );
        },
      );
    }
  }

  @override
  void dispose() {
    _autoplay?.cancel();
    _pages.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final language = widget.language;
    final slides = ZidScreen._slides(widget.block);
    final ratio = (widget.block['aspect_ratio'] as num?)?.toDouble() ?? 2;
    final white = Theme.of(context).textTheme;
    return SizedBox(
      height: MediaQuery.of(context).size.width / ratio,
      child: PageView(
        controller: _pages,
        children: [
          for (final slide in slides)
            GestureDetector(
              onTap: () {
                if (slide['action'] case final Map action) {
                  widget.onAction?.call(
                    ZidAction.fromJson(action.cast<String, Object?>()),
                  );
                }
              },
              child: Stack(
                fit: StackFit.expand,
                children: [
                  _image(
                    slide['image'] as String,
                    ratio,
                    alt: ZidScreen.text(slide['alt'], language: language),
                  ),
                  Align(
                    alignment: Alignment.bottomLeft,
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (ZidScreen.text(slide['title'], language: language)
                              case final title?)
                            Text(
                              title,
                              style: white.headlineSmall?.copyWith(
                                color: Colors.white,
                              ),
                            ),
                          if (ZidScreen.text(
                                slide['subtitle'],
                                language: language,
                              )
                              case final subtitle?)
                            Text(
                              subtitle,
                              style: white.titleSmall?.copyWith(
                                color: Colors.white,
                              ),
                            ),
                        ],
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
