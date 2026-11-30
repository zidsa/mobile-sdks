// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'group_product.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$GroupProduct extends GroupProduct {
  @override
  final String id;
  @override
  final bool? inStock;
  @override
  final ProductsModelsProduct item;
  @override
  final String itemId;
  @override
  final int itemQuantity;
  @override
  final String originProductId;

  factory _$GroupProduct([void Function(GroupProductBuilder)? updates]) =>
      (GroupProductBuilder()..update(updates))._build();

  _$GroupProduct._({
    required this.id,
    this.inStock,
    required this.item,
    required this.itemId,
    required this.itemQuantity,
    required this.originProductId,
  }) : super._();
  @override
  GroupProduct rebuild(void Function(GroupProductBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GroupProductBuilder toBuilder() => GroupProductBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GroupProduct &&
        id == other.id &&
        inStock == other.inStock &&
        item == other.item &&
        itemId == other.itemId &&
        itemQuantity == other.itemQuantity &&
        originProductId == other.originProductId;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, inStock.hashCode);
    _$hash = $jc(_$hash, item.hashCode);
    _$hash = $jc(_$hash, itemId.hashCode);
    _$hash = $jc(_$hash, itemQuantity.hashCode);
    _$hash = $jc(_$hash, originProductId.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GroupProduct')
          ..add('id', id)
          ..add('inStock', inStock)
          ..add('item', item)
          ..add('itemId', itemId)
          ..add('itemQuantity', itemQuantity)
          ..add('originProductId', originProductId))
        .toString();
  }
}

class GroupProductBuilder
    implements Builder<GroupProduct, GroupProductBuilder> {
  _$GroupProduct? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  bool? _inStock;
  bool? get inStock => _$this._inStock;
  set inStock(bool? inStock) => _$this._inStock = inStock;

  ProductsModelsProductBuilder? _item;
  ProductsModelsProductBuilder get item =>
      _$this._item ??= ProductsModelsProductBuilder();
  set item(ProductsModelsProductBuilder? item) => _$this._item = item;

  String? _itemId;
  String? get itemId => _$this._itemId;
  set itemId(String? itemId) => _$this._itemId = itemId;

  int? _itemQuantity;
  int? get itemQuantity => _$this._itemQuantity;
  set itemQuantity(int? itemQuantity) => _$this._itemQuantity = itemQuantity;

  String? _originProductId;
  String? get originProductId => _$this._originProductId;
  set originProductId(String? originProductId) =>
      _$this._originProductId = originProductId;

  GroupProductBuilder() {
    GroupProduct._defaults(this);
  }

  GroupProductBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _inStock = $v.inStock;
      _item = $v.item.toBuilder();
      _itemId = $v.itemId;
      _itemQuantity = $v.itemQuantity;
      _originProductId = $v.originProductId;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GroupProduct other) {
    _$v = other as _$GroupProduct;
  }

  @override
  void update(void Function(GroupProductBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GroupProduct build() => _build();

  _$GroupProduct _build() {
    _$GroupProduct _$result;
    try {
      _$result =
          _$v ??
          _$GroupProduct._(
            id: BuiltValueNullFieldError.checkNotNull(
              id,
              r'GroupProduct',
              'id',
            ),
            inStock: inStock,
            item: item.build(),
            itemId: BuiltValueNullFieldError.checkNotNull(
              itemId,
              r'GroupProduct',
              'itemId',
            ),
            itemQuantity: BuiltValueNullFieldError.checkNotNull(
              itemQuantity,
              r'GroupProduct',
              'itemQuantity',
            ),
            originProductId: BuiltValueNullFieldError.checkNotNull(
              originProductId,
              r'GroupProduct',
              'originProductId',
            ),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'item';
        item.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'GroupProduct',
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
