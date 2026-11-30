// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bundle_sub_item.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$BundleSubItem extends BundleSubItem {
  @override
  final String productName;
  @override
  final int quantity;

  factory _$BundleSubItem([void Function(BundleSubItemBuilder)? updates]) =>
      (BundleSubItemBuilder()..update(updates))._build();

  _$BundleSubItem._({required this.productName, required this.quantity})
    : super._();
  @override
  BundleSubItem rebuild(void Function(BundleSubItemBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  BundleSubItemBuilder toBuilder() => BundleSubItemBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is BundleSubItem &&
        productName == other.productName &&
        quantity == other.quantity;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, productName.hashCode);
    _$hash = $jc(_$hash, quantity.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'BundleSubItem')
          ..add('productName', productName)
          ..add('quantity', quantity))
        .toString();
  }
}

class BundleSubItemBuilder
    implements Builder<BundleSubItem, BundleSubItemBuilder> {
  _$BundleSubItem? _$v;

  String? _productName;
  String? get productName => _$this._productName;
  set productName(String? productName) => _$this._productName = productName;

  int? _quantity;
  int? get quantity => _$this._quantity;
  set quantity(int? quantity) => _$this._quantity = quantity;

  BundleSubItemBuilder() {
    BundleSubItem._defaults(this);
  }

  BundleSubItemBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _productName = $v.productName;
      _quantity = $v.quantity;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(BundleSubItem other) {
    _$v = other as _$BundleSubItem;
  }

  @override
  void update(void Function(BundleSubItemBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  BundleSubItem build() => _build();

  _$BundleSubItem _build() {
    final _$result =
        _$v ??
        _$BundleSubItem._(
          productName: BuiltValueNullFieldError.checkNotNull(
            productName,
            r'BundleSubItem',
            'productName',
          ),
          quantity: BuiltValueNullFieldError.checkNotNull(
            quantity,
            r'BundleSubItem',
            'quantity',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
