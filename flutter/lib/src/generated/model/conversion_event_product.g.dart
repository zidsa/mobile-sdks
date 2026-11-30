// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'conversion_event_product.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ConversionEventProduct extends ConversionEventProduct {
  @override
  final BuiltList<JsonObject?>? categories;
  @override
  final String? currency;
  @override
  final JsonObject? id;
  @override
  final String? name;
  @override
  final JsonObject? parentId;
  @override
  final num? price;
  @override
  final int? quantity;
  @override
  final num? salePrice;
  @override
  final String? sku;

  factory _$ConversionEventProduct([
    void Function(ConversionEventProductBuilder)? updates,
  ]) => (ConversionEventProductBuilder()..update(updates))._build();

  _$ConversionEventProduct._({
    this.categories,
    this.currency,
    this.id,
    this.name,
    this.parentId,
    this.price,
    this.quantity,
    this.salePrice,
    this.sku,
  }) : super._();
  @override
  ConversionEventProduct rebuild(
    void Function(ConversionEventProductBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  ConversionEventProductBuilder toBuilder() =>
      ConversionEventProductBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ConversionEventProduct &&
        categories == other.categories &&
        currency == other.currency &&
        id == other.id &&
        name == other.name &&
        parentId == other.parentId &&
        price == other.price &&
        quantity == other.quantity &&
        salePrice == other.salePrice &&
        sku == other.sku;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, categories.hashCode);
    _$hash = $jc(_$hash, currency.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, parentId.hashCode);
    _$hash = $jc(_$hash, price.hashCode);
    _$hash = $jc(_$hash, quantity.hashCode);
    _$hash = $jc(_$hash, salePrice.hashCode);
    _$hash = $jc(_$hash, sku.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ConversionEventProduct')
          ..add('categories', categories)
          ..add('currency', currency)
          ..add('id', id)
          ..add('name', name)
          ..add('parentId', parentId)
          ..add('price', price)
          ..add('quantity', quantity)
          ..add('salePrice', salePrice)
          ..add('sku', sku))
        .toString();
  }
}

class ConversionEventProductBuilder
    implements Builder<ConversionEventProduct, ConversionEventProductBuilder> {
  _$ConversionEventProduct? _$v;

  ListBuilder<JsonObject?>? _categories;
  ListBuilder<JsonObject?> get categories =>
      _$this._categories ??= ListBuilder<JsonObject?>();
  set categories(ListBuilder<JsonObject?>? categories) =>
      _$this._categories = categories;

  String? _currency;
  String? get currency => _$this._currency;
  set currency(String? currency) => _$this._currency = currency;

  JsonObject? _id;
  JsonObject? get id => _$this._id;
  set id(JsonObject? id) => _$this._id = id;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  JsonObject? _parentId;
  JsonObject? get parentId => _$this._parentId;
  set parentId(JsonObject? parentId) => _$this._parentId = parentId;

  num? _price;
  num? get price => _$this._price;
  set price(num? price) => _$this._price = price;

  int? _quantity;
  int? get quantity => _$this._quantity;
  set quantity(int? quantity) => _$this._quantity = quantity;

  num? _salePrice;
  num? get salePrice => _$this._salePrice;
  set salePrice(num? salePrice) => _$this._salePrice = salePrice;

  String? _sku;
  String? get sku => _$this._sku;
  set sku(String? sku) => _$this._sku = sku;

  ConversionEventProductBuilder() {
    ConversionEventProduct._defaults(this);
  }

  ConversionEventProductBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _categories = $v.categories?.toBuilder();
      _currency = $v.currency;
      _id = $v.id;
      _name = $v.name;
      _parentId = $v.parentId;
      _price = $v.price;
      _quantity = $v.quantity;
      _salePrice = $v.salePrice;
      _sku = $v.sku;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ConversionEventProduct other) {
    _$v = other as _$ConversionEventProduct;
  }

  @override
  void update(void Function(ConversionEventProductBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ConversionEventProduct build() => _build();

  _$ConversionEventProduct _build() {
    _$ConversionEventProduct _$result;
    try {
      _$result =
          _$v ??
          _$ConversionEventProduct._(
            categories: _categories?.build(),
            currency: currency,
            id: id,
            name: name,
            parentId: parentId,
            price: price,
            quantity: quantity,
            salePrice: salePrice,
            sku: sku,
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'categories';
        _categories?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'ConversionEventProduct',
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
