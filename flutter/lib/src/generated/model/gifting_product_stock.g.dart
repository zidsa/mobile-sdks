// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'gifting_product_stock.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$GiftingProductStock extends GiftingProductStock {
  @override
  final int? available;
  @override
  final bool? isInfinite;

  factory _$GiftingProductStock([
    void Function(GiftingProductStockBuilder)? updates,
  ]) => (GiftingProductStockBuilder()..update(updates))._build();

  _$GiftingProductStock._({this.available, this.isInfinite}) : super._();
  @override
  GiftingProductStock rebuild(
    void Function(GiftingProductStockBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  GiftingProductStockBuilder toBuilder() =>
      GiftingProductStockBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GiftingProductStock &&
        available == other.available &&
        isInfinite == other.isInfinite;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, available.hashCode);
    _$hash = $jc(_$hash, isInfinite.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GiftingProductStock')
          ..add('available', available)
          ..add('isInfinite', isInfinite))
        .toString();
  }
}

class GiftingProductStockBuilder
    implements Builder<GiftingProductStock, GiftingProductStockBuilder> {
  _$GiftingProductStock? _$v;

  int? _available;
  int? get available => _$this._available;
  set available(int? available) => _$this._available = available;

  bool? _isInfinite;
  bool? get isInfinite => _$this._isInfinite;
  set isInfinite(bool? isInfinite) => _$this._isInfinite = isInfinite;

  GiftingProductStockBuilder() {
    GiftingProductStock._defaults(this);
  }

  GiftingProductStockBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _available = $v.available;
      _isInfinite = $v.isInfinite;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GiftingProductStock other) {
    _$v = other as _$GiftingProductStock;
  }

  @override
  void update(void Function(GiftingProductStockBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GiftingProductStock build() => _build();

  _$GiftingProductStock _build() {
    final _$result =
        _$v ??
        _$GiftingProductStock._(available: available, isInfinite: isInfinite);
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
