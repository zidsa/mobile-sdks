// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_selection_group_item.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ProductSelectionGroupItem extends ProductSelectionGroupItem {
  @override
  final String itemId;
  @override
  final BuiltList<ProductSelectionGroupItem>? variants;

  factory _$ProductSelectionGroupItem([
    void Function(ProductSelectionGroupItemBuilder)? updates,
  ]) => (ProductSelectionGroupItemBuilder()..update(updates))._build();

  _$ProductSelectionGroupItem._({required this.itemId, this.variants})
    : super._();
  @override
  ProductSelectionGroupItem rebuild(
    void Function(ProductSelectionGroupItemBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  ProductSelectionGroupItemBuilder toBuilder() =>
      ProductSelectionGroupItemBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ProductSelectionGroupItem &&
        itemId == other.itemId &&
        variants == other.variants;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, itemId.hashCode);
    _$hash = $jc(_$hash, variants.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ProductSelectionGroupItem')
          ..add('itemId', itemId)
          ..add('variants', variants))
        .toString();
  }
}

class ProductSelectionGroupItemBuilder
    implements
        Builder<ProductSelectionGroupItem, ProductSelectionGroupItemBuilder> {
  _$ProductSelectionGroupItem? _$v;

  String? _itemId;
  String? get itemId => _$this._itemId;
  set itemId(String? itemId) => _$this._itemId = itemId;

  ListBuilder<ProductSelectionGroupItem>? _variants;
  ListBuilder<ProductSelectionGroupItem> get variants =>
      _$this._variants ??= ListBuilder<ProductSelectionGroupItem>();
  set variants(ListBuilder<ProductSelectionGroupItem>? variants) =>
      _$this._variants = variants;

  ProductSelectionGroupItemBuilder() {
    ProductSelectionGroupItem._defaults(this);
  }

  ProductSelectionGroupItemBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _itemId = $v.itemId;
      _variants = $v.variants?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ProductSelectionGroupItem other) {
    _$v = other as _$ProductSelectionGroupItem;
  }

  @override
  void update(void Function(ProductSelectionGroupItemBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ProductSelectionGroupItem build() => _build();

  _$ProductSelectionGroupItem _build() {
    _$ProductSelectionGroupItem _$result;
    try {
      _$result =
          _$v ??
          _$ProductSelectionGroupItem._(
            itemId: BuiltValueNullFieldError.checkNotNull(
              itemId,
              r'ProductSelectionGroupItem',
              'itemId',
            ),
            variants: _variants?.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'variants';
        _variants?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'ProductSelectionGroupItem',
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
