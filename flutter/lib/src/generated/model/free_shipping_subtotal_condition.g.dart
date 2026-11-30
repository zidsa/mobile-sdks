// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'free_shipping_subtotal_condition.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$FreeShippingSubtotalCondition extends FreeShippingSubtotalCondition {
  @override
  final num? cartTotal;
  @override
  final num? max;
  @override
  final String? maxString;
  @override
  final num? min;
  @override
  final String? minString;
  @override
  final num? productsSubtotal;
  @override
  final int? productsSubtotalPercentageFromMin;
  @override
  final num? remaining;
  @override
  final String? status;

  factory _$FreeShippingSubtotalCondition([
    void Function(FreeShippingSubtotalConditionBuilder)? updates,
  ]) => (FreeShippingSubtotalConditionBuilder()..update(updates))._build();

  _$FreeShippingSubtotalCondition._({
    this.cartTotal,
    this.max,
    this.maxString,
    this.min,
    this.minString,
    this.productsSubtotal,
    this.productsSubtotalPercentageFromMin,
    this.remaining,
    this.status,
  }) : super._();
  @override
  FreeShippingSubtotalCondition rebuild(
    void Function(FreeShippingSubtotalConditionBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  FreeShippingSubtotalConditionBuilder toBuilder() =>
      FreeShippingSubtotalConditionBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is FreeShippingSubtotalCondition &&
        cartTotal == other.cartTotal &&
        max == other.max &&
        maxString == other.maxString &&
        min == other.min &&
        minString == other.minString &&
        productsSubtotal == other.productsSubtotal &&
        productsSubtotalPercentageFromMin ==
            other.productsSubtotalPercentageFromMin &&
        remaining == other.remaining &&
        status == other.status;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, cartTotal.hashCode);
    _$hash = $jc(_$hash, max.hashCode);
    _$hash = $jc(_$hash, maxString.hashCode);
    _$hash = $jc(_$hash, min.hashCode);
    _$hash = $jc(_$hash, minString.hashCode);
    _$hash = $jc(_$hash, productsSubtotal.hashCode);
    _$hash = $jc(_$hash, productsSubtotalPercentageFromMin.hashCode);
    _$hash = $jc(_$hash, remaining.hashCode);
    _$hash = $jc(_$hash, status.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'FreeShippingSubtotalCondition')
          ..add('cartTotal', cartTotal)
          ..add('max', max)
          ..add('maxString', maxString)
          ..add('min', min)
          ..add('minString', minString)
          ..add('productsSubtotal', productsSubtotal)
          ..add(
            'productsSubtotalPercentageFromMin',
            productsSubtotalPercentageFromMin,
          )
          ..add('remaining', remaining)
          ..add('status', status))
        .toString();
  }
}

class FreeShippingSubtotalConditionBuilder
    implements
        Builder<
          FreeShippingSubtotalCondition,
          FreeShippingSubtotalConditionBuilder
        > {
  _$FreeShippingSubtotalCondition? _$v;

  num? _cartTotal;
  num? get cartTotal => _$this._cartTotal;
  set cartTotal(num? cartTotal) => _$this._cartTotal = cartTotal;

  num? _max;
  num? get max => _$this._max;
  set max(num? max) => _$this._max = max;

  String? _maxString;
  String? get maxString => _$this._maxString;
  set maxString(String? maxString) => _$this._maxString = maxString;

  num? _min;
  num? get min => _$this._min;
  set min(num? min) => _$this._min = min;

  String? _minString;
  String? get minString => _$this._minString;
  set minString(String? minString) => _$this._minString = minString;

  num? _productsSubtotal;
  num? get productsSubtotal => _$this._productsSubtotal;
  set productsSubtotal(num? productsSubtotal) =>
      _$this._productsSubtotal = productsSubtotal;

  int? _productsSubtotalPercentageFromMin;
  int? get productsSubtotalPercentageFromMin =>
      _$this._productsSubtotalPercentageFromMin;
  set productsSubtotalPercentageFromMin(
    int? productsSubtotalPercentageFromMin,
  ) => _$this._productsSubtotalPercentageFromMin =
      productsSubtotalPercentageFromMin;

  num? _remaining;
  num? get remaining => _$this._remaining;
  set remaining(num? remaining) => _$this._remaining = remaining;

  String? _status;
  String? get status => _$this._status;
  set status(String? status) => _$this._status = status;

  FreeShippingSubtotalConditionBuilder() {
    FreeShippingSubtotalCondition._defaults(this);
  }

  FreeShippingSubtotalConditionBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _cartTotal = $v.cartTotal;
      _max = $v.max;
      _maxString = $v.maxString;
      _min = $v.min;
      _minString = $v.minString;
      _productsSubtotal = $v.productsSubtotal;
      _productsSubtotalPercentageFromMin = $v.productsSubtotalPercentageFromMin;
      _remaining = $v.remaining;
      _status = $v.status;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(FreeShippingSubtotalCondition other) {
    _$v = other as _$FreeShippingSubtotalCondition;
  }

  @override
  void update(void Function(FreeShippingSubtotalConditionBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  FreeShippingSubtotalCondition build() => _build();

  _$FreeShippingSubtotalCondition _build() {
    final _$result =
        _$v ??
        _$FreeShippingSubtotalCondition._(
          cartTotal: cartTotal,
          max: max,
          maxString: maxString,
          min: min,
          minString: minString,
          productsSubtotal: productsSubtotal,
          productsSubtotalPercentageFromMin: productsSubtotalPercentageFromMin,
          remaining: remaining,
          status: status,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
