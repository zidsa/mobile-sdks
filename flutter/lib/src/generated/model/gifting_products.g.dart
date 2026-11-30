// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'gifting_products.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$GiftingProducts extends GiftingProducts {
  @override
  final BuiltList<GiftingProduct>? products;

  factory _$GiftingProducts([void Function(GiftingProductsBuilder)? updates]) =>
      (GiftingProductsBuilder()..update(updates))._build();

  _$GiftingProducts._({this.products}) : super._();
  @override
  GiftingProducts rebuild(void Function(GiftingProductsBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GiftingProductsBuilder toBuilder() => GiftingProductsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GiftingProducts && products == other.products;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, products.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
      r'GiftingProducts',
    )..add('products', products)).toString();
  }
}

class GiftingProductsBuilder
    implements Builder<GiftingProducts, GiftingProductsBuilder> {
  _$GiftingProducts? _$v;

  ListBuilder<GiftingProduct>? _products;
  ListBuilder<GiftingProduct> get products =>
      _$this._products ??= ListBuilder<GiftingProduct>();
  set products(ListBuilder<GiftingProduct>? products) =>
      _$this._products = products;

  GiftingProductsBuilder() {
    GiftingProducts._defaults(this);
  }

  GiftingProductsBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _products = $v.products?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GiftingProducts other) {
    _$v = other as _$GiftingProducts;
  }

  @override
  void update(void Function(GiftingProductsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GiftingProducts build() => _build();

  _$GiftingProducts _build() {
    _$GiftingProducts _$result;
    try {
      _$result = _$v ?? _$GiftingProducts._(products: _products?.build());
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'products';
        _products?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'GiftingProducts',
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
