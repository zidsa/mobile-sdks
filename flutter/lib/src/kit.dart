import 'dart:convert';

import 'screen.dart';

const _colorDefaults = <String, String>{
  'primary': '#0B0A09',
  'primaryForeground': '#FFFFFF',
  'secondary': '#F6F5F4',
  'accent': '#A89C90',
  'background': '#FFFFFF',
  'foreground': '#0B0A09',
  'muted': '#545352',
  'border': '#B5B5B5',
  'input': '#545352',
  'ring': '#0B0A09',
};

class Gifting {
  const Gifting({
    required this.cartPage,
    required this.productPage,
    required this.addToCartPopup,
  });

  final bool cartPage;
  final bool productPage;
  final bool addToCartPopup;
}

class KitTheme {
  const KitTheme({
    required this.colors,
    required this.fontFamily,
    required this.radius,
    required this.cardColumns,
    required this.cardImageAspectRatio,
    required this.gifting,
  });

  final Map<String, String> colors;
  final String fontFamily;
  final num radius;
  final int cardColumns;
  final String cardImageAspectRatio;
  final Gifting gifting;
}

final _hex = RegExp(r'^#[0-9a-f]{3,8}$', caseSensitive: false);
final _upper = RegExp('[A-Z]');
final _jinja = RegExp(r'\.jinja$');

String _snake(String camel) =>
    camel.replaceAllMapped(_upper, (m) => '_${m[0]!.toLowerCase()}');

num? _number(Object? v) => switch (v) {
  num n => n,
  bool b => b ? 1 : 0,
  String s => s.trim().isEmpty ? 0 : num.tryParse(s.trim()),
  _ => null,
};

bool _flag(Object? v, bool fallback) {
  if (v == true || v == 'true' || v == 1 || v == '1') return true;
  if (v == false || v == 'false' || v == 0 || v == '0') return false;
  return fallback;
}

String _ratio(Object? v) =>
    v == 'portrait' || v == 'square' || v == 'adapt' ? v as String : 'adapt';

/// Theme from a `GET /template-settings` response. Keys and defaults are Growth's layout.schema.json.
KitTheme readTheme(Object? templateSettings) {
  final s = templateSettings is Map && templateSettings['settings'] is Map
      ? templateSettings['settings'] as Map
      : const <Object?, Object?>{};
  final colors = Map.of(_colorDefaults);
  for (final key in _colorDefaults.keys) {
    final v = s['theme_${_snake(key)}'];
    if (v is String && _hex.hasMatch(v)) colors[key] = v;
  }
  final rawRadius = s['theme_radius'];
  final radius = _number(rawRadius);
  final columns = _number(s['product_card_columns_mobile']);
  final font = s['font_family'];
  return KitTheme(
    colors: colors,
    fontFamily: font is String && font.isNotEmpty
        ? font.replaceAll('+', ' ')
        : 'IBM Plex Sans Arabic',
    radius:
        rawRadius != null && radius != null && radius.isFinite && radius >= 0
        ? radius
        : 4,
    cardColumns: columns != null && (columns == 1 || columns == 2)
        ? columns.toInt()
        : 2,
    cardImageAspectRatio: _ratio(s['product_card_image_aspect_ratio']),
    gifting: Gifting(
      cartPage: _flag(s['gifting_cart_page'], true),
      productPage: _flag(s['gifting_product_page'], true),
      addToCartPopup: _flag(s['gifting_add_to_cart_popup'], true),
    ),
  );
}

/// A template-settings component's section type: `meta.type`, else the Growth section file name.
String? sectionType(Object? component) {
  if (component is! Map) return null;
  final meta = component['meta'];
  final type = meta is Map ? meta['type'] : null;
  if (type is String && type.isNotEmpty) return type;
  final template = component['template'];
  if (template is! String) return null;
  final name = template.split('/').last.replaceFirst(_jinja, '');
  return name.isEmpty ? null : name;
}

R? sectionRenderer<R>(Map<String, R> registry, Object? component) {
  final type = sectionType(component);
  return type != null && registry.containsKey(type) ? registry[type] : null;
}

final _httpsUrl = RegExp(r'^https://\S+$');
final _digits = RegExp(r'^[0-9]+$');

const _urlActions = <String, (String, String)>{
  'products': ('open_product', 'product'),
  'categories': ('open_category', 'category'),
  'brands': ('open_brand', 'brand'),
  'blogs': ('open_blog', 'post'),
  'pages': ('open_page', 'page'),
};

/// A storefront link from template settings as a screen action: store paths open native pages, https opens a WebView.
Map<String, Object?>? urlAction(Object? url) {
  if (url is! String) return null;
  final u = url.trim();
  if (_httpsUrl.hasMatch(u)) return {'type': 'open_url', 'url': u};
  if (!u.startsWith('/')) return null;
  final parts = u
      .split(RegExp('[?#]'))
      .first
      .split('/')
      .where((part) => part.isNotEmpty)
      .toList();
  final section = parts.isEmpty ? null : parts.first;
  final ref = parts.length > 1 ? parts[1] : null;
  if (section == 'cart' && ref == null) return {'type': 'open_cart'};
  if (section == 'products' && ref == null) {
    return {'type': 'open_screen', 'url': 'products'};
  }
  final action = _urlActions[section];
  return ref != null && action != null
      ? {'type': action.$1, action.$2: ref}
      : null;
}

String? _str(Object? v) => v is String && v.trim().isNotEmpty ? v.trim() : null;

String? _https(List<Object?> values) {
  for (final v in values) {
    final s = _str(v);
    if (s != null && _httpsUrl.hasMatch(s)) return s;
  }
  return null;
}

List<Map> _list(Object? v) =>
    v is List ? v.whereType<Map>().toList() : const [];

List<Map> _title(Object? text) {
  final s = _str(text);
  return s == null
      ? const []
      : [
          {'type': 'text', 'text': s, 'style': 'title'},
        ];
}

List<Map> _slideBlocks(List<Map> items, [num? autoplay]) {
  final withImage = [
    for (final item in items)
      if (_https([item['background_image_mobile'], item['background_image']]) !=
          null)
        item,
  ];
  final blocks = <Map>[];
  if (withImage.isNotEmpty) {
    blocks.add({
      'type': 'banner',
      'autoplay_seconds': ?autoplay,
      'slides': [
        for (final item in withImage)
          {
            'image': _https([
              item['background_image_mobile'],
              item['background_image'],
            ]),
            'title': ?_str(item['heading'] ?? item['title']),
            'subtitle': ?_str(item['description']),
            'action': ?urlAction(item['button_url']),
          },
      ],
    });
  }
  for (final item in items) {
    if (withImage.contains(item)) continue;
    final action = urlAction(item['button_url']);
    final label = _str(item['button_text']);
    blocks.addAll([
      ..._title(item['heading'] ?? item['title']),
      if (_str(item['description']) case final description?)
        {'type': 'text', 'text': description},
      if (action != null && label != null)
        {
          'type': 'links',
          'items': [
            {'label': label, 'action': action},
          ],
        },
    ]);
  }
  return blocks;
}

String? _param(String query, String name) {
  for (final pair in query.split('&')) {
    final equals = pair.indexOf('=');
    if ((equals < 0 ? pair : pair.substring(0, equals)) == name) {
      return equals < 0 ? '' : pair.substring(equals + 1);
    }
  }
  return null;
}

const _sorts = ['popularity_order', 'price', 'display_order', 'created_at'];

List<Map> _products(Map s) {
  final p = s['products'] is Map ? s['products'] as Map : const {};
  final url = _str(p['url']) ?? '';
  final parts = url.split('?');
  final path = parts.first;
  final category = RegExp(
    r'^/categories/(\d+)(/|$)',
  ).firstMatch(path)?.group(1);
  if (category == null && path != '/products') return const [];
  final sort = _param(parts.length > 1 ? parts[1] : '', 'sort_by') ?? '';
  final sortBy = sort.startsWith('-') ? sort.substring(1) : sort;
  final size = _number(p['page_size']);
  final more = _flag(s['display_more'], false) ? urlAction(url) : null;
  return [
    {
      'type': 'product_grid',
      'title': ?_str(s['title']),
      'source': {
        'categories': ?category,
        if (_sorts.contains(sortBy)) 'sort_by': sortBy,
        if (_sorts.contains(sortBy))
          'order': sort.startsWith('-') ? 'desc' : 'asc',
      },
      'limit': size != null && size == size.roundToDouble() && size > 0
          ? (size > 48 ? 48 : size.toInt())
          : 12,
      if (s['layout'] == 'carousel')
        'layout': 'carousel'
      else if (s['layout'] == 'list')
        'columns': 1,
      'action': ?more,
    },
  ];
}

List<Map> _carousel(Map s) {
  final delay = _number(s['autoplay_delay']);
  return _slideBlocks(
    _list(s['slides']),
    _flag(s['autoplay_enabled'], false) && delay != null && delay > 0
        ? delay / 1000
        : null,
  );
}

List<Map> _gallery(Map s) {
  final items = [
    for (final item in _list(s['gallery']))
      if (_https([item['src_mobile'], item['src']]) != null) item,
  ];
  if (items.isEmpty) return const [];
  return [
    ..._title(s['title']),
    {
      'type': 'banner',
      'slides': [
        for (final item in items)
          {
            'image': _https([item['src_mobile'], item['src']]),
            'alt': ?_str(item['alt']),
            'title': ?_str(item['image_title']),
            'action': ?urlAction(item['primary_button_url']),
          },
      ],
    },
  ];
}

List<Map> _partners(Map s) {
  final items = [
    for (final item in _list(s['store_partners']))
      if (_https([item['image_mobile'], item['image']]) != null) item,
  ];
  if (items.isEmpty) return const [];
  return [
    ..._title(s['title']),
    {
      'type': 'banner',
      'slides': [
        for (final item in items)
          {
            'image': _https([item['image_mobile'], item['image']]),
            'alt': ?_str(item['name']),
            'action': ?urlAction(item['url']),
          },
      ],
    },
  ];
}

List<Map> _benefits(Map s) => [
  for (final item in _list(s['store_features'])) ...[
    if (_https([item['image_mobile'], item['image']]) case final image?)
      {'type': 'image', 'src': image, 'alt': ?_str(item['title'])},
    if (_str(item['title']) case final title?)
      {'type': 'text', 'text': title, 'style': 'subtitle'},
    if (_str(item['description']) case final description?)
      {'type': 'text', 'text': description},
  ],
];

List<Map> _categories(Map s) {
  final ids = <String>[];
  for (final item in _list(s['categories'])) {
    final raw = item['category'] is Map
        ? (item['category'] as Map)['id']
        : item['category'];
    // JS String(number) prints 1.0 as '1', so whole doubles must drop their .0.
    final id = raw is num && raw == raw.roundToDouble()
        ? '${raw.toInt()}'
        : '$raw';
    if (_digits.hasMatch(id)) ids.add(id);
  }
  return ids.isEmpty
      ? const []
      : [
          {
            'type': 'category_list',
            'title': ?_str(s['title']),
            'ids': ids.join(','),
          },
        ];
}

List<Map> _testimonials(Map s) {
  final items = [
    for (final item in _list(s['testimonials']))
      if (_str(item['text']) case final text?)
        {
          'text': text,
          'name': ?_str(item['name']),
          if (item['rating'] case final num rating
              when rating == rating.roundToDouble() &&
                  rating >= 1 &&
                  rating <= 5)
            'rating': rating,
        },
  ];
  return items.isEmpty
      ? const []
      : [
          {'type': 'testimonials', 'title': ?_str(s['title']), 'items': items},
        ];
}

List<Map> _video(Map s) {
  final video = _https([s['video']]);
  if (video == null) return const [];
  final title = _str(s['title']);
  final action = {'type': 'open_url', 'url': video};
  final poster = _https([s['poster_image']]);
  if (poster != null) {
    return [
      ..._title(title),
      {'type': 'image', 'src': poster, 'alt': ?title, 'action': action},
    ];
  }
  return title == null
      ? const []
      : [
          {'type': 'text', 'text': title, 'style': 'title', 'action': action},
        ];
}

final _sections = <String, List<Map> Function(Map)>{
  'hero': (s) => _slideBlocks([s]),
  'carousel': _carousel,
  'countdown': (s) => _slideBlocks([s]),
  'call-to-action': (s) => _slideBlocks([s]),
  'gallery': _gallery,
  'partners': _partners,
  'benefits': _benefits,
  'products': _products,
  'categories': _categories,
  'testimonials': _testimonials,
  'video': _video,
  // meta.type aliases seen on published Growth home pages: carousel and hero as slider, benefits as feature.
  'slider': (s) => s['slides'] is List ? _carousel(s) : _slideBlocks([s]),
  'feature': _benefits,
};

/// The home page from `GET /template-settings?template=home`: each shown section becomes blocks, unknown or empty ones are skipped.
ZidScreen homeScreen(Object? templateSettings) {
  final components =
      templateSettings is Map && templateSettings['components'] is List
      ? templateSettings['components'] as List
      : const [];
  final blocks = <Map>[];
  for (final component in components) {
    if (component is! Map || !_flag(component['display'], true)) continue;
    final section = sectionRenderer(_sections, component);
    if (section == null) continue;
    final settings = component['settings'];
    blocks.addAll(section(settings is Map ? settings : const {}));
  }
  return ZidScreen.fromJson({'version': 1, 'blocks': blocks});
}

/// The events native pages forward. Checkout start and purchase are left out on purpose:
/// the checkout page runs its own.
enum ScriptsEvent {
  // productViewd is Vitrin's spelling in head_scripts.jinja.
  productView('product_details_event', 'productDetailsEvent', 'productViewd'),
  addToCart('add_to_cart_event', 'addToCartEvent', 'productCart'),
  removeFromCart(
    'remove_from_cart_event',
    'removeFromCartEvent',
    'productCart',
  );

  const ScriptsEvent(this.key, this.fn, this.param);

  final String key;
  final String fn;
  final String param;
}

List<String> _strings(Object? v) => v is List
    ? [
        for (final s in v)
          if (s is String && s.isNotEmpty) s,
      ]
    : const [];

String _attr(String v) => v
    .replaceAll('&', '&amp;')
    .replaceAll('"', '&quot;')
    .replaceAll('<', '&lt;');

String _jsString(String v) => jsonEncode(v).replaceAll('<', r'\u003c');

// Vitrin prints the version with Python's str(): the API sends the decimal column as 2.0, and the web URL says `?v=2.0`.
String _version(Object? v) => v is num
    ? (v.isFinite && v == v.truncateToDouble()
          ? '${v.toInt()}.0'
          : '${v.toDouble()}')
    : v is String
    ? v
    : '';

const _pixels = [
  ('snapchat_pixel', 'SNAP_PIXEL_ID'),
  ('facebook_pixel', 'FB_PIXEL_ID'),
  ('tiktok_pixel', 'TIKTOK_PIXEL_ID'),
  ('openai_pixel', 'OPENAI_PIXEL_ID'),
];

/// The bridge page built from a `GET /scripts` response, the way Vitrin's head_scripts.jinja renders it.
/// Null when the store has nothing the bridge would run, so no WebView is ever created.
String? scriptsBridgeHtml(Object? payload, String storeUuid) {
  final scripts = payload is Map ? payload : const <Object?, Object?>{};
  final rawBundle = scripts['app_scripts_bundle'];
  final bundle = rawBundle is Map && rawBundle['scripts'] is Map
      ? rawBundle['scripts'] as Map
      : const <Object?, Object?>{};
  final params = rawBundle is Map && rawBundle['params'] is Map
      ? rawBundle['params'] as Map
      : const <Object?, Object?>{};
  final external = <String>[];
  final rawExternal = scripts['external_scripts'];
  if (rawExternal is List) {
    for (final s in rawExternal) {
      if (s is! Map) continue;
      final url = s['url'];
      if (url is! String || url.isEmpty) continue;
      external.add(
        '<script async src="${_attr('$url?v=${_version(s['version'])}&store=$storeUuid&vitrin=true')}"></script>',
      );
    }
  }
  final head = [
    ..._strings(bundle['global_head_script']),
    ..._strings(bundle['head']),
  ];
  final handlers = <String>[];
  for (final event in ScriptsEvent.values) {
    final snippets = _strings(bundle[event.key]);
    if (snippets.isEmpty) continue;
    handlers.add(
      'window.${event.fn} = function ${event.fn}(${event.param}) {\n'
      '${snippets.join('\n')}\n};',
    );
  }
  if (external.isEmpty && head.isEmpty && handlers.isEmpty) return null;
  final events = handlers.isEmpty
      ? ''
      : '<script>\n${handlers.join('\n')}\n</script>';
  // The globals Vitrin's head_scripts.jinja sets before the snippets run. shortcut: no customer and no ScCid reach the bridge, so snippets see a guest with no click id; pass them in when the app has a login.
  final pixels = [
    for (final (param, global) in _pixels)
      if (params[param] case final String id when id.isNotEmpty)
        'window.$global = ${_jsString(id)};',
  ];
  final preamble =
      '<script>window.vitrin = true;window.customerLazyLoadingStores = true;'
      'window.ScCid = null;window.store_uuid = ${_jsString(storeUuid)};'
      'window.customerAsync = Promise.resolve(null);${pixels.join()}</script>';
  return '<!doctype html><html><head><meta charset="utf-8">'
      '$preamble${external.join()}${head.join('\n')}$events'
      '</head><body></body></html>';
}

bool _truthy(Object? v) => v != null && v != false && v != '' && v != 0;

Object? _firstTruthy(List<Object?> values) {
  for (final v in values) {
    if (_truthy(v)) return v;
  }
  return null;
}

String? _name(Object? v) =>
    v is String ? v.substring(0, v.length < 50 ? v.length : 50) : null;

String? _dashed(Object? id) {
  if (id == null || id == '') return null;
  final s = '$id';
  return s.length == 32
      ? '${s.substring(0, 8)}-${s.substring(8, 12)}-${s.substring(12, 16)}-'
            '${s.substring(16, 20)}-${s.substring(20)}'
      : s;
}

Object? _firstCategory(Map<String, Object?> product) {
  final categories = product['categories'];
  final Map? c = categories is List && categories.isNotEmpty
      ? categories.first is Map
            ? categories.first as Map
            : null
      : product['category'] is Map
      ? product['category'] as Map
      : null;
  if (c == null) return null;
  final name = c['name'];
  return _truthy(name)
      ? name
      : _truthy(c['title'])
      ? c['title']
      : null;
}

/// The JavaScript that sends one native event to the matching store snippet, with Vitrin's payload shape.
String scriptsEventCall(
  ScriptsEvent event,
  Map<String, Object?> product, [
  int quantity = 1,
]) {
  final view = event == ScriptsEvent.productView;
  final arg = <String, Object?>{
    'id': _dashed(
      _firstTruthy(
        view
            ? [product['parent_id'], product['id']]
            : [product['parent_id'], product['product_id'], product['id']],
      ),
    ),
    'name': _name(product['name']),
    'price': view
        ? product['sale_price'] ?? product['price']
        : product['price'],
    'sku': product['sku'],
    'category': _firstCategory(product),
    'position': product['display_order'],
  };
  if (!view) arg['quantity'] = quantity;
  // `<` escaped so a product name can never close the script it is injected into.
  final json = jsonEncode(arg).replaceAll('<', r'\u003c');
  return 'window.${event.fn} && window.${event.fn}($json);';
}

final _blockTag = RegExp(
  r'</?(?:p|div|li|ul|ol|h[1-6]|tr|table|blockquote)\b[^>]*>|<br\b[^>]*>',
  caseSensitive: false,
);
final _anyTag = RegExp(r'<[^>]*>');
final _spaces = RegExp(r'\s+');
const _entities = [
  ('&nbsp;', ' '),
  ('&lt;', '<'),
  ('&gt;', '>'),
  ('&quot;', '"'),
  ('&#39;', "'"),
  ('&amp;', '&'),
];

/// API HTML as plain text: block tags become line breaks, other tags are dropped, the common entities decoded.
String htmlText(String html) {
  var text = html
      .replaceAll(_spaces, ' ')
      .replaceAll(_blockTag, '\n')
      .replaceAll(_anyTag, '');
  for (final (entity, char) in _entities) {
    text = text.replaceAll(entity, char);
  }
  return text
      .split('\n')
      .map((line) => line.replaceAll(_spaces, ' ').trim())
      .where((line) => line.isNotEmpty)
      .join('\n');
}
