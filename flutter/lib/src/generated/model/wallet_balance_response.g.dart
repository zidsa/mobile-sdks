// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wallet_balance_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$WalletBalanceResponse extends WalletBalanceResponse {
  @override
  final num balance;
  @override
  final String currency;
  @override
  final num heldBalance;
  @override
  final num pendingCashback;
  @override
  final num totalBalance;

  factory _$WalletBalanceResponse([
    void Function(WalletBalanceResponseBuilder)? updates,
  ]) => (WalletBalanceResponseBuilder()..update(updates))._build();

  _$WalletBalanceResponse._({
    required this.balance,
    required this.currency,
    required this.heldBalance,
    required this.pendingCashback,
    required this.totalBalance,
  }) : super._();
  @override
  WalletBalanceResponse rebuild(
    void Function(WalletBalanceResponseBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  WalletBalanceResponseBuilder toBuilder() =>
      WalletBalanceResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is WalletBalanceResponse &&
        balance == other.balance &&
        currency == other.currency &&
        heldBalance == other.heldBalance &&
        pendingCashback == other.pendingCashback &&
        totalBalance == other.totalBalance;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, balance.hashCode);
    _$hash = $jc(_$hash, currency.hashCode);
    _$hash = $jc(_$hash, heldBalance.hashCode);
    _$hash = $jc(_$hash, pendingCashback.hashCode);
    _$hash = $jc(_$hash, totalBalance.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'WalletBalanceResponse')
          ..add('balance', balance)
          ..add('currency', currency)
          ..add('heldBalance', heldBalance)
          ..add('pendingCashback', pendingCashback)
          ..add('totalBalance', totalBalance))
        .toString();
  }
}

class WalletBalanceResponseBuilder
    implements Builder<WalletBalanceResponse, WalletBalanceResponseBuilder> {
  _$WalletBalanceResponse? _$v;

  num? _balance;
  num? get balance => _$this._balance;
  set balance(num? balance) => _$this._balance = balance;

  String? _currency;
  String? get currency => _$this._currency;
  set currency(String? currency) => _$this._currency = currency;

  num? _heldBalance;
  num? get heldBalance => _$this._heldBalance;
  set heldBalance(num? heldBalance) => _$this._heldBalance = heldBalance;

  num? _pendingCashback;
  num? get pendingCashback => _$this._pendingCashback;
  set pendingCashback(num? pendingCashback) =>
      _$this._pendingCashback = pendingCashback;

  num? _totalBalance;
  num? get totalBalance => _$this._totalBalance;
  set totalBalance(num? totalBalance) => _$this._totalBalance = totalBalance;

  WalletBalanceResponseBuilder() {
    WalletBalanceResponse._defaults(this);
  }

  WalletBalanceResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _balance = $v.balance;
      _currency = $v.currency;
      _heldBalance = $v.heldBalance;
      _pendingCashback = $v.pendingCashback;
      _totalBalance = $v.totalBalance;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(WalletBalanceResponse other) {
    _$v = other as _$WalletBalanceResponse;
  }

  @override
  void update(void Function(WalletBalanceResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  WalletBalanceResponse build() => _build();

  _$WalletBalanceResponse _build() {
    final _$result =
        _$v ??
        _$WalletBalanceResponse._(
          balance: BuiltValueNullFieldError.checkNotNull(
            balance,
            r'WalletBalanceResponse',
            'balance',
          ),
          currency: BuiltValueNullFieldError.checkNotNull(
            currency,
            r'WalletBalanceResponse',
            'currency',
          ),
          heldBalance: BuiltValueNullFieldError.checkNotNull(
            heldBalance,
            r'WalletBalanceResponse',
            'heldBalance',
          ),
          pendingCashback: BuiltValueNullFieldError.checkNotNull(
            pendingCashback,
            r'WalletBalanceResponse',
            'pendingCashback',
          ),
          totalBalance: BuiltValueNullFieldError.checkNotNull(
            totalBalance,
            r'WalletBalanceResponse',
            'totalBalance',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
