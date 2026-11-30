// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'return_configuration_product.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ReturnConfigurationProduct extends ReturnConfigurationProduct {
  @override
  final bool isReturnable;
  @override
  final String name;
  @override
  final ReturnNotReturnableReason? notReturnableReason;
  @override
  final int orderProductId;
  @override
  final String productId;
  @override
  final ReturnProductImage? productImage;
  @override
  final int quantity;
  @override
  final num total;
  @override
  final String totalString;
  @override
  final num unitPrice;
  @override
  final String unitPriceString;
  @override
  final DateTime? windowEndsAt;

  factory _$ReturnConfigurationProduct([
    void Function(ReturnConfigurationProductBuilder)? updates,
  ]) => (ReturnConfigurationProductBuilder()..update(updates))._build();

  _$ReturnConfigurationProduct._({
    required this.isReturnable,
    required this.name,
    this.notReturnableReason,
    required this.orderProductId,
    required this.productId,
    this.productImage,
    required this.quantity,
    required this.total,
    required this.totalString,
    required this.unitPrice,
    required this.unitPriceString,
    this.windowEndsAt,
  }) : super._();
  @override
  ReturnConfigurationProduct rebuild(
    void Function(ReturnConfigurationProductBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  ReturnConfigurationProductBuilder toBuilder() =>
      ReturnConfigurationProductBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ReturnConfigurationProduct &&
        isReturnable == other.isReturnable &&
        name == other.name &&
        notReturnableReason == other.notReturnableReason &&
        orderProductId == other.orderProductId &&
        productId == other.productId &&
        productImage == other.productImage &&
        quantity == other.quantity &&
        total == other.total &&
        totalString == other.totalString &&
        unitPrice == other.unitPrice &&
        unitPriceString == other.unitPriceString &&
        windowEndsAt == other.windowEndsAt;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, isReturnable.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, notReturnableReason.hashCode);
    _$hash = $jc(_$hash, orderProductId.hashCode);
    _$hash = $jc(_$hash, productId.hashCode);
    _$hash = $jc(_$hash, productImage.hashCode);
    _$hash = $jc(_$hash, quantity.hashCode);
    _$hash = $jc(_$hash, total.hashCode);
    _$hash = $jc(_$hash, totalString.hashCode);
    _$hash = $jc(_$hash, unitPrice.hashCode);
    _$hash = $jc(_$hash, unitPriceString.hashCode);
    _$hash = $jc(_$hash, windowEndsAt.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ReturnConfigurationProduct')
          ..add('isReturnable', isReturnable)
          ..add('name', name)
          ..add('notReturnableReason', notReturnableReason)
          ..add('orderProductId', orderProductId)
          ..add('productId', productId)
          ..add('productImage', productImage)
          ..add('quantity', quantity)
          ..add('total', total)
          ..add('totalString', totalString)
          ..add('unitPrice', unitPrice)
          ..add('unitPriceString', unitPriceString)
          ..add('windowEndsAt', windowEndsAt))
        .toString();
  }
}

class ReturnConfigurationProductBuilder
    implements
        Builder<ReturnConfigurationProduct, ReturnConfigurationProductBuilder> {
  _$ReturnConfigurationProduct? _$v;

  bool? _isReturnable;
  bool? get isReturnable => _$this._isReturnable;
  set isReturnable(bool? isReturnable) => _$this._isReturnable = isReturnable;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  ReturnNotReturnableReasonBuilder? _notReturnableReason;
  ReturnNotReturnableReasonBuilder get notReturnableReason =>
      _$this._notReturnableReason ??= ReturnNotReturnableReasonBuilder();
  set notReturnableReason(
    ReturnNotReturnableReasonBuilder? notReturnableReason,
  ) => _$this._notReturnableReason = notReturnableReason;

  int? _orderProductId;
  int? get orderProductId => _$this._orderProductId;
  set orderProductId(int? orderProductId) =>
      _$this._orderProductId = orderProductId;

  String? _productId;
  String? get productId => _$this._productId;
  set productId(String? productId) => _$this._productId = productId;

  ReturnProductImageBuilder? _productImage;
  ReturnProductImageBuilder get productImage =>
      _$this._productImage ??= ReturnProductImageBuilder();
  set productImage(ReturnProductImageBuilder? productImage) =>
      _$this._productImage = productImage;

  int? _quantity;
  int? get quantity => _$this._quantity;
  set quantity(int? quantity) => _$this._quantity = quantity;

  num? _total;
  num? get total => _$this._total;
  set total(num? total) => _$this._total = total;

  String? _totalString;
  String? get totalString => _$this._totalString;
  set totalString(String? totalString) => _$this._totalString = totalString;

  num? _unitPrice;
  num? get unitPrice => _$this._unitPrice;
  set unitPrice(num? unitPrice) => _$this._unitPrice = unitPrice;

  String? _unitPriceString;
  String? get unitPriceString => _$this._unitPriceString;
  set unitPriceString(String? unitPriceString) =>
      _$this._unitPriceString = unitPriceString;

  DateTime? _windowEndsAt;
  DateTime? get windowEndsAt => _$this._windowEndsAt;
  set windowEndsAt(DateTime? windowEndsAt) =>
      _$this._windowEndsAt = windowEndsAt;

  ReturnConfigurationProductBuilder() {
    ReturnConfigurationProduct._defaults(this);
  }

  ReturnConfigurationProductBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _isReturnable = $v.isReturnable;
      _name = $v.name;
      _notReturnableReason = $v.notReturnableReason?.toBuilder();
      _orderProductId = $v.orderProductId;
      _productId = $v.productId;
      _productImage = $v.productImage?.toBuilder();
      _quantity = $v.quantity;
      _total = $v.total;
      _totalString = $v.totalString;
      _unitPrice = $v.unitPrice;
      _unitPriceString = $v.unitPriceString;
      _windowEndsAt = $v.windowEndsAt;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ReturnConfigurationProduct other) {
    _$v = other as _$ReturnConfigurationProduct;
  }

  @override
  void update(void Function(ReturnConfigurationProductBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ReturnConfigurationProduct build() => _build();

  _$ReturnConfigurationProduct _build() {
    _$ReturnConfigurationProduct _$result;
    try {
      _$result =
          _$v ??
          _$ReturnConfigurationProduct._(
            isReturnable: BuiltValueNullFieldError.checkNotNull(
              isReturnable,
              r'ReturnConfigurationProduct',
              'isReturnable',
            ),
            name: BuiltValueNullFieldError.checkNotNull(
              name,
              r'ReturnConfigurationProduct',
              'name',
            ),
            notReturnableReason: _notReturnableReason?.build(),
            orderProductId: BuiltValueNullFieldError.checkNotNull(
              orderProductId,
              r'ReturnConfigurationProduct',
              'orderProductId',
            ),
            productId: BuiltValueNullFieldError.checkNotNull(
              productId,
              r'ReturnConfigurationProduct',
              'productId',
            ),
            productImage: _productImage?.build(),
            quantity: BuiltValueNullFieldError.checkNotNull(
              quantity,
              r'ReturnConfigurationProduct',
              'quantity',
            ),
            total: BuiltValueNullFieldError.checkNotNull(
              total,
              r'ReturnConfigurationProduct',
              'total',
            ),
            totalString: BuiltValueNullFieldError.checkNotNull(
              totalString,
              r'ReturnConfigurationProduct',
              'totalString',
            ),
            unitPrice: BuiltValueNullFieldError.checkNotNull(
              unitPrice,
              r'ReturnConfigurationProduct',
              'unitPrice',
            ),
            unitPriceString: BuiltValueNullFieldError.checkNotNull(
              unitPriceString,
              r'ReturnConfigurationProduct',
              'unitPriceString',
            ),
            windowEndsAt: windowEndsAt,
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'notReturnableReason';
        _notReturnableReason?.build();

        _$failedField = 'productImage';
        _productImage?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'ReturnConfigurationProduct',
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
