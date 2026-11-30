// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'body_select_payment_method_cart_checkout_payment_methods_post.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$BodySelectPaymentMethodCartCheckoutPaymentMethodsPost
    extends BodySelectPaymentMethodCartCheckoutPaymentMethodsPost {
  @override
  final int paymentId;
  @override
  final JsonObject? paymentOption;

  factory _$BodySelectPaymentMethodCartCheckoutPaymentMethodsPost([
    void Function(BodySelectPaymentMethodCartCheckoutPaymentMethodsPostBuilder)?
    updates,
  ]) =>
      (BodySelectPaymentMethodCartCheckoutPaymentMethodsPostBuilder()
            ..update(updates))
          ._build();

  _$BodySelectPaymentMethodCartCheckoutPaymentMethodsPost._({
    required this.paymentId,
    this.paymentOption,
  }) : super._();
  @override
  BodySelectPaymentMethodCartCheckoutPaymentMethodsPost rebuild(
    void Function(BodySelectPaymentMethodCartCheckoutPaymentMethodsPostBuilder)
    updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  BodySelectPaymentMethodCartCheckoutPaymentMethodsPostBuilder toBuilder() =>
      BodySelectPaymentMethodCartCheckoutPaymentMethodsPostBuilder()
        ..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is BodySelectPaymentMethodCartCheckoutPaymentMethodsPost &&
        paymentId == other.paymentId &&
        paymentOption == other.paymentOption;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, paymentId.hashCode);
    _$hash = $jc(_$hash, paymentOption.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
            r'BodySelectPaymentMethodCartCheckoutPaymentMethodsPost',
          )
          ..add('paymentId', paymentId)
          ..add('paymentOption', paymentOption))
        .toString();
  }
}

class BodySelectPaymentMethodCartCheckoutPaymentMethodsPostBuilder
    implements
        Builder<
          BodySelectPaymentMethodCartCheckoutPaymentMethodsPost,
          BodySelectPaymentMethodCartCheckoutPaymentMethodsPostBuilder
        > {
  _$BodySelectPaymentMethodCartCheckoutPaymentMethodsPost? _$v;

  int? _paymentId;
  int? get paymentId => _$this._paymentId;
  set paymentId(int? paymentId) => _$this._paymentId = paymentId;

  JsonObject? _paymentOption;
  JsonObject? get paymentOption => _$this._paymentOption;
  set paymentOption(JsonObject? paymentOption) =>
      _$this._paymentOption = paymentOption;

  BodySelectPaymentMethodCartCheckoutPaymentMethodsPostBuilder() {
    BodySelectPaymentMethodCartCheckoutPaymentMethodsPost._defaults(this);
  }

  BodySelectPaymentMethodCartCheckoutPaymentMethodsPostBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _paymentId = $v.paymentId;
      _paymentOption = $v.paymentOption;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(BodySelectPaymentMethodCartCheckoutPaymentMethodsPost other) {
    _$v = other as _$BodySelectPaymentMethodCartCheckoutPaymentMethodsPost;
  }

  @override
  void update(
    void Function(BodySelectPaymentMethodCartCheckoutPaymentMethodsPostBuilder)?
    updates,
  ) {
    if (updates != null) updates(this);
  }

  @override
  BodySelectPaymentMethodCartCheckoutPaymentMethodsPost build() => _build();

  _$BodySelectPaymentMethodCartCheckoutPaymentMethodsPost _build() {
    final _$result =
        _$v ??
        _$BodySelectPaymentMethodCartCheckoutPaymentMethodsPost._(
          paymentId: BuiltValueNullFieldError.checkNotNull(
            paymentId,
            r'BodySelectPaymentMethodCartCheckoutPaymentMethodsPost',
            'paymentId',
          ),
          paymentOption: paymentOption,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
