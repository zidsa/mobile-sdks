// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wallet_redeem_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$WalletRedeemRequest extends WalletRedeemRequest {
  @override
  final num amount;

  factory _$WalletRedeemRequest([
    void Function(WalletRedeemRequestBuilder)? updates,
  ]) => (WalletRedeemRequestBuilder()..update(updates))._build();

  _$WalletRedeemRequest._({required this.amount}) : super._();
  @override
  WalletRedeemRequest rebuild(
    void Function(WalletRedeemRequestBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  WalletRedeemRequestBuilder toBuilder() =>
      WalletRedeemRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is WalletRedeemRequest && amount == other.amount;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, amount.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
      r'WalletRedeemRequest',
    )..add('amount', amount)).toString();
  }
}

class WalletRedeemRequestBuilder
    implements Builder<WalletRedeemRequest, WalletRedeemRequestBuilder> {
  _$WalletRedeemRequest? _$v;

  num? _amount;
  num? get amount => _$this._amount;
  set amount(num? amount) => _$this._amount = amount;

  WalletRedeemRequestBuilder() {
    WalletRedeemRequest._defaults(this);
  }

  WalletRedeemRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _amount = $v.amount;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(WalletRedeemRequest other) {
    _$v = other as _$WalletRedeemRequest;
  }

  @override
  void update(void Function(WalletRedeemRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  WalletRedeemRequest build() => _build();

  _$WalletRedeemRequest _build() {
    final _$result =
        _$v ??
        _$WalletRedeemRequest._(
          amount: BuiltValueNullFieldError.checkNotNull(
            amount,
            r'WalletRedeemRequest',
            'amount',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
