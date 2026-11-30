// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wallet_redeem_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$WalletRedeemResponse extends WalletRedeemResponse {
  @override
  final String amount;
  @override
  final String cartId;
  @override
  final DateTime createdAt;
  @override
  final String currency;
  @override
  final int customerId;
  @override
  final String id;
  @override
  final String? orderId;
  @override
  final String status;
  @override
  final int storeId;
  @override
  final String transactionNumber;
  @override
  final DateTime updatedAt;

  factory _$WalletRedeemResponse([
    void Function(WalletRedeemResponseBuilder)? updates,
  ]) => (WalletRedeemResponseBuilder()..update(updates))._build();

  _$WalletRedeemResponse._({
    required this.amount,
    required this.cartId,
    required this.createdAt,
    required this.currency,
    required this.customerId,
    required this.id,
    this.orderId,
    required this.status,
    required this.storeId,
    required this.transactionNumber,
    required this.updatedAt,
  }) : super._();
  @override
  WalletRedeemResponse rebuild(
    void Function(WalletRedeemResponseBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  WalletRedeemResponseBuilder toBuilder() =>
      WalletRedeemResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is WalletRedeemResponse &&
        amount == other.amount &&
        cartId == other.cartId &&
        createdAt == other.createdAt &&
        currency == other.currency &&
        customerId == other.customerId &&
        id == other.id &&
        orderId == other.orderId &&
        status == other.status &&
        storeId == other.storeId &&
        transactionNumber == other.transactionNumber &&
        updatedAt == other.updatedAt;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, amount.hashCode);
    _$hash = $jc(_$hash, cartId.hashCode);
    _$hash = $jc(_$hash, createdAt.hashCode);
    _$hash = $jc(_$hash, currency.hashCode);
    _$hash = $jc(_$hash, customerId.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, orderId.hashCode);
    _$hash = $jc(_$hash, status.hashCode);
    _$hash = $jc(_$hash, storeId.hashCode);
    _$hash = $jc(_$hash, transactionNumber.hashCode);
    _$hash = $jc(_$hash, updatedAt.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'WalletRedeemResponse')
          ..add('amount', amount)
          ..add('cartId', cartId)
          ..add('createdAt', createdAt)
          ..add('currency', currency)
          ..add('customerId', customerId)
          ..add('id', id)
          ..add('orderId', orderId)
          ..add('status', status)
          ..add('storeId', storeId)
          ..add('transactionNumber', transactionNumber)
          ..add('updatedAt', updatedAt))
        .toString();
  }
}

class WalletRedeemResponseBuilder
    implements Builder<WalletRedeemResponse, WalletRedeemResponseBuilder> {
  _$WalletRedeemResponse? _$v;

  String? _amount;
  String? get amount => _$this._amount;
  set amount(String? amount) => _$this._amount = amount;

  String? _cartId;
  String? get cartId => _$this._cartId;
  set cartId(String? cartId) => _$this._cartId = cartId;

  DateTime? _createdAt;
  DateTime? get createdAt => _$this._createdAt;
  set createdAt(DateTime? createdAt) => _$this._createdAt = createdAt;

  String? _currency;
  String? get currency => _$this._currency;
  set currency(String? currency) => _$this._currency = currency;

  int? _customerId;
  int? get customerId => _$this._customerId;
  set customerId(int? customerId) => _$this._customerId = customerId;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _orderId;
  String? get orderId => _$this._orderId;
  set orderId(String? orderId) => _$this._orderId = orderId;

  String? _status;
  String? get status => _$this._status;
  set status(String? status) => _$this._status = status;

  int? _storeId;
  int? get storeId => _$this._storeId;
  set storeId(int? storeId) => _$this._storeId = storeId;

  String? _transactionNumber;
  String? get transactionNumber => _$this._transactionNumber;
  set transactionNumber(String? transactionNumber) =>
      _$this._transactionNumber = transactionNumber;

  DateTime? _updatedAt;
  DateTime? get updatedAt => _$this._updatedAt;
  set updatedAt(DateTime? updatedAt) => _$this._updatedAt = updatedAt;

  WalletRedeemResponseBuilder() {
    WalletRedeemResponse._defaults(this);
  }

  WalletRedeemResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _amount = $v.amount;
      _cartId = $v.cartId;
      _createdAt = $v.createdAt;
      _currency = $v.currency;
      _customerId = $v.customerId;
      _id = $v.id;
      _orderId = $v.orderId;
      _status = $v.status;
      _storeId = $v.storeId;
      _transactionNumber = $v.transactionNumber;
      _updatedAt = $v.updatedAt;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(WalletRedeemResponse other) {
    _$v = other as _$WalletRedeemResponse;
  }

  @override
  void update(void Function(WalletRedeemResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  WalletRedeemResponse build() => _build();

  _$WalletRedeemResponse _build() {
    final _$result =
        _$v ??
        _$WalletRedeemResponse._(
          amount: BuiltValueNullFieldError.checkNotNull(
            amount,
            r'WalletRedeemResponse',
            'amount',
          ),
          cartId: BuiltValueNullFieldError.checkNotNull(
            cartId,
            r'WalletRedeemResponse',
            'cartId',
          ),
          createdAt: BuiltValueNullFieldError.checkNotNull(
            createdAt,
            r'WalletRedeemResponse',
            'createdAt',
          ),
          currency: BuiltValueNullFieldError.checkNotNull(
            currency,
            r'WalletRedeemResponse',
            'currency',
          ),
          customerId: BuiltValueNullFieldError.checkNotNull(
            customerId,
            r'WalletRedeemResponse',
            'customerId',
          ),
          id: BuiltValueNullFieldError.checkNotNull(
            id,
            r'WalletRedeemResponse',
            'id',
          ),
          orderId: orderId,
          status: BuiltValueNullFieldError.checkNotNull(
            status,
            r'WalletRedeemResponse',
            'status',
          ),
          storeId: BuiltValueNullFieldError.checkNotNull(
            storeId,
            r'WalletRedeemResponse',
            'storeId',
          ),
          transactionNumber: BuiltValueNullFieldError.checkNotNull(
            transactionNumber,
            r'WalletRedeemResponse',
            'transactionNumber',
          ),
          updatedAt: BuiltValueNullFieldError.checkNotNull(
            updatedAt,
            r'WalletRedeemResponse',
            'updatedAt',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
