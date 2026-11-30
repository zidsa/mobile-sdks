// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'body_set_payment_method_quick_checkout_payment_methods_post.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$BodySetPaymentMethodQuickCheckoutPaymentMethodsPost
    extends BodySetPaymentMethodQuickCheckoutPaymentMethodsPost {
  @override
  final int paymentId;

  factory _$BodySetPaymentMethodQuickCheckoutPaymentMethodsPost([
    void Function(BodySetPaymentMethodQuickCheckoutPaymentMethodsPostBuilder)?
    updates,
  ]) =>
      (BodySetPaymentMethodQuickCheckoutPaymentMethodsPostBuilder()
            ..update(updates))
          ._build();

  _$BodySetPaymentMethodQuickCheckoutPaymentMethodsPost._({
    required this.paymentId,
  }) : super._();
  @override
  BodySetPaymentMethodQuickCheckoutPaymentMethodsPost rebuild(
    void Function(BodySetPaymentMethodQuickCheckoutPaymentMethodsPostBuilder)
    updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  BodySetPaymentMethodQuickCheckoutPaymentMethodsPostBuilder toBuilder() =>
      BodySetPaymentMethodQuickCheckoutPaymentMethodsPostBuilder()
        ..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is BodySetPaymentMethodQuickCheckoutPaymentMethodsPost &&
        paymentId == other.paymentId;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, paymentId.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
      r'BodySetPaymentMethodQuickCheckoutPaymentMethodsPost',
    )..add('paymentId', paymentId)).toString();
  }
}

class BodySetPaymentMethodQuickCheckoutPaymentMethodsPostBuilder
    implements
        Builder<
          BodySetPaymentMethodQuickCheckoutPaymentMethodsPost,
          BodySetPaymentMethodQuickCheckoutPaymentMethodsPostBuilder
        > {
  _$BodySetPaymentMethodQuickCheckoutPaymentMethodsPost? _$v;

  int? _paymentId;
  int? get paymentId => _$this._paymentId;
  set paymentId(int? paymentId) => _$this._paymentId = paymentId;

  BodySetPaymentMethodQuickCheckoutPaymentMethodsPostBuilder() {
    BodySetPaymentMethodQuickCheckoutPaymentMethodsPost._defaults(this);
  }

  BodySetPaymentMethodQuickCheckoutPaymentMethodsPostBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _paymentId = $v.paymentId;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(BodySetPaymentMethodQuickCheckoutPaymentMethodsPost other) {
    _$v = other as _$BodySetPaymentMethodQuickCheckoutPaymentMethodsPost;
  }

  @override
  void update(
    void Function(BodySetPaymentMethodQuickCheckoutPaymentMethodsPostBuilder)?
    updates,
  ) {
    if (updates != null) updates(this);
  }

  @override
  BodySetPaymentMethodQuickCheckoutPaymentMethodsPost build() => _build();

  _$BodySetPaymentMethodQuickCheckoutPaymentMethodsPost _build() {
    final _$result =
        _$v ??
        _$BodySetPaymentMethodQuickCheckoutPaymentMethodsPost._(
          paymentId: BuiltValueNullFieldError.checkNotNull(
            paymentId,
            r'BodySetPaymentMethodQuickCheckoutPaymentMethodsPost',
            'paymentId',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
