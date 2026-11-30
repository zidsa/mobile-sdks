// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'short_cart_product.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ShortCartProduct extends ShortCartProduct {
  @override
  final BuiltList<ProductCustomField>? customFields;
  @override
  final JsonObject? id;
  @override
  final String name;
  @override
  final num price;
  @override
  final String priceString;
  @override
  final String productId;
  @override
  final int quantity;

  factory _$ShortCartProduct([
    void Function(ShortCartProductBuilder)? updates,
  ]) => (ShortCartProductBuilder()..update(updates))._build();

  _$ShortCartProduct._({
    this.customFields,
    this.id,
    required this.name,
    required this.price,
    required this.priceString,
    required this.productId,
    required this.quantity,
  }) : super._();
  @override
  ShortCartProduct rebuild(void Function(ShortCartProductBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ShortCartProductBuilder toBuilder() =>
      ShortCartProductBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ShortCartProduct &&
        customFields == other.customFields &&
        id == other.id &&
        name == other.name &&
        price == other.price &&
        priceString == other.priceString &&
        productId == other.productId &&
        quantity == other.quantity;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, customFields.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, price.hashCode);
    _$hash = $jc(_$hash, priceString.hashCode);
    _$hash = $jc(_$hash, productId.hashCode);
    _$hash = $jc(_$hash, quantity.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ShortCartProduct')
          ..add('customFields', customFields)
          ..add('id', id)
          ..add('name', name)
          ..add('price', price)
          ..add('priceString', priceString)
          ..add('productId', productId)
          ..add('quantity', quantity))
        .toString();
  }
}

class ShortCartProductBuilder
    implements Builder<ShortCartProduct, ShortCartProductBuilder> {
  _$ShortCartProduct? _$v;

  ListBuilder<ProductCustomField>? _customFields;
  ListBuilder<ProductCustomField> get customFields =>
      _$this._customFields ??= ListBuilder<ProductCustomField>();
  set customFields(ListBuilder<ProductCustomField>? customFields) =>
      _$this._customFields = customFields;

  JsonObject? _id;
  JsonObject? get id => _$this._id;
  set id(JsonObject? id) => _$this._id = id;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  num? _price;
  num? get price => _$this._price;
  set price(num? price) => _$this._price = price;

  String? _priceString;
  String? get priceString => _$this._priceString;
  set priceString(String? priceString) => _$this._priceString = priceString;

  String? _productId;
  String? get productId => _$this._productId;
  set productId(String? productId) => _$this._productId = productId;

  int? _quantity;
  int? get quantity => _$this._quantity;
  set quantity(int? quantity) => _$this._quantity = quantity;

  ShortCartProductBuilder() {
    ShortCartProduct._defaults(this);
  }

  ShortCartProductBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _customFields = $v.customFields?.toBuilder();
      _id = $v.id;
      _name = $v.name;
      _price = $v.price;
      _priceString = $v.priceString;
      _productId = $v.productId;
      _quantity = $v.quantity;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ShortCartProduct other) {
    _$v = other as _$ShortCartProduct;
  }

  @override
  void update(void Function(ShortCartProductBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ShortCartProduct build() => _build();

  _$ShortCartProduct _build() {
    _$ShortCartProduct _$result;
    try {
      _$result =
          _$v ??
          _$ShortCartProduct._(
            customFields: _customFields?.build(),
            id: id,
            name: BuiltValueNullFieldError.checkNotNull(
              name,
              r'ShortCartProduct',
              'name',
            ),
            price: BuiltValueNullFieldError.checkNotNull(
              price,
              r'ShortCartProduct',
              'price',
            ),
            priceString: BuiltValueNullFieldError.checkNotNull(
              priceString,
              r'ShortCartProduct',
              'priceString',
            ),
            productId: BuiltValueNullFieldError.checkNotNull(
              productId,
              r'ShortCartProduct',
              'productId',
            ),
            quantity: BuiltValueNullFieldError.checkNotNull(
              quantity,
              r'ShortCartProduct',
              'quantity',
            ),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'customFields';
        _customFields?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'ShortCartProduct',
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
