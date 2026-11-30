// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'return_shipping_fee.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ReturnShippingFee extends ReturnShippingFee {
  @override
  final num amount;
  @override
  final String amountString;

  factory _$ReturnShippingFee([
    void Function(ReturnShippingFeeBuilder)? updates,
  ]) => (ReturnShippingFeeBuilder()..update(updates))._build();

  _$ReturnShippingFee._({required this.amount, required this.amountString})
    : super._();
  @override
  ReturnShippingFee rebuild(void Function(ReturnShippingFeeBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ReturnShippingFeeBuilder toBuilder() =>
      ReturnShippingFeeBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ReturnShippingFee &&
        amount == other.amount &&
        amountString == other.amountString;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, amount.hashCode);
    _$hash = $jc(_$hash, amountString.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ReturnShippingFee')
          ..add('amount', amount)
          ..add('amountString', amountString))
        .toString();
  }
}

class ReturnShippingFeeBuilder
    implements Builder<ReturnShippingFee, ReturnShippingFeeBuilder> {
  _$ReturnShippingFee? _$v;

  num? _amount;
  num? get amount => _$this._amount;
  set amount(num? amount) => _$this._amount = amount;

  String? _amountString;
  String? get amountString => _$this._amountString;
  set amountString(String? amountString) => _$this._amountString = amountString;

  ReturnShippingFeeBuilder() {
    ReturnShippingFee._defaults(this);
  }

  ReturnShippingFeeBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _amount = $v.amount;
      _amountString = $v.amountString;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ReturnShippingFee other) {
    _$v = other as _$ReturnShippingFee;
  }

  @override
  void update(void Function(ReturnShippingFeeBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ReturnShippingFee build() => _build();

  _$ReturnShippingFee _build() {
    final _$result =
        _$v ??
        _$ReturnShippingFee._(
          amount: BuiltValueNullFieldError.checkNotNull(
            amount,
            r'ReturnShippingFee',
            'amount',
          ),
          amountString: BuiltValueNullFieldError.checkNotNull(
            amountString,
            r'ReturnShippingFee',
            'amountString',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
