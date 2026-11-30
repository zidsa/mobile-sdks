// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_selection_group.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ProductSelectionGroup extends ProductSelectionGroup {
  @override
  final bool allowDuplicateItems;
  @override
  final BuiltList<ProductSelectionGroupItem>? items;
  @override
  final String name;
  @override
  final int requiredSelectionCount;
  @override
  final String selectionGroupId;

  factory _$ProductSelectionGroup([
    void Function(ProductSelectionGroupBuilder)? updates,
  ]) => (ProductSelectionGroupBuilder()..update(updates))._build();

  _$ProductSelectionGroup._({
    required this.allowDuplicateItems,
    this.items,
    required this.name,
    required this.requiredSelectionCount,
    required this.selectionGroupId,
  }) : super._();
  @override
  ProductSelectionGroup rebuild(
    void Function(ProductSelectionGroupBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  ProductSelectionGroupBuilder toBuilder() =>
      ProductSelectionGroupBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ProductSelectionGroup &&
        allowDuplicateItems == other.allowDuplicateItems &&
        items == other.items &&
        name == other.name &&
        requiredSelectionCount == other.requiredSelectionCount &&
        selectionGroupId == other.selectionGroupId;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, allowDuplicateItems.hashCode);
    _$hash = $jc(_$hash, items.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, requiredSelectionCount.hashCode);
    _$hash = $jc(_$hash, selectionGroupId.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ProductSelectionGroup')
          ..add('allowDuplicateItems', allowDuplicateItems)
          ..add('items', items)
          ..add('name', name)
          ..add('requiredSelectionCount', requiredSelectionCount)
          ..add('selectionGroupId', selectionGroupId))
        .toString();
  }
}

class ProductSelectionGroupBuilder
    implements Builder<ProductSelectionGroup, ProductSelectionGroupBuilder> {
  _$ProductSelectionGroup? _$v;

  bool? _allowDuplicateItems;
  bool? get allowDuplicateItems => _$this._allowDuplicateItems;
  set allowDuplicateItems(bool? allowDuplicateItems) =>
      _$this._allowDuplicateItems = allowDuplicateItems;

  ListBuilder<ProductSelectionGroupItem>? _items;
  ListBuilder<ProductSelectionGroupItem> get items =>
      _$this._items ??= ListBuilder<ProductSelectionGroupItem>();
  set items(ListBuilder<ProductSelectionGroupItem>? items) =>
      _$this._items = items;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  int? _requiredSelectionCount;
  int? get requiredSelectionCount => _$this._requiredSelectionCount;
  set requiredSelectionCount(int? requiredSelectionCount) =>
      _$this._requiredSelectionCount = requiredSelectionCount;

  String? _selectionGroupId;
  String? get selectionGroupId => _$this._selectionGroupId;
  set selectionGroupId(String? selectionGroupId) =>
      _$this._selectionGroupId = selectionGroupId;

  ProductSelectionGroupBuilder() {
    ProductSelectionGroup._defaults(this);
  }

  ProductSelectionGroupBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _allowDuplicateItems = $v.allowDuplicateItems;
      _items = $v.items?.toBuilder();
      _name = $v.name;
      _requiredSelectionCount = $v.requiredSelectionCount;
      _selectionGroupId = $v.selectionGroupId;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ProductSelectionGroup other) {
    _$v = other as _$ProductSelectionGroup;
  }

  @override
  void update(void Function(ProductSelectionGroupBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ProductSelectionGroup build() => _build();

  _$ProductSelectionGroup _build() {
    _$ProductSelectionGroup _$result;
    try {
      _$result =
          _$v ??
          _$ProductSelectionGroup._(
            allowDuplicateItems: BuiltValueNullFieldError.checkNotNull(
              allowDuplicateItems,
              r'ProductSelectionGroup',
              'allowDuplicateItems',
            ),
            items: _items?.build(),
            name: BuiltValueNullFieldError.checkNotNull(
              name,
              r'ProductSelectionGroup',
              'name',
            ),
            requiredSelectionCount: BuiltValueNullFieldError.checkNotNull(
              requiredSelectionCount,
              r'ProductSelectionGroup',
              'requiredSelectionCount',
            ),
            selectionGroupId: BuiltValueNullFieldError.checkNotNull(
              selectionGroupId,
              r'ProductSelectionGroup',
              'selectionGroupId',
            ),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'items';
        _items?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'ProductSelectionGroup',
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
