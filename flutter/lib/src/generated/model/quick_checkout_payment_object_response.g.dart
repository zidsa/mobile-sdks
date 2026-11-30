// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'quick_checkout_payment_object_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$QuickCheckoutPaymentObjectResponse
    extends QuickCheckoutPaymentObjectResponse {
  @override
  final PaymentCode paymentCode;
  @override
  final String status;

  factory _$QuickCheckoutPaymentObjectResponse([
    void Function(QuickCheckoutPaymentObjectResponseBuilder)? updates,
  ]) => (QuickCheckoutPaymentObjectResponseBuilder()..update(updates))._build();

  _$QuickCheckoutPaymentObjectResponse._({
    required this.paymentCode,
    required this.status,
  }) : super._();
  @override
  QuickCheckoutPaymentObjectResponse rebuild(
    void Function(QuickCheckoutPaymentObjectResponseBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  QuickCheckoutPaymentObjectResponseBuilder toBuilder() =>
      QuickCheckoutPaymentObjectResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is QuickCheckoutPaymentObjectResponse &&
        paymentCode == other.paymentCode &&
        status == other.status;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, paymentCode.hashCode);
    _$hash = $jc(_$hash, status.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'QuickCheckoutPaymentObjectResponse')
          ..add('paymentCode', paymentCode)
          ..add('status', status))
        .toString();
  }
}

class QuickCheckoutPaymentObjectResponseBuilder
    implements
        Builder<
          QuickCheckoutPaymentObjectResponse,
          QuickCheckoutPaymentObjectResponseBuilder
        > {
  _$QuickCheckoutPaymentObjectResponse? _$v;

  PaymentCodeBuilder? _paymentCode;
  PaymentCodeBuilder get paymentCode =>
      _$this._paymentCode ??= PaymentCodeBuilder();
  set paymentCode(PaymentCodeBuilder? paymentCode) =>
      _$this._paymentCode = paymentCode;

  String? _status;
  String? get status => _$this._status;
  set status(String? status) => _$this._status = status;

  QuickCheckoutPaymentObjectResponseBuilder() {
    QuickCheckoutPaymentObjectResponse._defaults(this);
  }

  QuickCheckoutPaymentObjectResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _paymentCode = $v.paymentCode.toBuilder();
      _status = $v.status;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(QuickCheckoutPaymentObjectResponse other) {
    _$v = other as _$QuickCheckoutPaymentObjectResponse;
  }

  @override
  void update(
    void Function(QuickCheckoutPaymentObjectResponseBuilder)? updates,
  ) {
    if (updates != null) updates(this);
  }

  @override
  QuickCheckoutPaymentObjectResponse build() => _build();

  _$QuickCheckoutPaymentObjectResponse _build() {
    _$QuickCheckoutPaymentObjectResponse _$result;
    try {
      _$result =
          _$v ??
          _$QuickCheckoutPaymentObjectResponse._(
            paymentCode: paymentCode.build(),
            status: BuiltValueNullFieldError.checkNotNull(
              status,
              r'QuickCheckoutPaymentObjectResponse',
              'status',
            ),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'paymentCode';
        paymentCode.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'QuickCheckoutPaymentObjectResponse',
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
