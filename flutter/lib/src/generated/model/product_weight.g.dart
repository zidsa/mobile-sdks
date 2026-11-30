// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_weight.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ProductWeight extends ProductWeight {
  @override
  final String? unit;
  @override
  final num? value;

  factory _$ProductWeight([void Function(ProductWeightBuilder)? updates]) =>
      (ProductWeightBuilder()..update(updates))._build();

  _$ProductWeight._({this.unit, this.value}) : super._();
  @override
  ProductWeight rebuild(void Function(ProductWeightBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ProductWeightBuilder toBuilder() => ProductWeightBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ProductWeight && unit == other.unit && value == other.value;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, unit.hashCode);
    _$hash = $jc(_$hash, value.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ProductWeight')
          ..add('unit', unit)
          ..add('value', value))
        .toString();
  }
}

class ProductWeightBuilder
    implements Builder<ProductWeight, ProductWeightBuilder> {
  _$ProductWeight? _$v;

  String? _unit;
  String? get unit => _$this._unit;
  set unit(String? unit) => _$this._unit = unit;

  num? _value;
  num? get value => _$this._value;
  set value(num? value) => _$this._value = value;

  ProductWeightBuilder() {
    ProductWeight._defaults(this);
  }

  ProductWeightBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _unit = $v.unit;
      _value = $v.value;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ProductWeight other) {
    _$v = other as _$ProductWeight;
  }

  @override
  void update(void Function(ProductWeightBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ProductWeight build() => _build();

  _$ProductWeight _build() {
    final _$result = _$v ?? _$ProductWeight._(unit: unit, value: value);
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
