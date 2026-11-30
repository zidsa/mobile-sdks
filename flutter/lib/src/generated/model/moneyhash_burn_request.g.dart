// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'moneyhash_burn_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$MoneyhashBurnRequest extends MoneyhashBurnRequest {
  @override
  final num amount;
  @override
  final String amountCurrency;
  @override
  final String loyaltyProgram;
  @override
  final String mobileWalletNumber;

  factory _$MoneyhashBurnRequest([
    void Function(MoneyhashBurnRequestBuilder)? updates,
  ]) => (MoneyhashBurnRequestBuilder()..update(updates))._build();

  _$MoneyhashBurnRequest._({
    required this.amount,
    required this.amountCurrency,
    required this.loyaltyProgram,
    required this.mobileWalletNumber,
  }) : super._();
  @override
  MoneyhashBurnRequest rebuild(
    void Function(MoneyhashBurnRequestBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  MoneyhashBurnRequestBuilder toBuilder() =>
      MoneyhashBurnRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is MoneyhashBurnRequest &&
        amount == other.amount &&
        amountCurrency == other.amountCurrency &&
        loyaltyProgram == other.loyaltyProgram &&
        mobileWalletNumber == other.mobileWalletNumber;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, amount.hashCode);
    _$hash = $jc(_$hash, amountCurrency.hashCode);
    _$hash = $jc(_$hash, loyaltyProgram.hashCode);
    _$hash = $jc(_$hash, mobileWalletNumber.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'MoneyhashBurnRequest')
          ..add('amount', amount)
          ..add('amountCurrency', amountCurrency)
          ..add('loyaltyProgram', loyaltyProgram)
          ..add('mobileWalletNumber', mobileWalletNumber))
        .toString();
  }
}

class MoneyhashBurnRequestBuilder
    implements Builder<MoneyhashBurnRequest, MoneyhashBurnRequestBuilder> {
  _$MoneyhashBurnRequest? _$v;

  num? _amount;
  num? get amount => _$this._amount;
  set amount(num? amount) => _$this._amount = amount;

  String? _amountCurrency;
  String? get amountCurrency => _$this._amountCurrency;
  set amountCurrency(String? amountCurrency) =>
      _$this._amountCurrency = amountCurrency;

  String? _loyaltyProgram;
  String? get loyaltyProgram => _$this._loyaltyProgram;
  set loyaltyProgram(String? loyaltyProgram) =>
      _$this._loyaltyProgram = loyaltyProgram;

  String? _mobileWalletNumber;
  String? get mobileWalletNumber => _$this._mobileWalletNumber;
  set mobileWalletNumber(String? mobileWalletNumber) =>
      _$this._mobileWalletNumber = mobileWalletNumber;

  MoneyhashBurnRequestBuilder() {
    MoneyhashBurnRequest._defaults(this);
  }

  MoneyhashBurnRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _amount = $v.amount;
      _amountCurrency = $v.amountCurrency;
      _loyaltyProgram = $v.loyaltyProgram;
      _mobileWalletNumber = $v.mobileWalletNumber;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(MoneyhashBurnRequest other) {
    _$v = other as _$MoneyhashBurnRequest;
  }

  @override
  void update(void Function(MoneyhashBurnRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  MoneyhashBurnRequest build() => _build();

  _$MoneyhashBurnRequest _build() {
    final _$result =
        _$v ??
        _$MoneyhashBurnRequest._(
          amount: BuiltValueNullFieldError.checkNotNull(
            amount,
            r'MoneyhashBurnRequest',
            'amount',
          ),
          amountCurrency: BuiltValueNullFieldError.checkNotNull(
            amountCurrency,
            r'MoneyhashBurnRequest',
            'amountCurrency',
          ),
          loyaltyProgram: BuiltValueNullFieldError.checkNotNull(
            loyaltyProgram,
            r'MoneyhashBurnRequest',
            'loyaltyProgram',
          ),
          mobileWalletNumber: BuiltValueNullFieldError.checkNotNull(
            mobileWalletNumber,
            r'MoneyhashBurnRequest',
            'mobileWalletNumber',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
