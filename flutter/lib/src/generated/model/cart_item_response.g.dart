// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cart_item_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$CartItemResponse extends CartItemResponse {
  @override
  final int cartItemsQuantity;
  @override
  final ShortCartProduct? item;

  factory _$CartItemResponse([
    void Function(CartItemResponseBuilder)? updates,
  ]) => (CartItemResponseBuilder()..update(updates))._build();

  _$CartItemResponse._({required this.cartItemsQuantity, this.item})
    : super._();
  @override
  CartItemResponse rebuild(void Function(CartItemResponseBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  CartItemResponseBuilder toBuilder() =>
      CartItemResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is CartItemResponse &&
        cartItemsQuantity == other.cartItemsQuantity &&
        item == other.item;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, cartItemsQuantity.hashCode);
    _$hash = $jc(_$hash, item.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'CartItemResponse')
          ..add('cartItemsQuantity', cartItemsQuantity)
          ..add('item', item))
        .toString();
  }
}

class CartItemResponseBuilder
    implements Builder<CartItemResponse, CartItemResponseBuilder> {
  _$CartItemResponse? _$v;

  int? _cartItemsQuantity;
  int? get cartItemsQuantity => _$this._cartItemsQuantity;
  set cartItemsQuantity(int? cartItemsQuantity) =>
      _$this._cartItemsQuantity = cartItemsQuantity;

  ShortCartProductBuilder? _item;
  ShortCartProductBuilder get item =>
      _$this._item ??= ShortCartProductBuilder();
  set item(ShortCartProductBuilder? item) => _$this._item = item;

  CartItemResponseBuilder() {
    CartItemResponse._defaults(this);
  }

  CartItemResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _cartItemsQuantity = $v.cartItemsQuantity;
      _item = $v.item?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(CartItemResponse other) {
    _$v = other as _$CartItemResponse;
  }

  @override
  void update(void Function(CartItemResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  CartItemResponse build() => _build();

  _$CartItemResponse _build() {
    _$CartItemResponse _$result;
    try {
      _$result =
          _$v ??
          _$CartItemResponse._(
            cartItemsQuantity: BuiltValueNullFieldError.checkNotNull(
              cartItemsQuantity,
              r'CartItemResponse',
              'cartItemsQuantity',
            ),
            item: _item?.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'item';
        _item?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'CartItemResponse',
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
