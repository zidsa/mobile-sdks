// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'brand.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$Brand extends Brand {
  @override
  final String? description;
  @override
  final String? displayName;
  @override
  final String id;
  @override
  final String logo;
  @override
  final String name;
  @override
  final PaginatedProducts? products;
  @override
  final int? productsCount;
  @override
  final SEO? seo;
  @override
  final String slug;
  @override
  final String url;

  factory _$Brand([void Function(BrandBuilder)? updates]) =>
      (BrandBuilder()..update(updates))._build();

  _$Brand._({
    this.description,
    this.displayName,
    required this.id,
    required this.logo,
    required this.name,
    this.products,
    this.productsCount,
    this.seo,
    required this.slug,
    required this.url,
  }) : super._();
  @override
  Brand rebuild(void Function(BrandBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  BrandBuilder toBuilder() => BrandBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is Brand &&
        description == other.description &&
        displayName == other.displayName &&
        id == other.id &&
        logo == other.logo &&
        name == other.name &&
        products == other.products &&
        productsCount == other.productsCount &&
        seo == other.seo &&
        slug == other.slug &&
        url == other.url;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, description.hashCode);
    _$hash = $jc(_$hash, displayName.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, logo.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, products.hashCode);
    _$hash = $jc(_$hash, productsCount.hashCode);
    _$hash = $jc(_$hash, seo.hashCode);
    _$hash = $jc(_$hash, slug.hashCode);
    _$hash = $jc(_$hash, url.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'Brand')
          ..add('description', description)
          ..add('displayName', displayName)
          ..add('id', id)
          ..add('logo', logo)
          ..add('name', name)
          ..add('products', products)
          ..add('productsCount', productsCount)
          ..add('seo', seo)
          ..add('slug', slug)
          ..add('url', url))
        .toString();
  }
}

class BrandBuilder implements Builder<Brand, BrandBuilder> {
  _$Brand? _$v;

  String? _description;
  String? get description => _$this._description;
  set description(String? description) => _$this._description = description;

  String? _displayName;
  String? get displayName => _$this._displayName;
  set displayName(String? displayName) => _$this._displayName = displayName;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _logo;
  String? get logo => _$this._logo;
  set logo(String? logo) => _$this._logo = logo;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  PaginatedProductsBuilder? _products;
  PaginatedProductsBuilder get products =>
      _$this._products ??= PaginatedProductsBuilder();
  set products(PaginatedProductsBuilder? products) =>
      _$this._products = products;

  int? _productsCount;
  int? get productsCount => _$this._productsCount;
  set productsCount(int? productsCount) =>
      _$this._productsCount = productsCount;

  SEOBuilder? _seo;
  SEOBuilder get seo => _$this._seo ??= SEOBuilder();
  set seo(SEOBuilder? seo) => _$this._seo = seo;

  String? _slug;
  String? get slug => _$this._slug;
  set slug(String? slug) => _$this._slug = slug;

  String? _url;
  String? get url => _$this._url;
  set url(String? url) => _$this._url = url;

  BrandBuilder() {
    Brand._defaults(this);
  }

  BrandBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _description = $v.description;
      _displayName = $v.displayName;
      _id = $v.id;
      _logo = $v.logo;
      _name = $v.name;
      _products = $v.products?.toBuilder();
      _productsCount = $v.productsCount;
      _seo = $v.seo?.toBuilder();
      _slug = $v.slug;
      _url = $v.url;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(Brand other) {
    _$v = other as _$Brand;
  }

  @override
  void update(void Function(BrandBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  Brand build() => _build();

  _$Brand _build() {
    _$Brand _$result;
    try {
      _$result =
          _$v ??
          _$Brand._(
            description: description,
            displayName: displayName,
            id: BuiltValueNullFieldError.checkNotNull(id, r'Brand', 'id'),
            logo: BuiltValueNullFieldError.checkNotNull(logo, r'Brand', 'logo'),
            name: BuiltValueNullFieldError.checkNotNull(name, r'Brand', 'name'),
            products: _products?.build(),
            productsCount: productsCount,
            seo: _seo?.build(),
            slug: BuiltValueNullFieldError.checkNotNull(slug, r'Brand', 'slug'),
            url: BuiltValueNullFieldError.checkNotNull(url, r'Brand', 'url'),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'products';
        _products?.build();

        _$failedField = 'seo';
        _seo?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(r'Brand', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
