// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'body_set_shipping_method_quick_checkout_shipping_methods_post.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$BodySetShippingMethodQuickCheckoutShippingMethodsPost
    extends BodySetShippingMethodQuickCheckoutShippingMethodsPost {
  @override
  final String? courierBranchIdentifier;
  @override
  final int shippingMethodId;

  factory _$BodySetShippingMethodQuickCheckoutShippingMethodsPost([
    void Function(BodySetShippingMethodQuickCheckoutShippingMethodsPostBuilder)?
    updates,
  ]) =>
      (BodySetShippingMethodQuickCheckoutShippingMethodsPostBuilder()
            ..update(updates))
          ._build();

  _$BodySetShippingMethodQuickCheckoutShippingMethodsPost._({
    this.courierBranchIdentifier,
    required this.shippingMethodId,
  }) : super._();
  @override
  BodySetShippingMethodQuickCheckoutShippingMethodsPost rebuild(
    void Function(BodySetShippingMethodQuickCheckoutShippingMethodsPostBuilder)
    updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  BodySetShippingMethodQuickCheckoutShippingMethodsPostBuilder toBuilder() =>
      BodySetShippingMethodQuickCheckoutShippingMethodsPostBuilder()
        ..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is BodySetShippingMethodQuickCheckoutShippingMethodsPost &&
        courierBranchIdentifier == other.courierBranchIdentifier &&
        shippingMethodId == other.shippingMethodId;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, courierBranchIdentifier.hashCode);
    _$hash = $jc(_$hash, shippingMethodId.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
            r'BodySetShippingMethodQuickCheckoutShippingMethodsPost',
          )
          ..add('courierBranchIdentifier', courierBranchIdentifier)
          ..add('shippingMethodId', shippingMethodId))
        .toString();
  }
}

class BodySetShippingMethodQuickCheckoutShippingMethodsPostBuilder
    implements
        Builder<
          BodySetShippingMethodQuickCheckoutShippingMethodsPost,
          BodySetShippingMethodQuickCheckoutShippingMethodsPostBuilder
        > {
  _$BodySetShippingMethodQuickCheckoutShippingMethodsPost? _$v;

  String? _courierBranchIdentifier;
  String? get courierBranchIdentifier => _$this._courierBranchIdentifier;
  set courierBranchIdentifier(String? courierBranchIdentifier) =>
      _$this._courierBranchIdentifier = courierBranchIdentifier;

  int? _shippingMethodId;
  int? get shippingMethodId => _$this._shippingMethodId;
  set shippingMethodId(int? shippingMethodId) =>
      _$this._shippingMethodId = shippingMethodId;

  BodySetShippingMethodQuickCheckoutShippingMethodsPostBuilder() {
    BodySetShippingMethodQuickCheckoutShippingMethodsPost._defaults(this);
  }

  BodySetShippingMethodQuickCheckoutShippingMethodsPostBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _courierBranchIdentifier = $v.courierBranchIdentifier;
      _shippingMethodId = $v.shippingMethodId;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(BodySetShippingMethodQuickCheckoutShippingMethodsPost other) {
    _$v = other as _$BodySetShippingMethodQuickCheckoutShippingMethodsPost;
  }

  @override
  void update(
    void Function(BodySetShippingMethodQuickCheckoutShippingMethodsPostBuilder)?
    updates,
  ) {
    if (updates != null) updates(this);
  }

  @override
  BodySetShippingMethodQuickCheckoutShippingMethodsPost build() => _build();

  _$BodySetShippingMethodQuickCheckoutShippingMethodsPost _build() {
    final _$result =
        _$v ??
        _$BodySetShippingMethodQuickCheckoutShippingMethodsPost._(
          courierBranchIdentifier: courierBranchIdentifier,
          shippingMethodId: BuiltValueNullFieldError.checkNotNull(
            shippingMethodId,
            r'BodySetShippingMethodQuickCheckoutShippingMethodsPost',
            'shippingMethodId',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
