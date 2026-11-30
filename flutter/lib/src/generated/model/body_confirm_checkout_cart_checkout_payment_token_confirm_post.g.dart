// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'body_confirm_checkout_cart_checkout_payment_token_confirm_post.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$BodyConfirmCheckoutCartCheckoutPaymentTokenConfirmPost
    extends BodyConfirmCheckoutCartCheckoutPaymentTokenConfirmPost {
  @override
  final String? customerNotes;

  factory _$BodyConfirmCheckoutCartCheckoutPaymentTokenConfirmPost([
    void Function(
      BodyConfirmCheckoutCartCheckoutPaymentTokenConfirmPostBuilder,
    )?
    updates,
  ]) =>
      (BodyConfirmCheckoutCartCheckoutPaymentTokenConfirmPostBuilder()
            ..update(updates))
          ._build();

  _$BodyConfirmCheckoutCartCheckoutPaymentTokenConfirmPost._({
    this.customerNotes,
  }) : super._();
  @override
  BodyConfirmCheckoutCartCheckoutPaymentTokenConfirmPost rebuild(
    void Function(BodyConfirmCheckoutCartCheckoutPaymentTokenConfirmPostBuilder)
    updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  BodyConfirmCheckoutCartCheckoutPaymentTokenConfirmPostBuilder toBuilder() =>
      BodyConfirmCheckoutCartCheckoutPaymentTokenConfirmPostBuilder()
        ..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is BodyConfirmCheckoutCartCheckoutPaymentTokenConfirmPost &&
        customerNotes == other.customerNotes;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, customerNotes.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
      r'BodyConfirmCheckoutCartCheckoutPaymentTokenConfirmPost',
    )..add('customerNotes', customerNotes)).toString();
  }
}

class BodyConfirmCheckoutCartCheckoutPaymentTokenConfirmPostBuilder
    implements
        Builder<
          BodyConfirmCheckoutCartCheckoutPaymentTokenConfirmPost,
          BodyConfirmCheckoutCartCheckoutPaymentTokenConfirmPostBuilder
        > {
  _$BodyConfirmCheckoutCartCheckoutPaymentTokenConfirmPost? _$v;

  String? _customerNotes;
  String? get customerNotes => _$this._customerNotes;
  set customerNotes(String? customerNotes) =>
      _$this._customerNotes = customerNotes;

  BodyConfirmCheckoutCartCheckoutPaymentTokenConfirmPostBuilder() {
    BodyConfirmCheckoutCartCheckoutPaymentTokenConfirmPost._defaults(this);
  }

  BodyConfirmCheckoutCartCheckoutPaymentTokenConfirmPostBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _customerNotes = $v.customerNotes;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(BodyConfirmCheckoutCartCheckoutPaymentTokenConfirmPost other) {
    _$v = other as _$BodyConfirmCheckoutCartCheckoutPaymentTokenConfirmPost;
  }

  @override
  void update(
    void Function(
      BodyConfirmCheckoutCartCheckoutPaymentTokenConfirmPostBuilder,
    )?
    updates,
  ) {
    if (updates != null) updates(this);
  }

  @override
  BodyConfirmCheckoutCartCheckoutPaymentTokenConfirmPost build() => _build();

  _$BodyConfirmCheckoutCartCheckoutPaymentTokenConfirmPost _build() {
    final _$result =
        _$v ??
        _$BodyConfirmCheckoutCartCheckoutPaymentTokenConfirmPost._(
          customerNotes: customerNotes,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
