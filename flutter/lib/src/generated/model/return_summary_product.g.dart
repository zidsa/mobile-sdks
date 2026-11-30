// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'return_summary_product.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ReturnSummaryProduct extends ReturnSummaryProduct {
  @override
  final int orderProductId;
  @override
  final int quantity;

  factory _$ReturnSummaryProduct([
    void Function(ReturnSummaryProductBuilder)? updates,
  ]) => (ReturnSummaryProductBuilder()..update(updates))._build();

  _$ReturnSummaryProduct._({
    required this.orderProductId,
    required this.quantity,
  }) : super._();
  @override
  ReturnSummaryProduct rebuild(
    void Function(ReturnSummaryProductBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  ReturnSummaryProductBuilder toBuilder() =>
      ReturnSummaryProductBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ReturnSummaryProduct &&
        orderProductId == other.orderProductId &&
        quantity == other.quantity;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, orderProductId.hashCode);
    _$hash = $jc(_$hash, quantity.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ReturnSummaryProduct')
          ..add('orderProductId', orderProductId)
          ..add('quantity', quantity))
        .toString();
  }
}

class ReturnSummaryProductBuilder
    implements Builder<ReturnSummaryProduct, ReturnSummaryProductBuilder> {
  _$ReturnSummaryProduct? _$v;

  int? _orderProductId;
  int? get orderProductId => _$this._orderProductId;
  set orderProductId(int? orderProductId) =>
      _$this._orderProductId = orderProductId;

  int? _quantity;
  int? get quantity => _$this._quantity;
  set quantity(int? quantity) => _$this._quantity = quantity;

  ReturnSummaryProductBuilder() {
    ReturnSummaryProduct._defaults(this);
  }

  ReturnSummaryProductBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _orderProductId = $v.orderProductId;
      _quantity = $v.quantity;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ReturnSummaryProduct other) {
    _$v = other as _$ReturnSummaryProduct;
  }

  @override
  void update(void Function(ReturnSummaryProductBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ReturnSummaryProduct build() => _build();

  _$ReturnSummaryProduct _build() {
    final _$result =
        _$v ??
        _$ReturnSummaryProduct._(
          orderProductId: BuiltValueNullFieldError.checkNotNull(
            orderProductId,
            r'ReturnSummaryProduct',
            'orderProductId',
          ),
          quantity: BuiltValueNullFieldError.checkNotNull(
            quantity,
            r'ReturnSummaryProduct',
            'quantity',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
