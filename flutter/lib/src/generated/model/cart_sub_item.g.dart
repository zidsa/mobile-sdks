// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cart_sub_item.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$CartSubItem extends CartSubItem {
  @override
  final String id;
  @override
  final int quantity;
  @override
  final String selectionGroupId;

  factory _$CartSubItem([void Function(CartSubItemBuilder)? updates]) =>
      (CartSubItemBuilder()..update(updates))._build();

  _$CartSubItem._({
    required this.id,
    required this.quantity,
    required this.selectionGroupId,
  }) : super._();
  @override
  CartSubItem rebuild(void Function(CartSubItemBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  CartSubItemBuilder toBuilder() => CartSubItemBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is CartSubItem &&
        id == other.id &&
        quantity == other.quantity &&
        selectionGroupId == other.selectionGroupId;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, quantity.hashCode);
    _$hash = $jc(_$hash, selectionGroupId.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'CartSubItem')
          ..add('id', id)
          ..add('quantity', quantity)
          ..add('selectionGroupId', selectionGroupId))
        .toString();
  }
}

class CartSubItemBuilder implements Builder<CartSubItem, CartSubItemBuilder> {
  _$CartSubItem? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  int? _quantity;
  int? get quantity => _$this._quantity;
  set quantity(int? quantity) => _$this._quantity = quantity;

  String? _selectionGroupId;
  String? get selectionGroupId => _$this._selectionGroupId;
  set selectionGroupId(String? selectionGroupId) =>
      _$this._selectionGroupId = selectionGroupId;

  CartSubItemBuilder() {
    CartSubItem._defaults(this);
  }

  CartSubItemBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _quantity = $v.quantity;
      _selectionGroupId = $v.selectionGroupId;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(CartSubItem other) {
    _$v = other as _$CartSubItem;
  }

  @override
  void update(void Function(CartSubItemBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  CartSubItem build() => _build();

  _$CartSubItem _build() {
    final _$result =
        _$v ??
        _$CartSubItem._(
          id: BuiltValueNullFieldError.checkNotNull(id, r'CartSubItem', 'id'),
          quantity: BuiltValueNullFieldError.checkNotNull(
            quantity,
            r'CartSubItem',
            'quantity',
          ),
          selectionGroupId: BuiltValueNullFieldError.checkNotNull(
            selectionGroupId,
            r'CartSubItem',
            'selectionGroupId',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
