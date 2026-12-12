// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order_product.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$OrderProduct extends OrderProduct {
  @override
  final BuiltList<BuiltMap<String, JsonObject?>>? categories;
  @override
  final BuiltList<ProductCustomField>? customFields;
  @override
  final BuiltList<BuiltMap<String, JsonObject?>>? downloadables;
  @override
  final BuiltMap<String, JsonObject?>? downloadablesZipped;
  @override
  final String? id;
  @override
  final BuiltList<Image>? images;
  @override
  final bool? isDiscounted;
  @override
  final bool? isExternalProduct;
  @override
  final bool isTaxable;
  @override
  final String name;
  @override
  final int? orderProductId;
  @override
  final String? parentId;
  @override
  final JsonObject? price;
  @override
  final JsonObject? productClass;
  @override
  final int quantity;
  @override
  final BuiltMap<String, JsonObject?>? shortDescription;
  @override
  final String sku;
  @override
  final String total;
  @override
  final String totalString;
  @override
  final BuiltList<BuiltMap<String, JsonObject?>>? vouchers;
  @override
  final BuiltMap<String, JsonObject?>? weight;

  factory _$OrderProduct([void Function(OrderProductBuilder)? updates]) =>
      (OrderProductBuilder()..update(updates))._build();

  _$OrderProduct._({
    this.categories,
    this.customFields,
    this.downloadables,
    this.downloadablesZipped,
    this.id,
    this.images,
    this.isDiscounted,
    this.isExternalProduct,
    required this.isTaxable,
    required this.name,
    this.orderProductId,
    this.parentId,
    this.price,
    this.productClass,
    required this.quantity,
    this.shortDescription,
    required this.sku,
    required this.total,
    required this.totalString,
    this.vouchers,
    this.weight,
  }) : super._();
  @override
  OrderProduct rebuild(void Function(OrderProductBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  OrderProductBuilder toBuilder() => OrderProductBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is OrderProduct &&
        categories == other.categories &&
        customFields == other.customFields &&
        downloadables == other.downloadables &&
        downloadablesZipped == other.downloadablesZipped &&
        id == other.id &&
        images == other.images &&
        isDiscounted == other.isDiscounted &&
        isExternalProduct == other.isExternalProduct &&
        isTaxable == other.isTaxable &&
        name == other.name &&
        orderProductId == other.orderProductId &&
        parentId == other.parentId &&
        price == other.price &&
        productClass == other.productClass &&
        quantity == other.quantity &&
        shortDescription == other.shortDescription &&
        sku == other.sku &&
        total == other.total &&
        totalString == other.totalString &&
        vouchers == other.vouchers &&
        weight == other.weight;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, categories.hashCode);
    _$hash = $jc(_$hash, customFields.hashCode);
    _$hash = $jc(_$hash, downloadables.hashCode);
    _$hash = $jc(_$hash, downloadablesZipped.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, images.hashCode);
    _$hash = $jc(_$hash, isDiscounted.hashCode);
    _$hash = $jc(_$hash, isExternalProduct.hashCode);
    _$hash = $jc(_$hash, isTaxable.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, orderProductId.hashCode);
    _$hash = $jc(_$hash, parentId.hashCode);
    _$hash = $jc(_$hash, price.hashCode);
    _$hash = $jc(_$hash, productClass.hashCode);
    _$hash = $jc(_$hash, quantity.hashCode);
    _$hash = $jc(_$hash, shortDescription.hashCode);
    _$hash = $jc(_$hash, sku.hashCode);
    _$hash = $jc(_$hash, total.hashCode);
    _$hash = $jc(_$hash, totalString.hashCode);
    _$hash = $jc(_$hash, vouchers.hashCode);
    _$hash = $jc(_$hash, weight.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'OrderProduct')
          ..add('categories', categories)
          ..add('customFields', customFields)
          ..add('downloadables', downloadables)
          ..add('downloadablesZipped', downloadablesZipped)
          ..add('id', id)
          ..add('images', images)
          ..add('isDiscounted', isDiscounted)
          ..add('isExternalProduct', isExternalProduct)
          ..add('isTaxable', isTaxable)
          ..add('name', name)
          ..add('orderProductId', orderProductId)
          ..add('parentId', parentId)
          ..add('price', price)
          ..add('productClass', productClass)
          ..add('quantity', quantity)
          ..add('shortDescription', shortDescription)
          ..add('sku', sku)
          ..add('total', total)
          ..add('totalString', totalString)
          ..add('vouchers', vouchers)
          ..add('weight', weight))
        .toString();
  }
}

class OrderProductBuilder
    implements Builder<OrderProduct, OrderProductBuilder> {
  _$OrderProduct? _$v;

  ListBuilder<BuiltMap<String, JsonObject?>>? _categories;
  ListBuilder<BuiltMap<String, JsonObject?>> get categories =>
      _$this._categories ??= ListBuilder<BuiltMap<String, JsonObject?>>();
  set categories(ListBuilder<BuiltMap<String, JsonObject?>>? categories) =>
      _$this._categories = categories;

  ListBuilder<ProductCustomField>? _customFields;
  ListBuilder<ProductCustomField> get customFields =>
      _$this._customFields ??= ListBuilder<ProductCustomField>();
  set customFields(ListBuilder<ProductCustomField>? customFields) =>
      _$this._customFields = customFields;

  ListBuilder<BuiltMap<String, JsonObject?>>? _downloadables;
  ListBuilder<BuiltMap<String, JsonObject?>> get downloadables =>
      _$this._downloadables ??= ListBuilder<BuiltMap<String, JsonObject?>>();
  set downloadables(
    ListBuilder<BuiltMap<String, JsonObject?>>? downloadables,
  ) => _$this._downloadables = downloadables;

  MapBuilder<String, JsonObject?>? _downloadablesZipped;
  MapBuilder<String, JsonObject?> get downloadablesZipped =>
      _$this._downloadablesZipped ??= MapBuilder<String, JsonObject?>();
  set downloadablesZipped(
    MapBuilder<String, JsonObject?>? downloadablesZipped,
  ) => _$this._downloadablesZipped = downloadablesZipped;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  ListBuilder<Image>? _images;
  ListBuilder<Image> get images => _$this._images ??= ListBuilder<Image>();
  set images(ListBuilder<Image>? images) => _$this._images = images;

  bool? _isDiscounted;
  bool? get isDiscounted => _$this._isDiscounted;
  set isDiscounted(bool? isDiscounted) => _$this._isDiscounted = isDiscounted;

  bool? _isExternalProduct;
  bool? get isExternalProduct => _$this._isExternalProduct;
  set isExternalProduct(bool? isExternalProduct) =>
      _$this._isExternalProduct = isExternalProduct;

  bool? _isTaxable;
  bool? get isTaxable => _$this._isTaxable;
  set isTaxable(bool? isTaxable) => _$this._isTaxable = isTaxable;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  int? _orderProductId;
  int? get orderProductId => _$this._orderProductId;
  set orderProductId(int? orderProductId) =>
      _$this._orderProductId = orderProductId;

  String? _parentId;
  String? get parentId => _$this._parentId;
  set parentId(String? parentId) => _$this._parentId = parentId;

  JsonObject? _price;
  JsonObject? get price => _$this._price;
  set price(JsonObject? price) => _$this._price = price;

  JsonObject? _productClass;
  JsonObject? get productClass => _$this._productClass;
  set productClass(JsonObject? productClass) =>
      _$this._productClass = productClass;

  int? _quantity;
  int? get quantity => _$this._quantity;
  set quantity(int? quantity) => _$this._quantity = quantity;

  MapBuilder<String, JsonObject?>? _shortDescription;
  MapBuilder<String, JsonObject?> get shortDescription =>
      _$this._shortDescription ??= MapBuilder<String, JsonObject?>();
  set shortDescription(MapBuilder<String, JsonObject?>? shortDescription) =>
      _$this._shortDescription = shortDescription;

  String? _sku;
  String? get sku => _$this._sku;
  set sku(String? sku) => _$this._sku = sku;

  String? _total;
  String? get total => _$this._total;
  set total(String? total) => _$this._total = total;

  String? _totalString;
  String? get totalString => _$this._totalString;
  set totalString(String? totalString) => _$this._totalString = totalString;

  ListBuilder<BuiltMap<String, JsonObject?>>? _vouchers;
  ListBuilder<BuiltMap<String, JsonObject?>> get vouchers =>
      _$this._vouchers ??= ListBuilder<BuiltMap<String, JsonObject?>>();
  set vouchers(ListBuilder<BuiltMap<String, JsonObject?>>? vouchers) =>
      _$this._vouchers = vouchers;

  MapBuilder<String, JsonObject?>? _weight;
  MapBuilder<String, JsonObject?> get weight =>
      _$this._weight ??= MapBuilder<String, JsonObject?>();
  set weight(MapBuilder<String, JsonObject?>? weight) =>
      _$this._weight = weight;

  OrderProductBuilder() {
    OrderProduct._defaults(this);
  }

  OrderProductBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _categories = $v.categories?.toBuilder();
      _customFields = $v.customFields?.toBuilder();
      _downloadables = $v.downloadables?.toBuilder();
      _downloadablesZipped = $v.downloadablesZipped?.toBuilder();
      _id = $v.id;
      _images = $v.images?.toBuilder();
      _isDiscounted = $v.isDiscounted;
      _isExternalProduct = $v.isExternalProduct;
      _isTaxable = $v.isTaxable;
      _name = $v.name;
      _orderProductId = $v.orderProductId;
      _parentId = $v.parentId;
      _price = $v.price;
      _productClass = $v.productClass;
      _quantity = $v.quantity;
      _shortDescription = $v.shortDescription?.toBuilder();
      _sku = $v.sku;
      _total = $v.total;
      _totalString = $v.totalString;
      _vouchers = $v.vouchers?.toBuilder();
      _weight = $v.weight?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(OrderProduct other) {
    _$v = other as _$OrderProduct;
  }

  @override
  void update(void Function(OrderProductBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  OrderProduct build() => _build();

  _$OrderProduct _build() {
    _$OrderProduct _$result;
    try {
      _$result =
          _$v ??
          _$OrderProduct._(
            categories: _categories?.build(),
            customFields: _customFields?.build(),
            downloadables: _downloadables?.build(),
            downloadablesZipped: _downloadablesZipped?.build(),
            id: id,
            images: _images?.build(),
            isDiscounted: isDiscounted,
            isExternalProduct: isExternalProduct,
            isTaxable: BuiltValueNullFieldError.checkNotNull(
              isTaxable,
              r'OrderProduct',
              'isTaxable',
            ),
            name: BuiltValueNullFieldError.checkNotNull(
              name,
              r'OrderProduct',
              'name',
            ),
            orderProductId: orderProductId,
            parentId: parentId,
            price: price,
            productClass: productClass,
            quantity: BuiltValueNullFieldError.checkNotNull(
              quantity,
              r'OrderProduct',
              'quantity',
            ),
            shortDescription: _shortDescription?.build(),
            sku: BuiltValueNullFieldError.checkNotNull(
              sku,
              r'OrderProduct',
              'sku',
            ),
            total: BuiltValueNullFieldError.checkNotNull(
              total,
              r'OrderProduct',
              'total',
            ),
            totalString: BuiltValueNullFieldError.checkNotNull(
              totalString,
              r'OrderProduct',
              'totalString',
            ),
            vouchers: _vouchers?.build(),
            weight: _weight?.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'categories';
        _categories?.build();
        _$failedField = 'customFields';
        _customFields?.build();
        _$failedField = 'downloadables';
        _downloadables?.build();
        _$failedField = 'downloadablesZipped';
        _downloadablesZipped?.build();

        _$failedField = 'images';
        _images?.build();

        _$failedField = 'shortDescription';
        _shortDescription?.build();

        _$failedField = 'vouchers';
        _vouchers?.build();
        _$failedField = 'weight';
        _weight?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'OrderProduct',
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
