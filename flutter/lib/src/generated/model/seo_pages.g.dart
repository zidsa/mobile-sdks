// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'seo_pages.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$SeoPages extends SeoPages {
  @override
  final SeoPage? blogs;
  @override
  final SeoPage? brands;
  @override
  final SeoPage? categories;
  @override
  final SeoPage? faqs;
  @override
  final SeoPage? home;
  @override
  final SeoPage? products;

  factory _$SeoPages([void Function(SeoPagesBuilder)? updates]) =>
      (SeoPagesBuilder()..update(updates))._build();

  _$SeoPages._({
    this.blogs,
    this.brands,
    this.categories,
    this.faqs,
    this.home,
    this.products,
  }) : super._();
  @override
  SeoPages rebuild(void Function(SeoPagesBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  SeoPagesBuilder toBuilder() => SeoPagesBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SeoPages &&
        blogs == other.blogs &&
        brands == other.brands &&
        categories == other.categories &&
        faqs == other.faqs &&
        home == other.home &&
        products == other.products;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, blogs.hashCode);
    _$hash = $jc(_$hash, brands.hashCode);
    _$hash = $jc(_$hash, categories.hashCode);
    _$hash = $jc(_$hash, faqs.hashCode);
    _$hash = $jc(_$hash, home.hashCode);
    _$hash = $jc(_$hash, products.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'SeoPages')
          ..add('blogs', blogs)
          ..add('brands', brands)
          ..add('categories', categories)
          ..add('faqs', faqs)
          ..add('home', home)
          ..add('products', products))
        .toString();
  }
}

class SeoPagesBuilder implements Builder<SeoPages, SeoPagesBuilder> {
  _$SeoPages? _$v;

  SeoPageBuilder? _blogs;
  SeoPageBuilder get blogs => _$this._blogs ??= SeoPageBuilder();
  set blogs(SeoPageBuilder? blogs) => _$this._blogs = blogs;

  SeoPageBuilder? _brands;
  SeoPageBuilder get brands => _$this._brands ??= SeoPageBuilder();
  set brands(SeoPageBuilder? brands) => _$this._brands = brands;

  SeoPageBuilder? _categories;
  SeoPageBuilder get categories => _$this._categories ??= SeoPageBuilder();
  set categories(SeoPageBuilder? categories) => _$this._categories = categories;

  SeoPageBuilder? _faqs;
  SeoPageBuilder get faqs => _$this._faqs ??= SeoPageBuilder();
  set faqs(SeoPageBuilder? faqs) => _$this._faqs = faqs;

  SeoPageBuilder? _home;
  SeoPageBuilder get home => _$this._home ??= SeoPageBuilder();
  set home(SeoPageBuilder? home) => _$this._home = home;

  SeoPageBuilder? _products;
  SeoPageBuilder get products => _$this._products ??= SeoPageBuilder();
  set products(SeoPageBuilder? products) => _$this._products = products;

  SeoPagesBuilder() {
    SeoPages._defaults(this);
  }

  SeoPagesBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _blogs = $v.blogs?.toBuilder();
      _brands = $v.brands?.toBuilder();
      _categories = $v.categories?.toBuilder();
      _faqs = $v.faqs?.toBuilder();
      _home = $v.home?.toBuilder();
      _products = $v.products?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SeoPages other) {
    _$v = other as _$SeoPages;
  }

  @override
  void update(void Function(SeoPagesBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SeoPages build() => _build();

  _$SeoPages _build() {
    _$SeoPages _$result;
    try {
      _$result =
          _$v ??
          _$SeoPages._(
            blogs: _blogs?.build(),
            brands: _brands?.build(),
            categories: _categories?.build(),
            faqs: _faqs?.build(),
            home: _home?.build(),
            products: _products?.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'blogs';
        _blogs?.build();
        _$failedField = 'brands';
        _brands?.build();
        _$failedField = 'categories';
        _categories?.build();
        _$failedField = 'faqs';
        _faqs?.build();
        _$failedField = 'home';
        _home?.build();
        _$failedField = 'products';
        _products?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'SeoPages',
          _$failedField,
          e.toString(),
        );
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
