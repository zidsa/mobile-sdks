// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cart_product.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$CartProduct extends CartProduct {
  @override
  final num? additionsPrice;
  @override
  final String? additionsPriceString;
  @override
  final BuiltList<ProductCustomField>? customFields;
  @override
  final String errorMessage;
  @override
  final BuiltMap<String, String>? errorMessages;
  @override
  final num grossPrice;
  @override
  final String grossPriceString;
  @override
  final num? grossSalePrice;
  @override
  final String? grossSalePriceString;
  @override
  final JsonObject? id;
  @override
  final BuiltList<Image>? images;
  @override
  final bool isDiscounted;
  @override
  final bool isOriginalProductAvailable;
  @override
  final bool? isOriginalQuantityFinished;
  @override
  final bool isProductPriceUpdated;
  @override
  final bool isPublished;
  @override
  final bool? isRequestedQuantityEnough;
  @override
  final bool isTaxable;
  @override
  final BuiltMap<String, JsonObject?>? meta;
  @override
  final String name;
  @override
  final num? netAdditionsPrice;
  @override
  final String? netAdditionsPriceString;
  @override
  final num netPrice;
  @override
  final String netPriceString;
  @override
  final num? netSalePrice;
  @override
  final String? netSalePriceString;
  @override
  final int? originalProductQuantity;
  @override
  final String? parentId;
  @override
  final String? parentName;
  @override
  final num price;
  @override
  final num? priceBefore;
  @override
  final String? priceBeforeString;
  @override
  final String priceString;
  @override
  final String? productClass;
  @override
  final String productId;
  @override
  final BuiltMap<String, JsonObject?>? purchaseRestrictions;
  @override
  final int quantity;
  @override
  final String sku;
  @override
  final BuiltList<BundleSubItem>? subItems;
  @override
  final num taxAmount;
  @override
  final String taxAmountString;
  @override
  final num taxPercentage;
  @override
  final num total;
  @override
  final num? totalBefore;
  @override
  final String? totalBeforeString;
  @override
  final String totalString;
  @override
  final String url;

  factory _$CartProduct([void Function(CartProductBuilder)? updates]) =>
      (CartProductBuilder()..update(updates))._build();

  _$CartProduct._({
    this.additionsPrice,
    this.additionsPriceString,
    this.customFields,
    required this.errorMessage,
    this.errorMessages,
    required this.grossPrice,
    required this.grossPriceString,
    this.grossSalePrice,
    this.grossSalePriceString,
    this.id,
    this.images,
    required this.isDiscounted,
    required this.isOriginalProductAvailable,
    this.isOriginalQuantityFinished,
    required this.isProductPriceUpdated,
    required this.isPublished,
    this.isRequestedQuantityEnough,
    required this.isTaxable,
    this.meta,
    required this.name,
    this.netAdditionsPrice,
    this.netAdditionsPriceString,
    required this.netPrice,
    required this.netPriceString,
    this.netSalePrice,
    this.netSalePriceString,
    this.originalProductQuantity,
    this.parentId,
    this.parentName,
    required this.price,
    this.priceBefore,
    this.priceBeforeString,
    required this.priceString,
    this.productClass,
    required this.productId,
    this.purchaseRestrictions,
    required this.quantity,
    required this.sku,
    this.subItems,
    required this.taxAmount,
    required this.taxAmountString,
    required this.taxPercentage,
    required this.total,
    this.totalBefore,
    this.totalBeforeString,
    required this.totalString,
    required this.url,
  }) : super._();
  @override
  CartProduct rebuild(void Function(CartProductBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  CartProductBuilder toBuilder() => CartProductBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is CartProduct &&
        additionsPrice == other.additionsPrice &&
        additionsPriceString == other.additionsPriceString &&
        customFields == other.customFields &&
        errorMessage == other.errorMessage &&
        errorMessages == other.errorMessages &&
        grossPrice == other.grossPrice &&
        grossPriceString == other.grossPriceString &&
        grossSalePrice == other.grossSalePrice &&
        grossSalePriceString == other.grossSalePriceString &&
        id == other.id &&
        images == other.images &&
        isDiscounted == other.isDiscounted &&
        isOriginalProductAvailable == other.isOriginalProductAvailable &&
        isOriginalQuantityFinished == other.isOriginalQuantityFinished &&
        isProductPriceUpdated == other.isProductPriceUpdated &&
        isPublished == other.isPublished &&
        isRequestedQuantityEnough == other.isRequestedQuantityEnough &&
        isTaxable == other.isTaxable &&
        meta == other.meta &&
        name == other.name &&
        netAdditionsPrice == other.netAdditionsPrice &&
        netAdditionsPriceString == other.netAdditionsPriceString &&
        netPrice == other.netPrice &&
        netPriceString == other.netPriceString &&
        netSalePrice == other.netSalePrice &&
        netSalePriceString == other.netSalePriceString &&
        originalProductQuantity == other.originalProductQuantity &&
        parentId == other.parentId &&
        parentName == other.parentName &&
        price == other.price &&
        priceBefore == other.priceBefore &&
        priceBeforeString == other.priceBeforeString &&
        priceString == other.priceString &&
        productClass == other.productClass &&
        productId == other.productId &&
        purchaseRestrictions == other.purchaseRestrictions &&
        quantity == other.quantity &&
        sku == other.sku &&
        subItems == other.subItems &&
        taxAmount == other.taxAmount &&
        taxAmountString == other.taxAmountString &&
        taxPercentage == other.taxPercentage &&
        total == other.total &&
        totalBefore == other.totalBefore &&
        totalBeforeString == other.totalBeforeString &&
        totalString == other.totalString &&
        url == other.url;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, additionsPrice.hashCode);
    _$hash = $jc(_$hash, additionsPriceString.hashCode);
    _$hash = $jc(_$hash, customFields.hashCode);
    _$hash = $jc(_$hash, errorMessage.hashCode);
    _$hash = $jc(_$hash, errorMessages.hashCode);
    _$hash = $jc(_$hash, grossPrice.hashCode);
    _$hash = $jc(_$hash, grossPriceString.hashCode);
    _$hash = $jc(_$hash, grossSalePrice.hashCode);
    _$hash = $jc(_$hash, grossSalePriceString.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, images.hashCode);
    _$hash = $jc(_$hash, isDiscounted.hashCode);
    _$hash = $jc(_$hash, isOriginalProductAvailable.hashCode);
    _$hash = $jc(_$hash, isOriginalQuantityFinished.hashCode);
    _$hash = $jc(_$hash, isProductPriceUpdated.hashCode);
    _$hash = $jc(_$hash, isPublished.hashCode);
    _$hash = $jc(_$hash, isRequestedQuantityEnough.hashCode);
    _$hash = $jc(_$hash, isTaxable.hashCode);
    _$hash = $jc(_$hash, meta.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, netAdditionsPrice.hashCode);
    _$hash = $jc(_$hash, netAdditionsPriceString.hashCode);
    _$hash = $jc(_$hash, netPrice.hashCode);
    _$hash = $jc(_$hash, netPriceString.hashCode);
    _$hash = $jc(_$hash, netSalePrice.hashCode);
    _$hash = $jc(_$hash, netSalePriceString.hashCode);
    _$hash = $jc(_$hash, originalProductQuantity.hashCode);
    _$hash = $jc(_$hash, parentId.hashCode);
    _$hash = $jc(_$hash, parentName.hashCode);
    _$hash = $jc(_$hash, price.hashCode);
    _$hash = $jc(_$hash, priceBefore.hashCode);
    _$hash = $jc(_$hash, priceBeforeString.hashCode);
    _$hash = $jc(_$hash, priceString.hashCode);
    _$hash = $jc(_$hash, productClass.hashCode);
    _$hash = $jc(_$hash, productId.hashCode);
    _$hash = $jc(_$hash, purchaseRestrictions.hashCode);
    _$hash = $jc(_$hash, quantity.hashCode);
    _$hash = $jc(_$hash, sku.hashCode);
    _$hash = $jc(_$hash, subItems.hashCode);
    _$hash = $jc(_$hash, taxAmount.hashCode);
    _$hash = $jc(_$hash, taxAmountString.hashCode);
    _$hash = $jc(_$hash, taxPercentage.hashCode);
    _$hash = $jc(_$hash, total.hashCode);
    _$hash = $jc(_$hash, totalBefore.hashCode);
    _$hash = $jc(_$hash, totalBeforeString.hashCode);
    _$hash = $jc(_$hash, totalString.hashCode);
    _$hash = $jc(_$hash, url.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'CartProduct')
          ..add('additionsPrice', additionsPrice)
          ..add('additionsPriceString', additionsPriceString)
          ..add('customFields', customFields)
          ..add('errorMessage', errorMessage)
          ..add('errorMessages', errorMessages)
          ..add('grossPrice', grossPrice)
          ..add('grossPriceString', grossPriceString)
          ..add('grossSalePrice', grossSalePrice)
          ..add('grossSalePriceString', grossSalePriceString)
          ..add('id', id)
          ..add('images', images)
          ..add('isDiscounted', isDiscounted)
          ..add('isOriginalProductAvailable', isOriginalProductAvailable)
          ..add('isOriginalQuantityFinished', isOriginalQuantityFinished)
          ..add('isProductPriceUpdated', isProductPriceUpdated)
          ..add('isPublished', isPublished)
          ..add('isRequestedQuantityEnough', isRequestedQuantityEnough)
          ..add('isTaxable', isTaxable)
          ..add('meta', meta)
          ..add('name', name)
          ..add('netAdditionsPrice', netAdditionsPrice)
          ..add('netAdditionsPriceString', netAdditionsPriceString)
          ..add('netPrice', netPrice)
          ..add('netPriceString', netPriceString)
          ..add('netSalePrice', netSalePrice)
          ..add('netSalePriceString', netSalePriceString)
          ..add('originalProductQuantity', originalProductQuantity)
          ..add('parentId', parentId)
          ..add('parentName', parentName)
          ..add('price', price)
          ..add('priceBefore', priceBefore)
          ..add('priceBeforeString', priceBeforeString)
          ..add('priceString', priceString)
          ..add('productClass', productClass)
          ..add('productId', productId)
          ..add('purchaseRestrictions', purchaseRestrictions)
          ..add('quantity', quantity)
          ..add('sku', sku)
          ..add('subItems', subItems)
          ..add('taxAmount', taxAmount)
          ..add('taxAmountString', taxAmountString)
          ..add('taxPercentage', taxPercentage)
          ..add('total', total)
          ..add('totalBefore', totalBefore)
          ..add('totalBeforeString', totalBeforeString)
          ..add('totalString', totalString)
          ..add('url', url))
        .toString();
  }
}

class CartProductBuilder implements Builder<CartProduct, CartProductBuilder> {
  _$CartProduct? _$v;

  num? _additionsPrice;
  num? get additionsPrice => _$this._additionsPrice;
  set additionsPrice(num? additionsPrice) =>
      _$this._additionsPrice = additionsPrice;

  String? _additionsPriceString;
  String? get additionsPriceString => _$this._additionsPriceString;
  set additionsPriceString(String? additionsPriceString) =>
      _$this._additionsPriceString = additionsPriceString;

  ListBuilder<ProductCustomField>? _customFields;
  ListBuilder<ProductCustomField> get customFields =>
      _$this._customFields ??= ListBuilder<ProductCustomField>();
  set customFields(ListBuilder<ProductCustomField>? customFields) =>
      _$this._customFields = customFields;

  String? _errorMessage;
  String? get errorMessage => _$this._errorMessage;
  set errorMessage(String? errorMessage) => _$this._errorMessage = errorMessage;

  MapBuilder<String, String>? _errorMessages;
  MapBuilder<String, String> get errorMessages =>
      _$this._errorMessages ??= MapBuilder<String, String>();
  set errorMessages(MapBuilder<String, String>? errorMessages) =>
      _$this._errorMessages = errorMessages;

  num? _grossPrice;
  num? get grossPrice => _$this._grossPrice;
  set grossPrice(num? grossPrice) => _$this._grossPrice = grossPrice;

  String? _grossPriceString;
  String? get grossPriceString => _$this._grossPriceString;
  set grossPriceString(String? grossPriceString) =>
      _$this._grossPriceString = grossPriceString;

  num? _grossSalePrice;
  num? get grossSalePrice => _$this._grossSalePrice;
  set grossSalePrice(num? grossSalePrice) =>
      _$this._grossSalePrice = grossSalePrice;

  String? _grossSalePriceString;
  String? get grossSalePriceString => _$this._grossSalePriceString;
  set grossSalePriceString(String? grossSalePriceString) =>
      _$this._grossSalePriceString = grossSalePriceString;

  JsonObject? _id;
  JsonObject? get id => _$this._id;
  set id(JsonObject? id) => _$this._id = id;

  ListBuilder<Image>? _images;
  ListBuilder<Image> get images => _$this._images ??= ListBuilder<Image>();
  set images(ListBuilder<Image>? images) => _$this._images = images;

  bool? _isDiscounted;
  bool? get isDiscounted => _$this._isDiscounted;
  set isDiscounted(bool? isDiscounted) => _$this._isDiscounted = isDiscounted;

  bool? _isOriginalProductAvailable;
  bool? get isOriginalProductAvailable => _$this._isOriginalProductAvailable;
  set isOriginalProductAvailable(bool? isOriginalProductAvailable) =>
      _$this._isOriginalProductAvailable = isOriginalProductAvailable;

  bool? _isOriginalQuantityFinished;
  bool? get isOriginalQuantityFinished => _$this._isOriginalQuantityFinished;
  set isOriginalQuantityFinished(bool? isOriginalQuantityFinished) =>
      _$this._isOriginalQuantityFinished = isOriginalQuantityFinished;

  bool? _isProductPriceUpdated;
  bool? get isProductPriceUpdated => _$this._isProductPriceUpdated;
  set isProductPriceUpdated(bool? isProductPriceUpdated) =>
      _$this._isProductPriceUpdated = isProductPriceUpdated;

  bool? _isPublished;
  bool? get isPublished => _$this._isPublished;
  set isPublished(bool? isPublished) => _$this._isPublished = isPublished;

  bool? _isRequestedQuantityEnough;
  bool? get isRequestedQuantityEnough => _$this._isRequestedQuantityEnough;
  set isRequestedQuantityEnough(bool? isRequestedQuantityEnough) =>
      _$this._isRequestedQuantityEnough = isRequestedQuantityEnough;

  bool? _isTaxable;
  bool? get isTaxable => _$this._isTaxable;
  set isTaxable(bool? isTaxable) => _$this._isTaxable = isTaxable;

  MapBuilder<String, JsonObject?>? _meta;
  MapBuilder<String, JsonObject?> get meta =>
      _$this._meta ??= MapBuilder<String, JsonObject?>();
  set meta(MapBuilder<String, JsonObject?>? meta) => _$this._meta = meta;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  num? _netAdditionsPrice;
  num? get netAdditionsPrice => _$this._netAdditionsPrice;
  set netAdditionsPrice(num? netAdditionsPrice) =>
      _$this._netAdditionsPrice = netAdditionsPrice;

  String? _netAdditionsPriceString;
  String? get netAdditionsPriceString => _$this._netAdditionsPriceString;
  set netAdditionsPriceString(String? netAdditionsPriceString) =>
      _$this._netAdditionsPriceString = netAdditionsPriceString;

  num? _netPrice;
  num? get netPrice => _$this._netPrice;
  set netPrice(num? netPrice) => _$this._netPrice = netPrice;

  String? _netPriceString;
  String? get netPriceString => _$this._netPriceString;
  set netPriceString(String? netPriceString) =>
      _$this._netPriceString = netPriceString;

  num? _netSalePrice;
  num? get netSalePrice => _$this._netSalePrice;
  set netSalePrice(num? netSalePrice) => _$this._netSalePrice = netSalePrice;

  String? _netSalePriceString;
  String? get netSalePriceString => _$this._netSalePriceString;
  set netSalePriceString(String? netSalePriceString) =>
      _$this._netSalePriceString = netSalePriceString;

  int? _originalProductQuantity;
  int? get originalProductQuantity => _$this._originalProductQuantity;
  set originalProductQuantity(int? originalProductQuantity) =>
      _$this._originalProductQuantity = originalProductQuantity;

  String? _parentId;
  String? get parentId => _$this._parentId;
  set parentId(String? parentId) => _$this._parentId = parentId;

  String? _parentName;
  String? get parentName => _$this._parentName;
  set parentName(String? parentName) => _$this._parentName = parentName;

  num? _price;
  num? get price => _$this._price;
  set price(num? price) => _$this._price = price;

  num? _priceBefore;
  num? get priceBefore => _$this._priceBefore;
  set priceBefore(num? priceBefore) => _$this._priceBefore = priceBefore;

  String? _priceBeforeString;
  String? get priceBeforeString => _$this._priceBeforeString;
  set priceBeforeString(String? priceBeforeString) =>
      _$this._priceBeforeString = priceBeforeString;

  String? _priceString;
  String? get priceString => _$this._priceString;
  set priceString(String? priceString) => _$this._priceString = priceString;

  String? _productClass;
  String? get productClass => _$this._productClass;
  set productClass(String? productClass) => _$this._productClass = productClass;

  String? _productId;
  String? get productId => _$this._productId;
  set productId(String? productId) => _$this._productId = productId;

  MapBuilder<String, JsonObject?>? _purchaseRestrictions;
  MapBuilder<String, JsonObject?> get purchaseRestrictions =>
      _$this._purchaseRestrictions ??= MapBuilder<String, JsonObject?>();
  set purchaseRestrictions(
    MapBuilder<String, JsonObject?>? purchaseRestrictions,
  ) => _$this._purchaseRestrictions = purchaseRestrictions;

  int? _quantity;
  int? get quantity => _$this._quantity;
  set quantity(int? quantity) => _$this._quantity = quantity;

  String? _sku;
  String? get sku => _$this._sku;
  set sku(String? sku) => _$this._sku = sku;

  ListBuilder<BundleSubItem>? _subItems;
  ListBuilder<BundleSubItem> get subItems =>
      _$this._subItems ??= ListBuilder<BundleSubItem>();
  set subItems(ListBuilder<BundleSubItem>? subItems) =>
      _$this._subItems = subItems;

  num? _taxAmount;
  num? get taxAmount => _$this._taxAmount;
  set taxAmount(num? taxAmount) => _$this._taxAmount = taxAmount;

  String? _taxAmountString;
  String? get taxAmountString => _$this._taxAmountString;
  set taxAmountString(String? taxAmountString) =>
      _$this._taxAmountString = taxAmountString;

  num? _taxPercentage;
  num? get taxPercentage => _$this._taxPercentage;
  set taxPercentage(num? taxPercentage) =>
      _$this._taxPercentage = taxPercentage;

  num? _total;
  num? get total => _$this._total;
  set total(num? total) => _$this._total = total;

  num? _totalBefore;
  num? get totalBefore => _$this._totalBefore;
  set totalBefore(num? totalBefore) => _$this._totalBefore = totalBefore;

  String? _totalBeforeString;
  String? get totalBeforeString => _$this._totalBeforeString;
  set totalBeforeString(String? totalBeforeString) =>
      _$this._totalBeforeString = totalBeforeString;

  String? _totalString;
  String? get totalString => _$this._totalString;
  set totalString(String? totalString) => _$this._totalString = totalString;

  String? _url;
  String? get url => _$this._url;
  set url(String? url) => _$this._url = url;

  CartProductBuilder() {
    CartProduct._defaults(this);
  }

  CartProductBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _additionsPrice = $v.additionsPrice;
      _additionsPriceString = $v.additionsPriceString;
      _customFields = $v.customFields?.toBuilder();
      _errorMessage = $v.errorMessage;
      _errorMessages = $v.errorMessages?.toBuilder();
      _grossPrice = $v.grossPrice;
      _grossPriceString = $v.grossPriceString;
      _grossSalePrice = $v.grossSalePrice;
      _grossSalePriceString = $v.grossSalePriceString;
      _id = $v.id;
      _images = $v.images?.toBuilder();
      _isDiscounted = $v.isDiscounted;
      _isOriginalProductAvailable = $v.isOriginalProductAvailable;
      _isOriginalQuantityFinished = $v.isOriginalQuantityFinished;
      _isProductPriceUpdated = $v.isProductPriceUpdated;
      _isPublished = $v.isPublished;
      _isRequestedQuantityEnough = $v.isRequestedQuantityEnough;
      _isTaxable = $v.isTaxable;
      _meta = $v.meta?.toBuilder();
      _name = $v.name;
      _netAdditionsPrice = $v.netAdditionsPrice;
      _netAdditionsPriceString = $v.netAdditionsPriceString;
      _netPrice = $v.netPrice;
      _netPriceString = $v.netPriceString;
      _netSalePrice = $v.netSalePrice;
      _netSalePriceString = $v.netSalePriceString;
      _originalProductQuantity = $v.originalProductQuantity;
      _parentId = $v.parentId;
      _parentName = $v.parentName;
      _price = $v.price;
      _priceBefore = $v.priceBefore;
      _priceBeforeString = $v.priceBeforeString;
      _priceString = $v.priceString;
      _productClass = $v.productClass;
      _productId = $v.productId;
      _purchaseRestrictions = $v.purchaseRestrictions?.toBuilder();
      _quantity = $v.quantity;
      _sku = $v.sku;
      _subItems = $v.subItems?.toBuilder();
      _taxAmount = $v.taxAmount;
      _taxAmountString = $v.taxAmountString;
      _taxPercentage = $v.taxPercentage;
      _total = $v.total;
      _totalBefore = $v.totalBefore;
      _totalBeforeString = $v.totalBeforeString;
      _totalString = $v.totalString;
      _url = $v.url;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(CartProduct other) {
    _$v = other as _$CartProduct;
  }

  @override
  void update(void Function(CartProductBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  CartProduct build() => _build();

  _$CartProduct _build() {
    _$CartProduct _$result;
    try {
      _$result =
          _$v ??
          _$CartProduct._(
            additionsPrice: additionsPrice,
            additionsPriceString: additionsPriceString,
            customFields: _customFields?.build(),
            errorMessage: BuiltValueNullFieldError.checkNotNull(
              errorMessage,
              r'CartProduct',
              'errorMessage',
            ),
            errorMessages: _errorMessages?.build(),
            grossPrice: BuiltValueNullFieldError.checkNotNull(
              grossPrice,
              r'CartProduct',
              'grossPrice',
            ),
            grossPriceString: BuiltValueNullFieldError.checkNotNull(
              grossPriceString,
              r'CartProduct',
              'grossPriceString',
            ),
            grossSalePrice: grossSalePrice,
            grossSalePriceString: grossSalePriceString,
            id: id,
            images: _images?.build(),
            isDiscounted: BuiltValueNullFieldError.checkNotNull(
              isDiscounted,
              r'CartProduct',
              'isDiscounted',
            ),
            isOriginalProductAvailable: BuiltValueNullFieldError.checkNotNull(
              isOriginalProductAvailable,
              r'CartProduct',
              'isOriginalProductAvailable',
            ),
            isOriginalQuantityFinished: isOriginalQuantityFinished,
            isProductPriceUpdated: BuiltValueNullFieldError.checkNotNull(
              isProductPriceUpdated,
              r'CartProduct',
              'isProductPriceUpdated',
            ),
            isPublished: BuiltValueNullFieldError.checkNotNull(
              isPublished,
              r'CartProduct',
              'isPublished',
            ),
            isRequestedQuantityEnough: isRequestedQuantityEnough,
            isTaxable: BuiltValueNullFieldError.checkNotNull(
              isTaxable,
              r'CartProduct',
              'isTaxable',
            ),
            meta: _meta?.build(),
            name: BuiltValueNullFieldError.checkNotNull(
              name,
              r'CartProduct',
              'name',
            ),
            netAdditionsPrice: netAdditionsPrice,
            netAdditionsPriceString: netAdditionsPriceString,
            netPrice: BuiltValueNullFieldError.checkNotNull(
              netPrice,
              r'CartProduct',
              'netPrice',
            ),
            netPriceString: BuiltValueNullFieldError.checkNotNull(
              netPriceString,
              r'CartProduct',
              'netPriceString',
            ),
            netSalePrice: netSalePrice,
            netSalePriceString: netSalePriceString,
            originalProductQuantity: originalProductQuantity,
            parentId: parentId,
            parentName: parentName,
            price: BuiltValueNullFieldError.checkNotNull(
              price,
              r'CartProduct',
              'price',
            ),
            priceBefore: priceBefore,
            priceBeforeString: priceBeforeString,
            priceString: BuiltValueNullFieldError.checkNotNull(
              priceString,
              r'CartProduct',
              'priceString',
            ),
            productClass: productClass,
            productId: BuiltValueNullFieldError.checkNotNull(
              productId,
              r'CartProduct',
              'productId',
            ),
            purchaseRestrictions: _purchaseRestrictions?.build(),
            quantity: BuiltValueNullFieldError.checkNotNull(
              quantity,
              r'CartProduct',
              'quantity',
            ),
            sku: BuiltValueNullFieldError.checkNotNull(
              sku,
              r'CartProduct',
              'sku',
            ),
            subItems: _subItems?.build(),
            taxAmount: BuiltValueNullFieldError.checkNotNull(
              taxAmount,
              r'CartProduct',
              'taxAmount',
            ),
            taxAmountString: BuiltValueNullFieldError.checkNotNull(
              taxAmountString,
              r'CartProduct',
              'taxAmountString',
            ),
            taxPercentage: BuiltValueNullFieldError.checkNotNull(
              taxPercentage,
              r'CartProduct',
              'taxPercentage',
            ),
            total: BuiltValueNullFieldError.checkNotNull(
              total,
              r'CartProduct',
              'total',
            ),
            totalBefore: totalBefore,
            totalBeforeString: totalBeforeString,
            totalString: BuiltValueNullFieldError.checkNotNull(
              totalString,
              r'CartProduct',
              'totalString',
            ),
            url: BuiltValueNullFieldError.checkNotNull(
              url,
              r'CartProduct',
              'url',
            ),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'customFields';
        _customFields?.build();

        _$failedField = 'errorMessages';
        _errorMessages?.build();

        _$failedField = 'images';
        _images?.build();

        _$failedField = 'meta';
        _meta?.build();

        _$failedField = 'purchaseRestrictions';
        _purchaseRestrictions?.build();

        _$failedField = 'subItems';
        _subItems?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'CartProduct',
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
