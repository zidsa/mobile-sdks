// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'body_select_shipping_address_cart_checkout_shipping_addresses_post.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$BodySelectShippingAddressCartCheckoutShippingAddressesPost
    extends BodySelectShippingAddressCartCheckoutShippingAddressesPost {
  @override
  final int? addressId;
  @override
  final ConsigneeInfo? alternateConsignee;

  factory _$BodySelectShippingAddressCartCheckoutShippingAddressesPost([
    void Function(
      BodySelectShippingAddressCartCheckoutShippingAddressesPostBuilder,
    )?
    updates,
  ]) =>
      (BodySelectShippingAddressCartCheckoutShippingAddressesPostBuilder()
            ..update(updates))
          ._build();

  _$BodySelectShippingAddressCartCheckoutShippingAddressesPost._({
    this.addressId,
    this.alternateConsignee,
  }) : super._();
  @override
  BodySelectShippingAddressCartCheckoutShippingAddressesPost rebuild(
    void Function(
      BodySelectShippingAddressCartCheckoutShippingAddressesPostBuilder,
    )
    updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  BodySelectShippingAddressCartCheckoutShippingAddressesPostBuilder
  toBuilder() =>
      BodySelectShippingAddressCartCheckoutShippingAddressesPostBuilder()
        ..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other
            is BodySelectShippingAddressCartCheckoutShippingAddressesPost &&
        addressId == other.addressId &&
        alternateConsignee == other.alternateConsignee;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, addressId.hashCode);
    _$hash = $jc(_$hash, alternateConsignee.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
            r'BodySelectShippingAddressCartCheckoutShippingAddressesPost',
          )
          ..add('addressId', addressId)
          ..add('alternateConsignee', alternateConsignee))
        .toString();
  }
}

class BodySelectShippingAddressCartCheckoutShippingAddressesPostBuilder
    implements
        Builder<
          BodySelectShippingAddressCartCheckoutShippingAddressesPost,
          BodySelectShippingAddressCartCheckoutShippingAddressesPostBuilder
        > {
  _$BodySelectShippingAddressCartCheckoutShippingAddressesPost? _$v;

  int? _addressId;
  int? get addressId => _$this._addressId;
  set addressId(int? addressId) => _$this._addressId = addressId;

  ConsigneeInfoBuilder? _alternateConsignee;
  ConsigneeInfoBuilder get alternateConsignee =>
      _$this._alternateConsignee ??= ConsigneeInfoBuilder();
  set alternateConsignee(ConsigneeInfoBuilder? alternateConsignee) =>
      _$this._alternateConsignee = alternateConsignee;

  BodySelectShippingAddressCartCheckoutShippingAddressesPostBuilder() {
    BodySelectShippingAddressCartCheckoutShippingAddressesPost._defaults(this);
  }

  BodySelectShippingAddressCartCheckoutShippingAddressesPostBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _addressId = $v.addressId;
      _alternateConsignee = $v.alternateConsignee?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(
    BodySelectShippingAddressCartCheckoutShippingAddressesPost other,
  ) {
    _$v = other as _$BodySelectShippingAddressCartCheckoutShippingAddressesPost;
  }

  @override
  void update(
    void Function(
      BodySelectShippingAddressCartCheckoutShippingAddressesPostBuilder,
    )?
    updates,
  ) {
    if (updates != null) updates(this);
  }

  @override
  BodySelectShippingAddressCartCheckoutShippingAddressesPost build() =>
      _build();

  _$BodySelectShippingAddressCartCheckoutShippingAddressesPost _build() {
    _$BodySelectShippingAddressCartCheckoutShippingAddressesPost _$result;
    try {
      _$result =
          _$v ??
          _$BodySelectShippingAddressCartCheckoutShippingAddressesPost._(
            addressId: addressId,
            alternateConsignee: _alternateConsignee?.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'alternateConsignee';
        _alternateConsignee?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'BodySelectShippingAddressCartCheckoutShippingAddressesPost',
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
