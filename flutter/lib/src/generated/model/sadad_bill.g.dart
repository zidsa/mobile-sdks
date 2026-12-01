// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sadad_bill.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$SadadBill extends SadadBill {
  @override
  final num? amount;
  @override
  final String? amountString;
  @override
  final String billNumber;
  @override
  final String? billerCategory;
  @override
  final String? billerName;
  @override
  final DateTime? cancellationRequestedAt;
  @override
  final String? currency;
  @override
  final DateTime expiresAt;
  @override
  final DateTime? issuedAt;
  @override
  final DateTime? paidAt;
  @override
  final SadadBillStatus status;
  @override
  final String? statusName;

  factory _$SadadBill([void Function(SadadBillBuilder)? updates]) =>
      (SadadBillBuilder()..update(updates))._build();

  _$SadadBill._({
    this.amount,
    this.amountString,
    required this.billNumber,
    this.billerCategory,
    this.billerName,
    this.cancellationRequestedAt,
    this.currency,
    required this.expiresAt,
    this.issuedAt,
    this.paidAt,
    required this.status,
    this.statusName,
  }) : super._();
  @override
  SadadBill rebuild(void Function(SadadBillBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  SadadBillBuilder toBuilder() => SadadBillBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SadadBill &&
        amount == other.amount &&
        amountString == other.amountString &&
        billNumber == other.billNumber &&
        billerCategory == other.billerCategory &&
        billerName == other.billerName &&
        cancellationRequestedAt == other.cancellationRequestedAt &&
        currency == other.currency &&
        expiresAt == other.expiresAt &&
        issuedAt == other.issuedAt &&
        paidAt == other.paidAt &&
        status == other.status &&
        statusName == other.statusName;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, amount.hashCode);
    _$hash = $jc(_$hash, amountString.hashCode);
    _$hash = $jc(_$hash, billNumber.hashCode);
    _$hash = $jc(_$hash, billerCategory.hashCode);
    _$hash = $jc(_$hash, billerName.hashCode);
    _$hash = $jc(_$hash, cancellationRequestedAt.hashCode);
    _$hash = $jc(_$hash, currency.hashCode);
    _$hash = $jc(_$hash, expiresAt.hashCode);
    _$hash = $jc(_$hash, issuedAt.hashCode);
    _$hash = $jc(_$hash, paidAt.hashCode);
    _$hash = $jc(_$hash, status.hashCode);
    _$hash = $jc(_$hash, statusName.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'SadadBill')
          ..add('amount', amount)
          ..add('amountString', amountString)
          ..add('billNumber', billNumber)
          ..add('billerCategory', billerCategory)
          ..add('billerName', billerName)
          ..add('cancellationRequestedAt', cancellationRequestedAt)
          ..add('currency', currency)
          ..add('expiresAt', expiresAt)
          ..add('issuedAt', issuedAt)
          ..add('paidAt', paidAt)
          ..add('status', status)
          ..add('statusName', statusName))
        .toString();
  }
}

class SadadBillBuilder implements Builder<SadadBill, SadadBillBuilder> {
  _$SadadBill? _$v;

  num? _amount;
  num? get amount => _$this._amount;
  set amount(num? amount) => _$this._amount = amount;

  String? _amountString;
  String? get amountString => _$this._amountString;
  set amountString(String? amountString) => _$this._amountString = amountString;

  String? _billNumber;
  String? get billNumber => _$this._billNumber;
  set billNumber(String? billNumber) => _$this._billNumber = billNumber;

  String? _billerCategory;
  String? get billerCategory => _$this._billerCategory;
  set billerCategory(String? billerCategory) =>
      _$this._billerCategory = billerCategory;

  String? _billerName;
  String? get billerName => _$this._billerName;
  set billerName(String? billerName) => _$this._billerName = billerName;

  DateTime? _cancellationRequestedAt;
  DateTime? get cancellationRequestedAt => _$this._cancellationRequestedAt;
  set cancellationRequestedAt(DateTime? cancellationRequestedAt) =>
      _$this._cancellationRequestedAt = cancellationRequestedAt;

  String? _currency;
  String? get currency => _$this._currency;
  set currency(String? currency) => _$this._currency = currency;

  DateTime? _expiresAt;
  DateTime? get expiresAt => _$this._expiresAt;
  set expiresAt(DateTime? expiresAt) => _$this._expiresAt = expiresAt;

  DateTime? _issuedAt;
  DateTime? get issuedAt => _$this._issuedAt;
  set issuedAt(DateTime? issuedAt) => _$this._issuedAt = issuedAt;

  DateTime? _paidAt;
  DateTime? get paidAt => _$this._paidAt;
  set paidAt(DateTime? paidAt) => _$this._paidAt = paidAt;

  SadadBillStatus? _status;
  SadadBillStatus? get status => _$this._status;
  set status(SadadBillStatus? status) => _$this._status = status;

  String? _statusName;
  String? get statusName => _$this._statusName;
  set statusName(String? statusName) => _$this._statusName = statusName;

  SadadBillBuilder() {
    SadadBill._defaults(this);
  }

  SadadBillBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _amount = $v.amount;
      _amountString = $v.amountString;
      _billNumber = $v.billNumber;
      _billerCategory = $v.billerCategory;
      _billerName = $v.billerName;
      _cancellationRequestedAt = $v.cancellationRequestedAt;
      _currency = $v.currency;
      _expiresAt = $v.expiresAt;
      _issuedAt = $v.issuedAt;
      _paidAt = $v.paidAt;
      _status = $v.status;
      _statusName = $v.statusName;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SadadBill other) {
    _$v = other as _$SadadBill;
  }

  @override
  void update(void Function(SadadBillBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SadadBill build() => _build();

  _$SadadBill _build() {
    final _$result =
        _$v ??
        _$SadadBill._(
          amount: amount,
          amountString: amountString,
          billNumber: BuiltValueNullFieldError.checkNotNull(
            billNumber,
            r'SadadBill',
            'billNumber',
          ),
          billerCategory: billerCategory,
          billerName: billerName,
          cancellationRequestedAt: cancellationRequestedAt,
          currency: currency,
          expiresAt: BuiltValueNullFieldError.checkNotNull(
            expiresAt,
            r'SadadBill',
            'expiresAt',
          ),
          issuedAt: issuedAt,
          paidAt: paidAt,
          status: BuiltValueNullFieldError.checkNotNull(
            status,
            r'SadadBill',
            'status',
          ),
          statusName: statusName,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
