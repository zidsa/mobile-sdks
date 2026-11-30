// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'body_update_cart_item_cart_items_item_id_patch.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$BodyUpdateCartItemCartItemsItemIdPatch
    extends BodyUpdateCartItemCartItemsItemIdPatch {
  @override
  final int quantity;

  factory _$BodyUpdateCartItemCartItemsItemIdPatch([
    void Function(BodyUpdateCartItemCartItemsItemIdPatchBuilder)? updates,
  ]) => (BodyUpdateCartItemCartItemsItemIdPatchBuilder()..update(updates))
      ._build();

  _$BodyUpdateCartItemCartItemsItemIdPatch._({required this.quantity})
    : super._();
  @override
  BodyUpdateCartItemCartItemsItemIdPatch rebuild(
    void Function(BodyUpdateCartItemCartItemsItemIdPatchBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  BodyUpdateCartItemCartItemsItemIdPatchBuilder toBuilder() =>
      BodyUpdateCartItemCartItemsItemIdPatchBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is BodyUpdateCartItemCartItemsItemIdPatch &&
        quantity == other.quantity;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, quantity.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
      r'BodyUpdateCartItemCartItemsItemIdPatch',
    )..add('quantity', quantity)).toString();
  }
}

class BodyUpdateCartItemCartItemsItemIdPatchBuilder
    implements
        Builder<
          BodyUpdateCartItemCartItemsItemIdPatch,
          BodyUpdateCartItemCartItemsItemIdPatchBuilder
        > {
  _$BodyUpdateCartItemCartItemsItemIdPatch? _$v;

  int? _quantity;
  int? get quantity => _$this._quantity;
  set quantity(int? quantity) => _$this._quantity = quantity;

  BodyUpdateCartItemCartItemsItemIdPatchBuilder() {
    BodyUpdateCartItemCartItemsItemIdPatch._defaults(this);
  }

  BodyUpdateCartItemCartItemsItemIdPatchBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _quantity = $v.quantity;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(BodyUpdateCartItemCartItemsItemIdPatch other) {
    _$v = other as _$BodyUpdateCartItemCartItemsItemIdPatch;
  }

  @override
  void update(
    void Function(BodyUpdateCartItemCartItemsItemIdPatchBuilder)? updates,
  ) {
    if (updates != null) updates(this);
  }

  @override
  BodyUpdateCartItemCartItemsItemIdPatch build() => _build();

  _$BodyUpdateCartItemCartItemsItemIdPatch _build() {
    final _$result =
        _$v ??
        _$BodyUpdateCartItemCartItemsItemIdPatch._(
          quantity: BuiltValueNullFieldError.checkNotNull(
            quantity,
            r'BodyUpdateCartItemCartItemsItemIdPatch',
            'quantity',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
