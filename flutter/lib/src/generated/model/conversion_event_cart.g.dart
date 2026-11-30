// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'conversion_event_cart.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ConversionEventCart extends ConversionEventCart {
  @override
  final String? currency;
  @override
  final JsonObject? id;
  @override
  final BuiltList<ConversionEventProduct>? products;
  @override
  final num? totalValue;

  factory _$ConversionEventCart([
    void Function(ConversionEventCartBuilder)? updates,
  ]) => (ConversionEventCartBuilder()..update(updates))._build();

  _$ConversionEventCart._({
    this.currency,
    this.id,
    this.products,
    this.totalValue,
  }) : super._();
  @override
  ConversionEventCart rebuild(
    void Function(ConversionEventCartBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  ConversionEventCartBuilder toBuilder() =>
      ConversionEventCartBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ConversionEventCart &&
        currency == other.currency &&
        id == other.id &&
        products == other.products &&
        totalValue == other.totalValue;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, currency.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, products.hashCode);
    _$hash = $jc(_$hash, totalValue.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ConversionEventCart')
          ..add('currency', currency)
          ..add('id', id)
          ..add('products', products)
          ..add('totalValue', totalValue))
        .toString();
  }
}

class ConversionEventCartBuilder
    implements Builder<ConversionEventCart, ConversionEventCartBuilder> {
  _$ConversionEventCart? _$v;

  String? _currency;
  String? get currency => _$this._currency;
  set currency(String? currency) => _$this._currency = currency;

  JsonObject? _id;
  JsonObject? get id => _$this._id;
  set id(JsonObject? id) => _$this._id = id;

  ListBuilder<ConversionEventProduct>? _products;
  ListBuilder<ConversionEventProduct> get products =>
      _$this._products ??= ListBuilder<ConversionEventProduct>();
  set products(ListBuilder<ConversionEventProduct>? products) =>
      _$this._products = products;

  num? _totalValue;
  num? get totalValue => _$this._totalValue;
  set totalValue(num? totalValue) => _$this._totalValue = totalValue;

  ConversionEventCartBuilder() {
    ConversionEventCart._defaults(this);
  }

  ConversionEventCartBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _currency = $v.currency;
      _id = $v.id;
      _products = $v.products?.toBuilder();
      _totalValue = $v.totalValue;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ConversionEventCart other) {
    _$v = other as _$ConversionEventCart;
  }

  @override
  void update(void Function(ConversionEventCartBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ConversionEventCart build() => _build();

  _$ConversionEventCart _build() {
    _$ConversionEventCart _$result;
    try {
      _$result =
          _$v ??
          _$ConversionEventCart._(
            currency: currency,
            id: id,
            products: _products?.build(),
            totalValue: totalValue,
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'products';
        _products?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'ConversionEventCart',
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
