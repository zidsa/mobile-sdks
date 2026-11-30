// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_purchase_check_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ProductPurchaseCheckResponse extends ProductPurchaseCheckResponse {
  @override
  final bool boughtThisItem;
  @override
  final String productId;

  factory _$ProductPurchaseCheckResponse([
    void Function(ProductPurchaseCheckResponseBuilder)? updates,
  ]) => (ProductPurchaseCheckResponseBuilder()..update(updates))._build();

  _$ProductPurchaseCheckResponse._({
    required this.boughtThisItem,
    required this.productId,
  }) : super._();
  @override
  ProductPurchaseCheckResponse rebuild(
    void Function(ProductPurchaseCheckResponseBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  ProductPurchaseCheckResponseBuilder toBuilder() =>
      ProductPurchaseCheckResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ProductPurchaseCheckResponse &&
        boughtThisItem == other.boughtThisItem &&
        productId == other.productId;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, boughtThisItem.hashCode);
    _$hash = $jc(_$hash, productId.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ProductPurchaseCheckResponse')
          ..add('boughtThisItem', boughtThisItem)
          ..add('productId', productId))
        .toString();
  }
}

class ProductPurchaseCheckResponseBuilder
    implements
        Builder<
          ProductPurchaseCheckResponse,
          ProductPurchaseCheckResponseBuilder
        > {
  _$ProductPurchaseCheckResponse? _$v;

  bool? _boughtThisItem;
  bool? get boughtThisItem => _$this._boughtThisItem;
  set boughtThisItem(bool? boughtThisItem) =>
      _$this._boughtThisItem = boughtThisItem;

  String? _productId;
  String? get productId => _$this._productId;
  set productId(String? productId) => _$this._productId = productId;

  ProductPurchaseCheckResponseBuilder() {
    ProductPurchaseCheckResponse._defaults(this);
  }

  ProductPurchaseCheckResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _boughtThisItem = $v.boughtThisItem;
      _productId = $v.productId;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ProductPurchaseCheckResponse other) {
    _$v = other as _$ProductPurchaseCheckResponse;
  }

  @override
  void update(void Function(ProductPurchaseCheckResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ProductPurchaseCheckResponse build() => _build();

  _$ProductPurchaseCheckResponse _build() {
    final _$result =
        _$v ??
        _$ProductPurchaseCheckResponse._(
          boughtThisItem: BuiltValueNullFieldError.checkNotNull(
            boughtThisItem,
            r'ProductPurchaseCheckResponse',
            'boughtThisItem',
          ),
          productId: BuiltValueNullFieldError.checkNotNull(
            productId,
            r'ProductPurchaseCheckResponse',
            'productId',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
