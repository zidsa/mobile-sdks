// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_payment_command.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$CreatePaymentCommand extends CreatePaymentCommand {
  @override
  final String? amount;
  @override
  final String? amountAfterCoupon;
  @override
  final String? cartCurrencyIso;
  @override
  final String? countryCode;
  @override
  final String? couponCode;
  @override
  final String? displayCurrencyIso;
  @override
  final bool? isBuyable;
  @override
  final String? merchantReferenceId;
  @override
  final int? paymentMethod;
  @override
  final bool? requiresShipping;
  @override
  final String? sessionId;
  @override
  final BuiltList<JsonObject?>? totals;
  @override
  final int? zidpayPaymentMethodId;

  factory _$CreatePaymentCommand([
    void Function(CreatePaymentCommandBuilder)? updates,
  ]) => (CreatePaymentCommandBuilder()..update(updates))._build();

  _$CreatePaymentCommand._({
    this.amount,
    this.amountAfterCoupon,
    this.cartCurrencyIso,
    this.countryCode,
    this.couponCode,
    this.displayCurrencyIso,
    this.isBuyable,
    this.merchantReferenceId,
    this.paymentMethod,
    this.requiresShipping,
    this.sessionId,
    this.totals,
    this.zidpayPaymentMethodId,
  }) : super._();
  @override
  CreatePaymentCommand rebuild(
    void Function(CreatePaymentCommandBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  CreatePaymentCommandBuilder toBuilder() =>
      CreatePaymentCommandBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is CreatePaymentCommand &&
        amount == other.amount &&
        amountAfterCoupon == other.amountAfterCoupon &&
        cartCurrencyIso == other.cartCurrencyIso &&
        countryCode == other.countryCode &&
        couponCode == other.couponCode &&
        displayCurrencyIso == other.displayCurrencyIso &&
        isBuyable == other.isBuyable &&
        merchantReferenceId == other.merchantReferenceId &&
        paymentMethod == other.paymentMethod &&
        requiresShipping == other.requiresShipping &&
        sessionId == other.sessionId &&
        totals == other.totals &&
        zidpayPaymentMethodId == other.zidpayPaymentMethodId;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, amount.hashCode);
    _$hash = $jc(_$hash, amountAfterCoupon.hashCode);
    _$hash = $jc(_$hash, cartCurrencyIso.hashCode);
    _$hash = $jc(_$hash, countryCode.hashCode);
    _$hash = $jc(_$hash, couponCode.hashCode);
    _$hash = $jc(_$hash, displayCurrencyIso.hashCode);
    _$hash = $jc(_$hash, isBuyable.hashCode);
    _$hash = $jc(_$hash, merchantReferenceId.hashCode);
    _$hash = $jc(_$hash, paymentMethod.hashCode);
    _$hash = $jc(_$hash, requiresShipping.hashCode);
    _$hash = $jc(_$hash, sessionId.hashCode);
    _$hash = $jc(_$hash, totals.hashCode);
    _$hash = $jc(_$hash, zidpayPaymentMethodId.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'CreatePaymentCommand')
          ..add('amount', amount)
          ..add('amountAfterCoupon', amountAfterCoupon)
          ..add('cartCurrencyIso', cartCurrencyIso)
          ..add('countryCode', countryCode)
          ..add('couponCode', couponCode)
          ..add('displayCurrencyIso', displayCurrencyIso)
          ..add('isBuyable', isBuyable)
          ..add('merchantReferenceId', merchantReferenceId)
          ..add('paymentMethod', paymentMethod)
          ..add('requiresShipping', requiresShipping)
          ..add('sessionId', sessionId)
          ..add('totals', totals)
          ..add('zidpayPaymentMethodId', zidpayPaymentMethodId))
        .toString();
  }
}

class CreatePaymentCommandBuilder
    implements Builder<CreatePaymentCommand, CreatePaymentCommandBuilder> {
  _$CreatePaymentCommand? _$v;

  String? _amount;
  String? get amount => _$this._amount;
  set amount(String? amount) => _$this._amount = amount;

  String? _amountAfterCoupon;
  String? get amountAfterCoupon => _$this._amountAfterCoupon;
  set amountAfterCoupon(String? amountAfterCoupon) =>
      _$this._amountAfterCoupon = amountAfterCoupon;

  String? _cartCurrencyIso;
  String? get cartCurrencyIso => _$this._cartCurrencyIso;
  set cartCurrencyIso(String? cartCurrencyIso) =>
      _$this._cartCurrencyIso = cartCurrencyIso;

  String? _countryCode;
  String? get countryCode => _$this._countryCode;
  set countryCode(String? countryCode) => _$this._countryCode = countryCode;

  String? _couponCode;
  String? get couponCode => _$this._couponCode;
  set couponCode(String? couponCode) => _$this._couponCode = couponCode;

  String? _displayCurrencyIso;
  String? get displayCurrencyIso => _$this._displayCurrencyIso;
  set displayCurrencyIso(String? displayCurrencyIso) =>
      _$this._displayCurrencyIso = displayCurrencyIso;

  bool? _isBuyable;
  bool? get isBuyable => _$this._isBuyable;
  set isBuyable(bool? isBuyable) => _$this._isBuyable = isBuyable;

  String? _merchantReferenceId;
  String? get merchantReferenceId => _$this._merchantReferenceId;
  set merchantReferenceId(String? merchantReferenceId) =>
      _$this._merchantReferenceId = merchantReferenceId;

  int? _paymentMethod;
  int? get paymentMethod => _$this._paymentMethod;
  set paymentMethod(int? paymentMethod) =>
      _$this._paymentMethod = paymentMethod;

  bool? _requiresShipping;
  bool? get requiresShipping => _$this._requiresShipping;
  set requiresShipping(bool? requiresShipping) =>
      _$this._requiresShipping = requiresShipping;

  String? _sessionId;
  String? get sessionId => _$this._sessionId;
  set sessionId(String? sessionId) => _$this._sessionId = sessionId;

  ListBuilder<JsonObject?>? _totals;
  ListBuilder<JsonObject?> get totals =>
      _$this._totals ??= ListBuilder<JsonObject?>();
  set totals(ListBuilder<JsonObject?>? totals) => _$this._totals = totals;

  int? _zidpayPaymentMethodId;
  int? get zidpayPaymentMethodId => _$this._zidpayPaymentMethodId;
  set zidpayPaymentMethodId(int? zidpayPaymentMethodId) =>
      _$this._zidpayPaymentMethodId = zidpayPaymentMethodId;

  CreatePaymentCommandBuilder() {
    CreatePaymentCommand._defaults(this);
  }

  CreatePaymentCommandBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _amount = $v.amount;
      _amountAfterCoupon = $v.amountAfterCoupon;
      _cartCurrencyIso = $v.cartCurrencyIso;
      _countryCode = $v.countryCode;
      _couponCode = $v.couponCode;
      _displayCurrencyIso = $v.displayCurrencyIso;
      _isBuyable = $v.isBuyable;
      _merchantReferenceId = $v.merchantReferenceId;
      _paymentMethod = $v.paymentMethod;
      _requiresShipping = $v.requiresShipping;
      _sessionId = $v.sessionId;
      _totals = $v.totals?.toBuilder();
      _zidpayPaymentMethodId = $v.zidpayPaymentMethodId;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(CreatePaymentCommand other) {
    _$v = other as _$CreatePaymentCommand;
  }

  @override
  void update(void Function(CreatePaymentCommandBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  CreatePaymentCommand build() => _build();

  _$CreatePaymentCommand _build() {
    _$CreatePaymentCommand _$result;
    try {
      _$result =
          _$v ??
          _$CreatePaymentCommand._(
            amount: amount,
            amountAfterCoupon: amountAfterCoupon,
            cartCurrencyIso: cartCurrencyIso,
            countryCode: countryCode,
            couponCode: couponCode,
            displayCurrencyIso: displayCurrencyIso,
            isBuyable: isBuyable,
            merchantReferenceId: merchantReferenceId,
            paymentMethod: paymentMethod,
            requiresShipping: requiresShipping,
            sessionId: sessionId,
            totals: _totals?.build(),
            zidpayPaymentMethodId: zidpayPaymentMethodId,
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'totals';
        _totals?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'CreatePaymentCommand',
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
