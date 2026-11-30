// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cart_currency.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$CartCurrency extends CartCurrency {
  @override
  final Currency? cartCurrency;
  @override
  final Currency? cartStoreCurrency;

  factory _$CartCurrency([void Function(CartCurrencyBuilder)? updates]) =>
      (CartCurrencyBuilder()..update(updates))._build();

  _$CartCurrency._({this.cartCurrency, this.cartStoreCurrency}) : super._();
  @override
  CartCurrency rebuild(void Function(CartCurrencyBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  CartCurrencyBuilder toBuilder() => CartCurrencyBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is CartCurrency &&
        cartCurrency == other.cartCurrency &&
        cartStoreCurrency == other.cartStoreCurrency;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, cartCurrency.hashCode);
    _$hash = $jc(_$hash, cartStoreCurrency.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'CartCurrency')
          ..add('cartCurrency', cartCurrency)
          ..add('cartStoreCurrency', cartStoreCurrency))
        .toString();
  }
}

class CartCurrencyBuilder
    implements Builder<CartCurrency, CartCurrencyBuilder> {
  _$CartCurrency? _$v;

  CurrencyBuilder? _cartCurrency;
  CurrencyBuilder get cartCurrency =>
      _$this._cartCurrency ??= CurrencyBuilder();
  set cartCurrency(CurrencyBuilder? cartCurrency) =>
      _$this._cartCurrency = cartCurrency;

  CurrencyBuilder? _cartStoreCurrency;
  CurrencyBuilder get cartStoreCurrency =>
      _$this._cartStoreCurrency ??= CurrencyBuilder();
  set cartStoreCurrency(CurrencyBuilder? cartStoreCurrency) =>
      _$this._cartStoreCurrency = cartStoreCurrency;

  CartCurrencyBuilder() {
    CartCurrency._defaults(this);
  }

  CartCurrencyBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _cartCurrency = $v.cartCurrency?.toBuilder();
      _cartStoreCurrency = $v.cartStoreCurrency?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(CartCurrency other) {
    _$v = other as _$CartCurrency;
  }

  @override
  void update(void Function(CartCurrencyBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  CartCurrency build() => _build();

  _$CartCurrency _build() {
    _$CartCurrency _$result;
    try {
      _$result =
          _$v ??
          _$CartCurrency._(
            cartCurrency: _cartCurrency?.build(),
            cartStoreCurrency: _cartStoreCurrency?.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'cartCurrency';
        _cartCurrency?.build();
        _$failedField = 'cartStoreCurrency';
        _cartStoreCurrency?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'CartCurrency',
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
