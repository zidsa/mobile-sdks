// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'products_models_category.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ProductsModelsCategory extends ProductsModelsCategory {
  @override
  final String? coverImage;
  @override
  final String? description;
  @override
  final int? displayOrder;
  @override
  final int id;
  @override
  final String? image;
  @override
  final String? imageFullSize;
  @override
  final String? imgAltText;
  @override
  final bool? isPublished;
  @override
  final CategoryMeta? meta;
  @override
  final BuiltList<MetaField>? metafields;
  @override
  final String? name;
  @override
  final ProductsModelsCategory? parentCategory;
  @override
  final int? parentId;
  @override
  final PaginatedProducts? products;
  @override
  final int? productsCount;
  @override
  final SEO? seo;
  @override
  final String? slug;
  @override
  final BuiltList<ProductsModelsCategory>? subCategories;
  @override
  final String? url;

  factory _$ProductsModelsCategory([
    void Function(ProductsModelsCategoryBuilder)? updates,
  ]) => (ProductsModelsCategoryBuilder()..update(updates))._build();

  _$ProductsModelsCategory._({
    this.coverImage,
    this.description,
    this.displayOrder,
    required this.id,
    this.image,
    this.imageFullSize,
    this.imgAltText,
    this.isPublished,
    this.meta,
    this.metafields,
    this.name,
    this.parentCategory,
    this.parentId,
    this.products,
    this.productsCount,
    this.seo,
    this.slug,
    this.subCategories,
    this.url,
  }) : super._();
  @override
  ProductsModelsCategory rebuild(
    void Function(ProductsModelsCategoryBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  ProductsModelsCategoryBuilder toBuilder() =>
      ProductsModelsCategoryBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ProductsModelsCategory &&
        coverImage == other.coverImage &&
        description == other.description &&
        displayOrder == other.displayOrder &&
        id == other.id &&
        image == other.image &&
        imageFullSize == other.imageFullSize &&
        imgAltText == other.imgAltText &&
        isPublished == other.isPublished &&
        meta == other.meta &&
        metafields == other.metafields &&
        name == other.name &&
        parentCategory == other.parentCategory &&
        parentId == other.parentId &&
        products == other.products &&
        productsCount == other.productsCount &&
        seo == other.seo &&
        slug == other.slug &&
        subCategories == other.subCategories &&
        url == other.url;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, coverImage.hashCode);
    _$hash = $jc(_$hash, description.hashCode);
    _$hash = $jc(_$hash, displayOrder.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, image.hashCode);
    _$hash = $jc(_$hash, imageFullSize.hashCode);
    _$hash = $jc(_$hash, imgAltText.hashCode);
    _$hash = $jc(_$hash, isPublished.hashCode);
    _$hash = $jc(_$hash, meta.hashCode);
    _$hash = $jc(_$hash, metafields.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, parentCategory.hashCode);
    _$hash = $jc(_$hash, parentId.hashCode);
    _$hash = $jc(_$hash, products.hashCode);
    _$hash = $jc(_$hash, productsCount.hashCode);
    _$hash = $jc(_$hash, seo.hashCode);
    _$hash = $jc(_$hash, slug.hashCode);
    _$hash = $jc(_$hash, subCategories.hashCode);
    _$hash = $jc(_$hash, url.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ProductsModelsCategory')
          ..add('coverImage', coverImage)
          ..add('description', description)
          ..add('displayOrder', displayOrder)
          ..add('id', id)
          ..add('image', image)
          ..add('imageFullSize', imageFullSize)
          ..add('imgAltText', imgAltText)
          ..add('isPublished', isPublished)
          ..add('meta', meta)
          ..add('metafields', metafields)
          ..add('name', name)
          ..add('parentCategory', parentCategory)
          ..add('parentId', parentId)
          ..add('products', products)
          ..add('productsCount', productsCount)
          ..add('seo', seo)
          ..add('slug', slug)
          ..add('subCategories', subCategories)
          ..add('url', url))
        .toString();
  }
}

class ProductsModelsCategoryBuilder
    implements Builder<ProductsModelsCategory, ProductsModelsCategoryBuilder> {
  _$ProductsModelsCategory? _$v;

  String? _coverImage;
  String? get coverImage => _$this._coverImage;
  set coverImage(String? coverImage) => _$this._coverImage = coverImage;

  String? _description;
  String? get description => _$this._description;
  set description(String? description) => _$this._description = description;

  int? _displayOrder;
  int? get displayOrder => _$this._displayOrder;
  set displayOrder(int? displayOrder) => _$this._displayOrder = displayOrder;

  int? _id;
  int? get id => _$this._id;
  set id(int? id) => _$this._id = id;

  String? _image;
  String? get image => _$this._image;
  set image(String? image) => _$this._image = image;

  String? _imageFullSize;
  String? get imageFullSize => _$this._imageFullSize;
  set imageFullSize(String? imageFullSize) =>
      _$this._imageFullSize = imageFullSize;

  String? _imgAltText;
  String? get imgAltText => _$this._imgAltText;
  set imgAltText(String? imgAltText) => _$this._imgAltText = imgAltText;

  bool? _isPublished;
  bool? get isPublished => _$this._isPublished;
  set isPublished(bool? isPublished) => _$this._isPublished = isPublished;

  CategoryMetaBuilder? _meta;
  CategoryMetaBuilder get meta => _$this._meta ??= CategoryMetaBuilder();
  set meta(CategoryMetaBuilder? meta) => _$this._meta = meta;

  ListBuilder<MetaField>? _metafields;
  ListBuilder<MetaField> get metafields =>
      _$this._metafields ??= ListBuilder<MetaField>();
  set metafields(ListBuilder<MetaField>? metafields) =>
      _$this._metafields = metafields;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  ProductsModelsCategoryBuilder? _parentCategory;
  ProductsModelsCategoryBuilder get parentCategory =>
      _$this._parentCategory ??= ProductsModelsCategoryBuilder();
  set parentCategory(ProductsModelsCategoryBuilder? parentCategory) =>
      _$this._parentCategory = parentCategory;

  int? _parentId;
  int? get parentId => _$this._parentId;
  set parentId(int? parentId) => _$this._parentId = parentId;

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

  ListBuilder<ProductsModelsCategory>? _subCategories;
  ListBuilder<ProductsModelsCategory> get subCategories =>
      _$this._subCategories ??= ListBuilder<ProductsModelsCategory>();
  set subCategories(ListBuilder<ProductsModelsCategory>? subCategories) =>
      _$this._subCategories = subCategories;

  String? _url;
  String? get url => _$this._url;
  set url(String? url) => _$this._url = url;

  ProductsModelsCategoryBuilder() {
    ProductsModelsCategory._defaults(this);
  }

  ProductsModelsCategoryBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _coverImage = $v.coverImage;
      _description = $v.description;
      _displayOrder = $v.displayOrder;
      _id = $v.id;
      _image = $v.image;
      _imageFullSize = $v.imageFullSize;
      _imgAltText = $v.imgAltText;
      _isPublished = $v.isPublished;
      _meta = $v.meta?.toBuilder();
      _metafields = $v.metafields?.toBuilder();
      _name = $v.name;
      _parentCategory = $v.parentCategory?.toBuilder();
      _parentId = $v.parentId;
      _products = $v.products?.toBuilder();
      _productsCount = $v.productsCount;
      _seo = $v.seo?.toBuilder();
      _slug = $v.slug;
      _subCategories = $v.subCategories?.toBuilder();
      _url = $v.url;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ProductsModelsCategory other) {
    _$v = other as _$ProductsModelsCategory;
  }

  @override
  void update(void Function(ProductsModelsCategoryBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ProductsModelsCategory build() => _build();

  _$ProductsModelsCategory _build() {
    _$ProductsModelsCategory _$result;
    try {
      _$result =
          _$v ??
          _$ProductsModelsCategory._(
            coverImage: coverImage,
            description: description,
            displayOrder: displayOrder,
            id: BuiltValueNullFieldError.checkNotNull(
              id,
              r'ProductsModelsCategory',
              'id',
            ),
            image: image,
            imageFullSize: imageFullSize,
            imgAltText: imgAltText,
            isPublished: isPublished,
            meta: _meta?.build(),
            metafields: _metafields?.build(),
            name: name,
            parentCategory: _parentCategory?.build(),
            parentId: parentId,
            products: _products?.build(),
            productsCount: productsCount,
            seo: _seo?.build(),
            slug: slug,
            subCategories: _subCategories?.build(),
            url: url,
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'meta';
        _meta?.build();
        _$failedField = 'metafields';
        _metafields?.build();

        _$failedField = 'parentCategory';
        _parentCategory?.build();

        _$failedField = 'products';
        _products?.build();

        _$failedField = 'seo';
        _seo?.build();

        _$failedField = 'subCategories';
        _subCategories?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'ProductsModelsCategory',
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
