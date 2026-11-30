// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_meta.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ProductMeta extends ProductMeta {
  @override
  final ProductBundleOffer? bundleOffer;

  factory _$ProductMeta([void Function(ProductMetaBuilder)? updates]) =>
      (ProductMetaBuilder()..update(updates))._build();

  _$ProductMeta._({this.bundleOffer}) : super._();
  @override
  ProductMeta rebuild(void Function(ProductMetaBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ProductMetaBuilder toBuilder() => ProductMetaBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ProductMeta && bundleOffer == other.bundleOffer;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, bundleOffer.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
      r'ProductMeta',
    )..add('bundleOffer', bundleOffer)).toString();
  }
}

class ProductMetaBuilder implements Builder<ProductMeta, ProductMetaBuilder> {
  _$ProductMeta? _$v;

  ProductBundleOfferBuilder? _bundleOffer;
  ProductBundleOfferBuilder get bundleOffer =>
      _$this._bundleOffer ??= ProductBundleOfferBuilder();
  set bundleOffer(ProductBundleOfferBuilder? bundleOffer) =>
      _$this._bundleOffer = bundleOffer;

  ProductMetaBuilder() {
    ProductMeta._defaults(this);
  }

  ProductMetaBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _bundleOffer = $v.bundleOffer?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ProductMeta other) {
    _$v = other as _$ProductMeta;
  }

  @override
  void update(void Function(ProductMetaBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ProductMeta build() => _build();

  _$ProductMeta _build() {
    _$ProductMeta _$result;
    try {
      _$result = _$v ?? _$ProductMeta._(bundleOffer: _bundleOffer?.build());
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'bundleOffer';
        _bundleOffer?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'ProductMeta',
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
