// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wishlist_product.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$WishlistProduct extends WishlistProduct {
  @override
  final String? addedAt;
  @override
  final JsonObject? badge;
  @override
  final String barcode;
  @override
  final Brand? brand;
  @override
  final String? brandName;
  @override
  final DateTime createdAt;
  @override
  final String currency;
  @override
  final String currencySymbol;
  @override
  final int discountPercentage;
  @override
  final int? displayOrder;
  @override
  final num effectivePrice;
  @override
  final String formattedPrice;
  @override
  final String? formattedSalePrice;
  @override
  final bool hasOptions;
  @override
  final String id;
  @override
  final BuiltList<ProductImage>? images;
  @override
  final bool inStock;
  @override
  final bool isInfinite;
  @override
  final bool isTaxable;
  @override
  final ProductImage? mainImage;
  @override
  final String name;
  @override
  final num price;
  @override
  final JsonObject? productClass;
  @override
  final int? quantity;
  @override
  final num? salePrice;
  @override
  final BuiltList<BuiltMap<String, JsonObject?>>? shippingBadges;
  @override
  final String sku;
  @override
  final String slug;
  @override
  final ProductStructure structure;
  @override
  final DateTime updatedAt;

  factory _$WishlistProduct([void Function(WishlistProductBuilder)? updates]) =>
      (WishlistProductBuilder()..update(updates))._build();

  _$WishlistProduct._({
    this.addedAt,
    this.badge,
    required this.barcode,
    this.brand,
    this.brandName,
    required this.createdAt,
    required this.currency,
    required this.currencySymbol,
    required this.discountPercentage,
    this.displayOrder,
    required this.effectivePrice,
    required this.formattedPrice,
    this.formattedSalePrice,
    required this.hasOptions,
    required this.id,
    this.images,
    required this.inStock,
    required this.isInfinite,
    required this.isTaxable,
    this.mainImage,
    required this.name,
    required this.price,
    this.productClass,
    this.quantity,
    this.salePrice,
    this.shippingBadges,
    required this.sku,
    required this.slug,
    required this.structure,
    required this.updatedAt,
  }) : super._();
  @override
  WishlistProduct rebuild(void Function(WishlistProductBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  WishlistProductBuilder toBuilder() => WishlistProductBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is WishlistProduct &&
        addedAt == other.addedAt &&
        badge == other.badge &&
        barcode == other.barcode &&
        brand == other.brand &&
        brandName == other.brandName &&
        createdAt == other.createdAt &&
        currency == other.currency &&
        currencySymbol == other.currencySymbol &&
        discountPercentage == other.discountPercentage &&
        displayOrder == other.displayOrder &&
        effectivePrice == other.effectivePrice &&
        formattedPrice == other.formattedPrice &&
        formattedSalePrice == other.formattedSalePrice &&
        hasOptions == other.hasOptions &&
        id == other.id &&
        images == other.images &&
        inStock == other.inStock &&
        isInfinite == other.isInfinite &&
        isTaxable == other.isTaxable &&
        mainImage == other.mainImage &&
        name == other.name &&
        price == other.price &&
        productClass == other.productClass &&
        quantity == other.quantity &&
        salePrice == other.salePrice &&
        shippingBadges == other.shippingBadges &&
        sku == other.sku &&
        slug == other.slug &&
        structure == other.structure &&
        updatedAt == other.updatedAt;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, addedAt.hashCode);
    _$hash = $jc(_$hash, badge.hashCode);
    _$hash = $jc(_$hash, barcode.hashCode);
    _$hash = $jc(_$hash, brand.hashCode);
    _$hash = $jc(_$hash, brandName.hashCode);
    _$hash = $jc(_$hash, createdAt.hashCode);
    _$hash = $jc(_$hash, currency.hashCode);
    _$hash = $jc(_$hash, currencySymbol.hashCode);
    _$hash = $jc(_$hash, discountPercentage.hashCode);
    _$hash = $jc(_$hash, displayOrder.hashCode);
    _$hash = $jc(_$hash, effectivePrice.hashCode);
    _$hash = $jc(_$hash, formattedPrice.hashCode);
    _$hash = $jc(_$hash, formattedSalePrice.hashCode);
    _$hash = $jc(_$hash, hasOptions.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, images.hashCode);
    _$hash = $jc(_$hash, inStock.hashCode);
    _$hash = $jc(_$hash, isInfinite.hashCode);
    _$hash = $jc(_$hash, isTaxable.hashCode);
    _$hash = $jc(_$hash, mainImage.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, price.hashCode);
    _$hash = $jc(_$hash, productClass.hashCode);
    _$hash = $jc(_$hash, quantity.hashCode);
    _$hash = $jc(_$hash, salePrice.hashCode);
    _$hash = $jc(_$hash, shippingBadges.hashCode);
    _$hash = $jc(_$hash, sku.hashCode);
    _$hash = $jc(_$hash, slug.hashCode);
    _$hash = $jc(_$hash, structure.hashCode);
    _$hash = $jc(_$hash, updatedAt.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'WishlistProduct')
          ..add('addedAt', addedAt)
          ..add('badge', badge)
          ..add('barcode', barcode)
          ..add('brand', brand)
          ..add('brandName', brandName)
          ..add('createdAt', createdAt)
          ..add('currency', currency)
          ..add('currencySymbol', currencySymbol)
          ..add('discountPercentage', discountPercentage)
          ..add('displayOrder', displayOrder)
          ..add('effectivePrice', effectivePrice)
          ..add('formattedPrice', formattedPrice)
          ..add('formattedSalePrice', formattedSalePrice)
          ..add('hasOptions', hasOptions)
          ..add('id', id)
          ..add('images', images)
          ..add('inStock', inStock)
          ..add('isInfinite', isInfinite)
          ..add('isTaxable', isTaxable)
          ..add('mainImage', mainImage)
          ..add('name', name)
          ..add('price', price)
          ..add('productClass', productClass)
          ..add('quantity', quantity)
          ..add('salePrice', salePrice)
          ..add('shippingBadges', shippingBadges)
          ..add('sku', sku)
          ..add('slug', slug)
          ..add('structure', structure)
          ..add('updatedAt', updatedAt))
        .toString();
  }
}

class WishlistProductBuilder
    implements Builder<WishlistProduct, WishlistProductBuilder> {
  _$WishlistProduct? _$v;

  String? _addedAt;
  String? get addedAt => _$this._addedAt;
  set addedAt(String? addedAt) => _$this._addedAt = addedAt;

  JsonObject? _badge;
  JsonObject? get badge => _$this._badge;
  set badge(JsonObject? badge) => _$this._badge = badge;

  String? _barcode;
  String? get barcode => _$this._barcode;
  set barcode(String? barcode) => _$this._barcode = barcode;

  BrandBuilder? _brand;
  BrandBuilder get brand => _$this._brand ??= BrandBuilder();
  set brand(BrandBuilder? brand) => _$this._brand = brand;

  String? _brandName;
  String? get brandName => _$this._brandName;
  set brandName(String? brandName) => _$this._brandName = brandName;

  DateTime? _createdAt;
  DateTime? get createdAt => _$this._createdAt;
  set createdAt(DateTime? createdAt) => _$this._createdAt = createdAt;

  String? _currency;
  String? get currency => _$this._currency;
  set currency(String? currency) => _$this._currency = currency;

  String? _currencySymbol;
  String? get currencySymbol => _$this._currencySymbol;
  set currencySymbol(String? currencySymbol) =>
      _$this._currencySymbol = currencySymbol;

  int? _discountPercentage;
  int? get discountPercentage => _$this._discountPercentage;
  set discountPercentage(int? discountPercentage) =>
      _$this._discountPercentage = discountPercentage;

  int? _displayOrder;
  int? get displayOrder => _$this._displayOrder;
  set displayOrder(int? displayOrder) => _$this._displayOrder = displayOrder;

  num? _effectivePrice;
  num? get effectivePrice => _$this._effectivePrice;
  set effectivePrice(num? effectivePrice) =>
      _$this._effectivePrice = effectivePrice;

  String? _formattedPrice;
  String? get formattedPrice => _$this._formattedPrice;
  set formattedPrice(String? formattedPrice) =>
      _$this._formattedPrice = formattedPrice;

  String? _formattedSalePrice;
  String? get formattedSalePrice => _$this._formattedSalePrice;
  set formattedSalePrice(String? formattedSalePrice) =>
      _$this._formattedSalePrice = formattedSalePrice;

  bool? _hasOptions;
  bool? get hasOptions => _$this._hasOptions;
  set hasOptions(bool? hasOptions) => _$this._hasOptions = hasOptions;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  ListBuilder<ProductImage>? _images;
  ListBuilder<ProductImage> get images =>
      _$this._images ??= ListBuilder<ProductImage>();
  set images(ListBuilder<ProductImage>? images) => _$this._images = images;

  bool? _inStock;
  bool? get inStock => _$this._inStock;
  set inStock(bool? inStock) => _$this._inStock = inStock;

  bool? _isInfinite;
  bool? get isInfinite => _$this._isInfinite;
  set isInfinite(bool? isInfinite) => _$this._isInfinite = isInfinite;

  bool? _isTaxable;
  bool? get isTaxable => _$this._isTaxable;
  set isTaxable(bool? isTaxable) => _$this._isTaxable = isTaxable;

  ProductImageBuilder? _mainImage;
  ProductImageBuilder get mainImage =>
      _$this._mainImage ??= ProductImageBuilder();
  set mainImage(ProductImageBuilder? mainImage) =>
      _$this._mainImage = mainImage;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  num? _price;
  num? get price => _$this._price;
  set price(num? price) => _$this._price = price;

  JsonObject? _productClass;
  JsonObject? get productClass => _$this._productClass;
  set productClass(JsonObject? productClass) =>
      _$this._productClass = productClass;

  int? _quantity;
  int? get quantity => _$this._quantity;
  set quantity(int? quantity) => _$this._quantity = quantity;

  num? _salePrice;
  num? get salePrice => _$this._salePrice;
  set salePrice(num? salePrice) => _$this._salePrice = salePrice;

  ListBuilder<BuiltMap<String, JsonObject?>>? _shippingBadges;
  ListBuilder<BuiltMap<String, JsonObject?>> get shippingBadges =>
      _$this._shippingBadges ??= ListBuilder<BuiltMap<String, JsonObject?>>();
  set shippingBadges(
    ListBuilder<BuiltMap<String, JsonObject?>>? shippingBadges,
  ) => _$this._shippingBadges = shippingBadges;

  String? _sku;
  String? get sku => _$this._sku;
  set sku(String? sku) => _$this._sku = sku;

  String? _slug;
  String? get slug => _$this._slug;
  set slug(String? slug) => _$this._slug = slug;

  ProductStructure? _structure;
  ProductStructure? get structure => _$this._structure;
  set structure(ProductStructure? structure) => _$this._structure = structure;

  DateTime? _updatedAt;
  DateTime? get updatedAt => _$this._updatedAt;
  set updatedAt(DateTime? updatedAt) => _$this._updatedAt = updatedAt;

  WishlistProductBuilder() {
    WishlistProduct._defaults(this);
  }

  WishlistProductBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _addedAt = $v.addedAt;
      _badge = $v.badge;
      _barcode = $v.barcode;
      _brand = $v.brand?.toBuilder();
      _brandName = $v.brandName;
      _createdAt = $v.createdAt;
      _currency = $v.currency;
      _currencySymbol = $v.currencySymbol;
      _discountPercentage = $v.discountPercentage;
      _displayOrder = $v.displayOrder;
      _effectivePrice = $v.effectivePrice;
      _formattedPrice = $v.formattedPrice;
      _formattedSalePrice = $v.formattedSalePrice;
      _hasOptions = $v.hasOptions;
      _id = $v.id;
      _images = $v.images?.toBuilder();
      _inStock = $v.inStock;
      _isInfinite = $v.isInfinite;
      _isTaxable = $v.isTaxable;
      _mainImage = $v.mainImage?.toBuilder();
      _name = $v.name;
      _price = $v.price;
      _productClass = $v.productClass;
      _quantity = $v.quantity;
      _salePrice = $v.salePrice;
      _shippingBadges = $v.shippingBadges?.toBuilder();
      _sku = $v.sku;
      _slug = $v.slug;
      _structure = $v.structure;
      _updatedAt = $v.updatedAt;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(WishlistProduct other) {
    _$v = other as _$WishlistProduct;
  }

  @override
  void update(void Function(WishlistProductBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  WishlistProduct build() => _build();

  _$WishlistProduct _build() {
    _$WishlistProduct _$result;
    try {
      _$result =
          _$v ??
          _$WishlistProduct._(
            addedAt: addedAt,
            badge: badge,
            barcode: BuiltValueNullFieldError.checkNotNull(
              barcode,
              r'WishlistProduct',
              'barcode',
            ),
            brand: _brand?.build(),
            brandName: brandName,
            createdAt: BuiltValueNullFieldError.checkNotNull(
              createdAt,
              r'WishlistProduct',
              'createdAt',
            ),
            currency: BuiltValueNullFieldError.checkNotNull(
              currency,
              r'WishlistProduct',
              'currency',
            ),
            currencySymbol: BuiltValueNullFieldError.checkNotNull(
              currencySymbol,
              r'WishlistProduct',
              'currencySymbol',
            ),
            discountPercentage: BuiltValueNullFieldError.checkNotNull(
              discountPercentage,
              r'WishlistProduct',
              'discountPercentage',
            ),
            displayOrder: displayOrder,
            effectivePrice: BuiltValueNullFieldError.checkNotNull(
              effectivePrice,
              r'WishlistProduct',
              'effectivePrice',
            ),
            formattedPrice: BuiltValueNullFieldError.checkNotNull(
              formattedPrice,
              r'WishlistProduct',
              'formattedPrice',
            ),
            formattedSalePrice: formattedSalePrice,
            hasOptions: BuiltValueNullFieldError.checkNotNull(
              hasOptions,
              r'WishlistProduct',
              'hasOptions',
            ),
            id: BuiltValueNullFieldError.checkNotNull(
              id,
              r'WishlistProduct',
              'id',
            ),
            images: _images?.build(),
            inStock: BuiltValueNullFieldError.checkNotNull(
              inStock,
              r'WishlistProduct',
              'inStock',
            ),
            isInfinite: BuiltValueNullFieldError.checkNotNull(
              isInfinite,
              r'WishlistProduct',
              'isInfinite',
            ),
            isTaxable: BuiltValueNullFieldError.checkNotNull(
              isTaxable,
              r'WishlistProduct',
              'isTaxable',
            ),
            mainImage: _mainImage?.build(),
            name: BuiltValueNullFieldError.checkNotNull(
              name,
              r'WishlistProduct',
              'name',
            ),
            price: BuiltValueNullFieldError.checkNotNull(
              price,
              r'WishlistProduct',
              'price',
            ),
            productClass: productClass,
            quantity: quantity,
            salePrice: salePrice,
            shippingBadges: _shippingBadges?.build(),
            sku: BuiltValueNullFieldError.checkNotNull(
              sku,
              r'WishlistProduct',
              'sku',
            ),
            slug: BuiltValueNullFieldError.checkNotNull(
              slug,
              r'WishlistProduct',
              'slug',
            ),
            structure: BuiltValueNullFieldError.checkNotNull(
              structure,
              r'WishlistProduct',
              'structure',
            ),
            updatedAt: BuiltValueNullFieldError.checkNotNull(
              updatedAt,
              r'WishlistProduct',
              'updatedAt',
            ),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'brand';
        _brand?.build();

        _$failedField = 'images';
        _images?.build();

        _$failedField = 'mainImage';
        _mainImage?.build();

        _$failedField = 'shippingBadges';
        _shippingBadges?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'WishlistProduct',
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
