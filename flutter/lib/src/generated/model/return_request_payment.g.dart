// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'return_request_payment.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ReturnRequestPayment extends ReturnRequestPayment {
  @override
  final num amount;
  @override
  final String amountString;
  @override
  final DateTime createdAt;
  @override
  final num paidAmount;
  @override
  final String paidAmountString;
  @override
  final String? paymentLinkUrl;
  @override
  final ReturnRequestPaymentStatus status;

  factory _$ReturnRequestPayment([
    void Function(ReturnRequestPaymentBuilder)? updates,
  ]) => (ReturnRequestPaymentBuilder()..update(updates))._build();

  _$ReturnRequestPayment._({
    required this.amount,
    required this.amountString,
    required this.createdAt,
    required this.paidAmount,
    required this.paidAmountString,
    this.paymentLinkUrl,
    required this.status,
  }) : super._();
  @override
  ReturnRequestPayment rebuild(
    void Function(ReturnRequestPaymentBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  ReturnRequestPaymentBuilder toBuilder() =>
      ReturnRequestPaymentBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ReturnRequestPayment &&
        amount == other.amount &&
        amountString == other.amountString &&
        createdAt == other.createdAt &&
        paidAmount == other.paidAmount &&
        paidAmountString == other.paidAmountString &&
        paymentLinkUrl == other.paymentLinkUrl &&
        status == other.status;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, amount.hashCode);
    _$hash = $jc(_$hash, amountString.hashCode);
    _$hash = $jc(_$hash, createdAt.hashCode);
    _$hash = $jc(_$hash, paidAmount.hashCode);
    _$hash = $jc(_$hash, paidAmountString.hashCode);
    _$hash = $jc(_$hash, paymentLinkUrl.hashCode);
    _$hash = $jc(_$hash, status.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ReturnRequestPayment')
          ..add('amount', amount)
          ..add('amountString', amountString)
          ..add('createdAt', createdAt)
          ..add('paidAmount', paidAmount)
          ..add('paidAmountString', paidAmountString)
          ..add('paymentLinkUrl', paymentLinkUrl)
          ..add('status', status))
        .toString();
  }
}

class ReturnRequestPaymentBuilder
    implements Builder<ReturnRequestPayment, ReturnRequestPaymentBuilder> {
  _$ReturnRequestPayment? _$v;

  num? _amount;
  num? get amount => _$this._amount;
  set amount(num? amount) => _$this._amount = amount;

  String? _amountString;
  String? get amountString => _$this._amountString;
  set amountString(String? amountString) => _$this._amountString = amountString;

  DateTime? _createdAt;
  DateTime? get createdAt => _$this._createdAt;
  set createdAt(DateTime? createdAt) => _$this._createdAt = createdAt;

  num? _paidAmount;
  num? get paidAmount => _$this._paidAmount;
  set paidAmount(num? paidAmount) => _$this._paidAmount = paidAmount;

  String? _paidAmountString;
  String? get paidAmountString => _$this._paidAmountString;
  set paidAmountString(String? paidAmountString) =>
      _$this._paidAmountString = paidAmountString;

  String? _paymentLinkUrl;
  String? get paymentLinkUrl => _$this._paymentLinkUrl;
  set paymentLinkUrl(String? paymentLinkUrl) =>
      _$this._paymentLinkUrl = paymentLinkUrl;

  ReturnRequestPaymentStatusBuilder? _status;
  ReturnRequestPaymentStatusBuilder get status =>
      _$this._status ??= ReturnRequestPaymentStatusBuilder();
  set status(ReturnRequestPaymentStatusBuilder? status) =>
      _$this._status = status;

  ReturnRequestPaymentBuilder() {
    ReturnRequestPayment._defaults(this);
  }

  ReturnRequestPaymentBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _amount = $v.amount;
      _amountString = $v.amountString;
      _createdAt = $v.createdAt;
      _paidAmount = $v.paidAmount;
      _paidAmountString = $v.paidAmountString;
      _paymentLinkUrl = $v.paymentLinkUrl;
      _status = $v.status.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ReturnRequestPayment other) {
    _$v = other as _$ReturnRequestPayment;
  }

  @override
  void update(void Function(ReturnRequestPaymentBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ReturnRequestPayment build() => _build();

  _$ReturnRequestPayment _build() {
    _$ReturnRequestPayment _$result;
    try {
      _$result =
          _$v ??
          _$ReturnRequestPayment._(
            amount: BuiltValueNullFieldError.checkNotNull(
              amount,
              r'ReturnRequestPayment',
              'amount',
            ),
            amountString: BuiltValueNullFieldError.checkNotNull(
              amountString,
              r'ReturnRequestPayment',
              'amountString',
            ),
            createdAt: BuiltValueNullFieldError.checkNotNull(
              createdAt,
              r'ReturnRequestPayment',
              'createdAt',
            ),
            paidAmount: BuiltValueNullFieldError.checkNotNull(
              paidAmount,
              r'ReturnRequestPayment',
              'paidAmount',
            ),
            paidAmountString: BuiltValueNullFieldError.checkNotNull(
              paidAmountString,
              r'ReturnRequestPayment',
              'paidAmountString',
            ),
            paymentLinkUrl: paymentLinkUrl,
            status: status.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'status';
        status.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'ReturnRequestPayment',
          _$failedField,
          e.toString(),
        );
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
