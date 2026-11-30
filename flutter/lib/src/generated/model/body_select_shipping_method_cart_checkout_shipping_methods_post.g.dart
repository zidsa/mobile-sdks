// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'body_select_shipping_method_cart_checkout_shipping_methods_post.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$BodySelectShippingMethodCartCheckoutShippingMethodsPost
    extends BodySelectShippingMethodCartCheckoutShippingMethodsPost {
  @override
  final String? courierBranchIdentifier;
  @override
  final String? selectedDeliveryDate;
  @override
  final String? selectedDeliverySlot;
  @override
  final int shippingMethodId;

  factory _$BodySelectShippingMethodCartCheckoutShippingMethodsPost([
    void Function(
      BodySelectShippingMethodCartCheckoutShippingMethodsPostBuilder,
    )?
    updates,
  ]) =>
      (BodySelectShippingMethodCartCheckoutShippingMethodsPostBuilder()
            ..update(updates))
          ._build();

  _$BodySelectShippingMethodCartCheckoutShippingMethodsPost._({
    this.courierBranchIdentifier,
    this.selectedDeliveryDate,
    this.selectedDeliverySlot,
    required this.shippingMethodId,
  }) : super._();
  @override
  BodySelectShippingMethodCartCheckoutShippingMethodsPost rebuild(
    void Function(
      BodySelectShippingMethodCartCheckoutShippingMethodsPostBuilder,
    )
    updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  BodySelectShippingMethodCartCheckoutShippingMethodsPostBuilder toBuilder() =>
      BodySelectShippingMethodCartCheckoutShippingMethodsPostBuilder()
        ..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is BodySelectShippingMethodCartCheckoutShippingMethodsPost &&
        courierBranchIdentifier == other.courierBranchIdentifier &&
        selectedDeliveryDate == other.selectedDeliveryDate &&
        selectedDeliverySlot == other.selectedDeliverySlot &&
        shippingMethodId == other.shippingMethodId;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, courierBranchIdentifier.hashCode);
    _$hash = $jc(_$hash, selectedDeliveryDate.hashCode);
    _$hash = $jc(_$hash, selectedDeliverySlot.hashCode);
    _$hash = $jc(_$hash, shippingMethodId.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
            r'BodySelectShippingMethodCartCheckoutShippingMethodsPost',
          )
          ..add('courierBranchIdentifier', courierBranchIdentifier)
          ..add('selectedDeliveryDate', selectedDeliveryDate)
          ..add('selectedDeliverySlot', selectedDeliverySlot)
          ..add('shippingMethodId', shippingMethodId))
        .toString();
  }
}

class BodySelectShippingMethodCartCheckoutShippingMethodsPostBuilder
    implements
        Builder<
          BodySelectShippingMethodCartCheckoutShippingMethodsPost,
          BodySelectShippingMethodCartCheckoutShippingMethodsPostBuilder
        > {
  _$BodySelectShippingMethodCartCheckoutShippingMethodsPost? _$v;

  String? _courierBranchIdentifier;
  String? get courierBranchIdentifier => _$this._courierBranchIdentifier;
  set courierBranchIdentifier(String? courierBranchIdentifier) =>
      _$this._courierBranchIdentifier = courierBranchIdentifier;

  String? _selectedDeliveryDate;
  String? get selectedDeliveryDate => _$this._selectedDeliveryDate;
  set selectedDeliveryDate(String? selectedDeliveryDate) =>
      _$this._selectedDeliveryDate = selectedDeliveryDate;

  String? _selectedDeliverySlot;
  String? get selectedDeliverySlot => _$this._selectedDeliverySlot;
  set selectedDeliverySlot(String? selectedDeliverySlot) =>
      _$this._selectedDeliverySlot = selectedDeliverySlot;

  int? _shippingMethodId;
  int? get shippingMethodId => _$this._shippingMethodId;
  set shippingMethodId(int? shippingMethodId) =>
      _$this._shippingMethodId = shippingMethodId;

  BodySelectShippingMethodCartCheckoutShippingMethodsPostBuilder() {
    BodySelectShippingMethodCartCheckoutShippingMethodsPost._defaults(this);
  }

  BodySelectShippingMethodCartCheckoutShippingMethodsPostBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _courierBranchIdentifier = $v.courierBranchIdentifier;
      _selectedDeliveryDate = $v.selectedDeliveryDate;
      _selectedDeliverySlot = $v.selectedDeliverySlot;
      _shippingMethodId = $v.shippingMethodId;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(BodySelectShippingMethodCartCheckoutShippingMethodsPost other) {
    _$v = other as _$BodySelectShippingMethodCartCheckoutShippingMethodsPost;
  }

  @override
  void update(
    void Function(
      BodySelectShippingMethodCartCheckoutShippingMethodsPostBuilder,
    )?
    updates,
  ) {
    if (updates != null) updates(this);
  }

  @override
  BodySelectShippingMethodCartCheckoutShippingMethodsPost build() => _build();

  _$BodySelectShippingMethodCartCheckoutShippingMethodsPost _build() {
    final _$result =
        _$v ??
        _$BodySelectShippingMethodCartCheckoutShippingMethodsPost._(
          courierBranchIdentifier: courierBranchIdentifier,
          selectedDeliveryDate: selectedDeliveryDate,
          selectedDeliverySlot: selectedDeliverySlot,
          shippingMethodId: BuiltValueNullFieldError.checkNotNull(
            shippingMethodId,
            r'BodySelectShippingMethodCartCheckoutShippingMethodsPost',
            'shippingMethodId',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
