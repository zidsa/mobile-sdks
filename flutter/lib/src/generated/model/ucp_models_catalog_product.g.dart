// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ucp_models_catalog_product.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$UcpModelsCatalogProduct extends UcpModelsCatalogProduct {
  @override
  final BuiltList<UcpModelsCatalogCategory>? categories;
  @override
  final Description description;
  @override
  final String handle;
  @override
  final String id;
  @override
  final BuiltList<Media>? media;
  @override
  final PriceRange priceRange;
  @override
  final Rating? rating;
  @override
  final String title;
  @override
  final String url;
  @override
  final BuiltList<Variant> variants;

  factory _$UcpModelsCatalogProduct([
    void Function(UcpModelsCatalogProductBuilder)? updates,
  ]) => (UcpModelsCatalogProductBuilder()..update(updates))._build();

  _$UcpModelsCatalogProduct._({
    this.categories,
    required this.description,
    required this.handle,
    required this.id,
    this.media,
    required this.priceRange,
    this.rating,
    required this.title,
    required this.url,
    required this.variants,
  }) : super._();
  @override
  UcpModelsCatalogProduct rebuild(
    void Function(UcpModelsCatalogProductBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  UcpModelsCatalogProductBuilder toBuilder() =>
      UcpModelsCatalogProductBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is UcpModelsCatalogProduct &&
        categories == other.categories &&
        description == other.description &&
        handle == other.handle &&
        id == other.id &&
        media == other.media &&
        priceRange == other.priceRange &&
        rating == other.rating &&
        title == other.title &&
        url == other.url &&
        variants == other.variants;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, categories.hashCode);
    _$hash = $jc(_$hash, description.hashCode);
    _$hash = $jc(_$hash, handle.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, media.hashCode);
    _$hash = $jc(_$hash, priceRange.hashCode);
    _$hash = $jc(_$hash, rating.hashCode);
    _$hash = $jc(_$hash, title.hashCode);
    _$hash = $jc(_$hash, url.hashCode);
    _$hash = $jc(_$hash, variants.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'UcpModelsCatalogProduct')
          ..add('categories', categories)
          ..add('description', description)
          ..add('handle', handle)
          ..add('id', id)
          ..add('media', media)
          ..add('priceRange', priceRange)
          ..add('rating', rating)
          ..add('title', title)
          ..add('url', url)
          ..add('variants', variants))
        .toString();
  }
}

class UcpModelsCatalogProductBuilder
    implements
        Builder<UcpModelsCatalogProduct, UcpModelsCatalogProductBuilder> {
  _$UcpModelsCatalogProduct? _$v;

  ListBuilder<UcpModelsCatalogCategory>? _categories;
  ListBuilder<UcpModelsCatalogCategory> get categories =>
      _$this._categories ??= ListBuilder<UcpModelsCatalogCategory>();
  set categories(ListBuilder<UcpModelsCatalogCategory>? categories) =>
      _$this._categories = categories;

  DescriptionBuilder? _description;
  DescriptionBuilder get description =>
      _$this._description ??= DescriptionBuilder();
  set description(DescriptionBuilder? description) =>
      _$this._description = description;

  String? _handle;
  String? get handle => _$this._handle;
  set handle(String? handle) => _$this._handle = handle;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  ListBuilder<Media>? _media;
  ListBuilder<Media> get media => _$this._media ??= ListBuilder<Media>();
  set media(ListBuilder<Media>? media) => _$this._media = media;

  PriceRangeBuilder? _priceRange;
  PriceRangeBuilder get priceRange =>
      _$this._priceRange ??= PriceRangeBuilder();
  set priceRange(PriceRangeBuilder? priceRange) =>
      _$this._priceRange = priceRange;

  RatingBuilder? _rating;
  RatingBuilder get rating => _$this._rating ??= RatingBuilder();
  set rating(RatingBuilder? rating) => _$this._rating = rating;

  String? _title;
  String? get title => _$this._title;
  set title(String? title) => _$this._title = title;

  String? _url;
  String? get url => _$this._url;
  set url(String? url) => _$this._url = url;

  ListBuilder<Variant>? _variants;
  ListBuilder<Variant> get variants =>
      _$this._variants ??= ListBuilder<Variant>();
  set variants(ListBuilder<Variant>? variants) => _$this._variants = variants;

  UcpModelsCatalogProductBuilder() {
    UcpModelsCatalogProduct._defaults(this);
  }

  UcpModelsCatalogProductBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _categories = $v.categories?.toBuilder();
      _description = $v.description.toBuilder();
      _handle = $v.handle;
      _id = $v.id;
      _media = $v.media?.toBuilder();
      _priceRange = $v.priceRange.toBuilder();
      _rating = $v.rating?.toBuilder();
      _title = $v.title;
      _url = $v.url;
      _variants = $v.variants.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(UcpModelsCatalogProduct other) {
    _$v = other as _$UcpModelsCatalogProduct;
  }

  @override
  void update(void Function(UcpModelsCatalogProductBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  UcpModelsCatalogProduct build() => _build();

  _$UcpModelsCatalogProduct _build() {
    _$UcpModelsCatalogProduct _$result;
    try {
      _$result =
          _$v ??
          _$UcpModelsCatalogProduct._(
            categories: _categories?.build(),
            description: description.build(),
            handle: BuiltValueNullFieldError.checkNotNull(
              handle,
              r'UcpModelsCatalogProduct',
              'handle',
            ),
            id: BuiltValueNullFieldError.checkNotNull(
              id,
              r'UcpModelsCatalogProduct',
              'id',
            ),
            media: _media?.build(),
            priceRange: priceRange.build(),
            rating: _rating?.build(),
            title: BuiltValueNullFieldError.checkNotNull(
              title,
              r'UcpModelsCatalogProduct',
              'title',
            ),
            url: BuiltValueNullFieldError.checkNotNull(
              url,
              r'UcpModelsCatalogProduct',
              'url',
            ),
            variants: variants.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'categories';
        _categories?.build();
        _$failedField = 'description';
        description.build();

        _$failedField = 'media';
        _media?.build();
        _$failedField = 'priceRange';
        priceRange.build();
        _$failedField = 'rating';
        _rating?.build();

        _$failedField = 'variants';
        variants.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'UcpModelsCatalogProduct',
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
