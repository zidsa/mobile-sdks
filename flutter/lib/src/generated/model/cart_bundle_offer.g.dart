// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cart_bundle_offer.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$CartBundleOffer extends CartBundleOffer {
  @override
  final String? bundleMode;
  @override
  final String? description;
  @override
  final num? discountTotal;
  @override
  final String? discountTotalString;
  @override
  final JsonObject? id;
  @override
  final String? name;
  @override
  final int? usageCount;

  factory _$CartBundleOffer([void Function(CartBundleOfferBuilder)? updates]) =>
      (CartBundleOfferBuilder()..update(updates))._build();

  _$CartBundleOffer._({
    this.bundleMode,
    this.description,
    this.discountTotal,
    this.discountTotalString,
    this.id,
    this.name,
    this.usageCount,
  }) : super._();
  @override
  CartBundleOffer rebuild(void Function(CartBundleOfferBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  CartBundleOfferBuilder toBuilder() => CartBundleOfferBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is CartBundleOffer &&
        bundleMode == other.bundleMode &&
        description == other.description &&
        discountTotal == other.discountTotal &&
        discountTotalString == other.discountTotalString &&
        id == other.id &&
        name == other.name &&
        usageCount == other.usageCount;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, bundleMode.hashCode);
    _$hash = $jc(_$hash, description.hashCode);
    _$hash = $jc(_$hash, discountTotal.hashCode);
    _$hash = $jc(_$hash, discountTotalString.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, usageCount.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'CartBundleOffer')
          ..add('bundleMode', bundleMode)
          ..add('description', description)
          ..add('discountTotal', discountTotal)
          ..add('discountTotalString', discountTotalString)
          ..add('id', id)
          ..add('name', name)
          ..add('usageCount', usageCount))
        .toString();
  }
}

class CartBundleOfferBuilder
    implements Builder<CartBundleOffer, CartBundleOfferBuilder> {
  _$CartBundleOffer? _$v;

  String? _bundleMode;
  String? get bundleMode => _$this._bundleMode;
  set bundleMode(String? bundleMode) => _$this._bundleMode = bundleMode;

  String? _description;
  String? get description => _$this._description;
  set description(String? description) => _$this._description = description;

  num? _discountTotal;
  num? get discountTotal => _$this._discountTotal;
  set discountTotal(num? discountTotal) =>
      _$this._discountTotal = discountTotal;

  String? _discountTotalString;
  String? get discountTotalString => _$this._discountTotalString;
  set discountTotalString(String? discountTotalString) =>
      _$this._discountTotalString = discountTotalString;

  JsonObject? _id;
  JsonObject? get id => _$this._id;
  set id(JsonObject? id) => _$this._id = id;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  int? _usageCount;
  int? get usageCount => _$this._usageCount;
  set usageCount(int? usageCount) => _$this._usageCount = usageCount;

  CartBundleOfferBuilder() {
    CartBundleOffer._defaults(this);
  }

  CartBundleOfferBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _bundleMode = $v.bundleMode;
      _description = $v.description;
      _discountTotal = $v.discountTotal;
      _discountTotalString = $v.discountTotalString;
      _id = $v.id;
      _name = $v.name;
      _usageCount = $v.usageCount;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(CartBundleOffer other) {
    _$v = other as _$CartBundleOffer;
  }

  @override
  void update(void Function(CartBundleOfferBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  CartBundleOffer build() => _build();

  _$CartBundleOffer _build() {
    final _$result =
        _$v ??
        _$CartBundleOffer._(
          bundleMode: bundleMode,
          description: description,
          discountTotal: discountTotal,
          discountTotalString: discountTotalString,
          id: id,
          name: name,
          usageCount: usageCount,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
