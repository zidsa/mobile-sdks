// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_bundle_offer.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ProductBundleOffer extends ProductBundleOffer {
  @override
  final num discountAmount;
  @override
  final num discountPercentage;
  @override
  final String id;
  @override
  final String name;
  @override
  final num priceAfterDiscount;
  @override
  final String priceAfterDiscountString;
  @override
  final BuiltList<VolumeDiscountTier>? tiers;

  factory _$ProductBundleOffer([
    void Function(ProductBundleOfferBuilder)? updates,
  ]) => (ProductBundleOfferBuilder()..update(updates))._build();

  _$ProductBundleOffer._({
    required this.discountAmount,
    required this.discountPercentage,
    required this.id,
    required this.name,
    required this.priceAfterDiscount,
    required this.priceAfterDiscountString,
    this.tiers,
  }) : super._();
  @override
  ProductBundleOffer rebuild(
    void Function(ProductBundleOfferBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  ProductBundleOfferBuilder toBuilder() =>
      ProductBundleOfferBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ProductBundleOffer &&
        discountAmount == other.discountAmount &&
        discountPercentage == other.discountPercentage &&
        id == other.id &&
        name == other.name &&
        priceAfterDiscount == other.priceAfterDiscount &&
        priceAfterDiscountString == other.priceAfterDiscountString &&
        tiers == other.tiers;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, discountAmount.hashCode);
    _$hash = $jc(_$hash, discountPercentage.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, priceAfterDiscount.hashCode);
    _$hash = $jc(_$hash, priceAfterDiscountString.hashCode);
    _$hash = $jc(_$hash, tiers.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ProductBundleOffer')
          ..add('discountAmount', discountAmount)
          ..add('discountPercentage', discountPercentage)
          ..add('id', id)
          ..add('name', name)
          ..add('priceAfterDiscount', priceAfterDiscount)
          ..add('priceAfterDiscountString', priceAfterDiscountString)
          ..add('tiers', tiers))
        .toString();
  }
}

class ProductBundleOfferBuilder
    implements Builder<ProductBundleOffer, ProductBundleOfferBuilder> {
  _$ProductBundleOffer? _$v;

  num? _discountAmount;
  num? get discountAmount => _$this._discountAmount;
  set discountAmount(num? discountAmount) =>
      _$this._discountAmount = discountAmount;

  num? _discountPercentage;
  num? get discountPercentage => _$this._discountPercentage;
  set discountPercentage(num? discountPercentage) =>
      _$this._discountPercentage = discountPercentage;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  num? _priceAfterDiscount;
  num? get priceAfterDiscount => _$this._priceAfterDiscount;
  set priceAfterDiscount(num? priceAfterDiscount) =>
      _$this._priceAfterDiscount = priceAfterDiscount;

  String? _priceAfterDiscountString;
  String? get priceAfterDiscountString => _$this._priceAfterDiscountString;
  set priceAfterDiscountString(String? priceAfterDiscountString) =>
      _$this._priceAfterDiscountString = priceAfterDiscountString;

  ListBuilder<VolumeDiscountTier>? _tiers;
  ListBuilder<VolumeDiscountTier> get tiers =>
      _$this._tiers ??= ListBuilder<VolumeDiscountTier>();
  set tiers(ListBuilder<VolumeDiscountTier>? tiers) => _$this._tiers = tiers;

  ProductBundleOfferBuilder() {
    ProductBundleOffer._defaults(this);
  }

  ProductBundleOfferBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _discountAmount = $v.discountAmount;
      _discountPercentage = $v.discountPercentage;
      _id = $v.id;
      _name = $v.name;
      _priceAfterDiscount = $v.priceAfterDiscount;
      _priceAfterDiscountString = $v.priceAfterDiscountString;
      _tiers = $v.tiers?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ProductBundleOffer other) {
    _$v = other as _$ProductBundleOffer;
  }

  @override
  void update(void Function(ProductBundleOfferBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ProductBundleOffer build() => _build();

  _$ProductBundleOffer _build() {
    _$ProductBundleOffer _$result;
    try {
      _$result =
          _$v ??
          _$ProductBundleOffer._(
            discountAmount: BuiltValueNullFieldError.checkNotNull(
              discountAmount,
              r'ProductBundleOffer',
              'discountAmount',
            ),
            discountPercentage: BuiltValueNullFieldError.checkNotNull(
              discountPercentage,
              r'ProductBundleOffer',
              'discountPercentage',
            ),
            id: BuiltValueNullFieldError.checkNotNull(
              id,
              r'ProductBundleOffer',
              'id',
            ),
            name: BuiltValueNullFieldError.checkNotNull(
              name,
              r'ProductBundleOffer',
              'name',
            ),
            priceAfterDiscount: BuiltValueNullFieldError.checkNotNull(
              priceAfterDiscount,
              r'ProductBundleOffer',
              'priceAfterDiscount',
            ),
            priceAfterDiscountString: BuiltValueNullFieldError.checkNotNull(
              priceAfterDiscountString,
              r'ProductBundleOffer',
              'priceAfterDiscountString',
            ),
            tiers: _tiers?.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'tiers';
        _tiers?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'ProductBundleOffer',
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
