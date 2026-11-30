// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cart_totals.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$CartTotals extends CartTotals {
  @override
  final String code;
  @override
  final String title;
  @override
  final num value;
  @override
  final String valueString;

  factory _$CartTotals([void Function(CartTotalsBuilder)? updates]) =>
      (CartTotalsBuilder()..update(updates))._build();

  _$CartTotals._({
    required this.code,
    required this.title,
    required this.value,
    required this.valueString,
  }) : super._();
  @override
  CartTotals rebuild(void Function(CartTotalsBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  CartTotalsBuilder toBuilder() => CartTotalsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is CartTotals &&
        code == other.code &&
        title == other.title &&
        value == other.value &&
        valueString == other.valueString;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, code.hashCode);
    _$hash = $jc(_$hash, title.hashCode);
    _$hash = $jc(_$hash, value.hashCode);
    _$hash = $jc(_$hash, valueString.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'CartTotals')
          ..add('code', code)
          ..add('title', title)
          ..add('value', value)
          ..add('valueString', valueString))
        .toString();
  }
}

class CartTotalsBuilder implements Builder<CartTotals, CartTotalsBuilder> {
  _$CartTotals? _$v;

  String? _code;
  String? get code => _$this._code;
  set code(String? code) => _$this._code = code;

  String? _title;
  String? get title => _$this._title;
  set title(String? title) => _$this._title = title;

  num? _value;
  num? get value => _$this._value;
  set value(num? value) => _$this._value = value;

  String? _valueString;
  String? get valueString => _$this._valueString;
  set valueString(String? valueString) => _$this._valueString = valueString;

  CartTotalsBuilder() {
    CartTotals._defaults(this);
  }

  CartTotalsBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _code = $v.code;
      _title = $v.title;
      _value = $v.value;
      _valueString = $v.valueString;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(CartTotals other) {
    _$v = other as _$CartTotals;
  }

  @override
  void update(void Function(CartTotalsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  CartTotals build() => _build();

  _$CartTotals _build() {
    final _$result =
        _$v ??
        _$CartTotals._(
          code: BuiltValueNullFieldError.checkNotNull(
            code,
            r'CartTotals',
            'code',
          ),
          title: BuiltValueNullFieldError.checkNotNull(
            title,
            r'CartTotals',
            'title',
          ),
          value: BuiltValueNullFieldError.checkNotNull(
            value,
            r'CartTotals',
            'value',
          ),
          valueString: BuiltValueNullFieldError.checkNotNull(
            valueString,
            r'CartTotals',
            'valueString',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
