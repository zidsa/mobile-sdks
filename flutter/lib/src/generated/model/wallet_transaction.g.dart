// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wallet_transaction.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$WalletTransaction extends WalletTransaction {
  @override
  final String amount;
  @override
  final DateTime? createdAt;
  @override
  final String currency;
  @override
  final String? description;
  @override
  final DateTime? expiresAt;
  @override
  final int? orderId;
  @override
  final WalletTransactionStatus status;
  @override
  final String transactionId;
  @override
  final String transactionNumber;
  @override
  final WalletTransactionType type;

  factory _$WalletTransaction([
    void Function(WalletTransactionBuilder)? updates,
  ]) => (WalletTransactionBuilder()..update(updates))._build();

  _$WalletTransaction._({
    required this.amount,
    this.createdAt,
    required this.currency,
    this.description,
    this.expiresAt,
    this.orderId,
    required this.status,
    required this.transactionId,
    required this.transactionNumber,
    required this.type,
  }) : super._();
  @override
  WalletTransaction rebuild(void Function(WalletTransactionBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  WalletTransactionBuilder toBuilder() =>
      WalletTransactionBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is WalletTransaction &&
        amount == other.amount &&
        createdAt == other.createdAt &&
        currency == other.currency &&
        description == other.description &&
        expiresAt == other.expiresAt &&
        orderId == other.orderId &&
        status == other.status &&
        transactionId == other.transactionId &&
        transactionNumber == other.transactionNumber &&
        type == other.type;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, amount.hashCode);
    _$hash = $jc(_$hash, createdAt.hashCode);
    _$hash = $jc(_$hash, currency.hashCode);
    _$hash = $jc(_$hash, description.hashCode);
    _$hash = $jc(_$hash, expiresAt.hashCode);
    _$hash = $jc(_$hash, orderId.hashCode);
    _$hash = $jc(_$hash, status.hashCode);
    _$hash = $jc(_$hash, transactionId.hashCode);
    _$hash = $jc(_$hash, transactionNumber.hashCode);
    _$hash = $jc(_$hash, type.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'WalletTransaction')
          ..add('amount', amount)
          ..add('createdAt', createdAt)
          ..add('currency', currency)
          ..add('description', description)
          ..add('expiresAt', expiresAt)
          ..add('orderId', orderId)
          ..add('status', status)
          ..add('transactionId', transactionId)
          ..add('transactionNumber', transactionNumber)
          ..add('type', type))
        .toString();
  }
}

class WalletTransactionBuilder
    implements Builder<WalletTransaction, WalletTransactionBuilder> {
  _$WalletTransaction? _$v;

  String? _amount;
  String? get amount => _$this._amount;
  set amount(String? amount) => _$this._amount = amount;

  DateTime? _createdAt;
  DateTime? get createdAt => _$this._createdAt;
  set createdAt(DateTime? createdAt) => _$this._createdAt = createdAt;

  String? _currency;
  String? get currency => _$this._currency;
  set currency(String? currency) => _$this._currency = currency;

  String? _description;
  String? get description => _$this._description;
  set description(String? description) => _$this._description = description;

  DateTime? _expiresAt;
  DateTime? get expiresAt => _$this._expiresAt;
  set expiresAt(DateTime? expiresAt) => _$this._expiresAt = expiresAt;

  int? _orderId;
  int? get orderId => _$this._orderId;
  set orderId(int? orderId) => _$this._orderId = orderId;

  WalletTransactionStatus? _status;
  WalletTransactionStatus? get status => _$this._status;
  set status(WalletTransactionStatus? status) => _$this._status = status;

  String? _transactionId;
  String? get transactionId => _$this._transactionId;
  set transactionId(String? transactionId) =>
      _$this._transactionId = transactionId;

  String? _transactionNumber;
  String? get transactionNumber => _$this._transactionNumber;
  set transactionNumber(String? transactionNumber) =>
      _$this._transactionNumber = transactionNumber;

  WalletTransactionType? _type;
  WalletTransactionType? get type => _$this._type;
  set type(WalletTransactionType? type) => _$this._type = type;

  WalletTransactionBuilder() {
    WalletTransaction._defaults(this);
  }

  WalletTransactionBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _amount = $v.amount;
      _createdAt = $v.createdAt;
      _currency = $v.currency;
      _description = $v.description;
      _expiresAt = $v.expiresAt;
      _orderId = $v.orderId;
      _status = $v.status;
      _transactionId = $v.transactionId;
      _transactionNumber = $v.transactionNumber;
      _type = $v.type;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(WalletTransaction other) {
    _$v = other as _$WalletTransaction;
  }

  @override
  void update(void Function(WalletTransactionBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  WalletTransaction build() => _build();

  _$WalletTransaction _build() {
    final _$result =
        _$v ??
        _$WalletTransaction._(
          amount: BuiltValueNullFieldError.checkNotNull(
            amount,
            r'WalletTransaction',
            'amount',
          ),
          createdAt: createdAt,
          currency: BuiltValueNullFieldError.checkNotNull(
            currency,
            r'WalletTransaction',
            'currency',
          ),
          description: description,
          expiresAt: expiresAt,
          orderId: orderId,
          status: BuiltValueNullFieldError.checkNotNull(
            status,
            r'WalletTransaction',
            'status',
          ),
          transactionId: BuiltValueNullFieldError.checkNotNull(
            transactionId,
            r'WalletTransaction',
            'transactionId',
          ),
          transactionNumber: BuiltValueNullFieldError.checkNotNull(
            transactionNumber,
            r'WalletTransaction',
            'transactionNumber',
          ),
          type: BuiltValueNullFieldError.checkNotNull(
            type,
            r'WalletTransaction',
            'type',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
