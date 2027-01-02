// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'volume_discount_tier.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$VolumeDiscountTier extends VolumeDiscountTier {
  @override
  final num discountPercentage;
  @override
  final VolumeDiscountNudge? nudge;
  @override
  final int quantity;
  @override
  final String setPriceAfterString;
  @override
  final String setPriceBeforeString;

  factory _$VolumeDiscountTier([
    void Function(VolumeDiscountTierBuilder)? updates,
  ]) => (VolumeDiscountTierBuilder()..update(updates))._build();

  _$VolumeDiscountTier._({
    required this.discountPercentage,
    this.nudge,
    required this.quantity,
    required this.setPriceAfterString,
    required this.setPriceBeforeString,
  }) : super._();
  @override
  VolumeDiscountTier rebuild(
    void Function(VolumeDiscountTierBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  VolumeDiscountTierBuilder toBuilder() =>
      VolumeDiscountTierBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is VolumeDiscountTier &&
        discountPercentage == other.discountPercentage &&
        nudge == other.nudge &&
        quantity == other.quantity &&
        setPriceAfterString == other.setPriceAfterString &&
        setPriceBeforeString == other.setPriceBeforeString;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, discountPercentage.hashCode);
    _$hash = $jc(_$hash, nudge.hashCode);
    _$hash = $jc(_$hash, quantity.hashCode);
    _$hash = $jc(_$hash, setPriceAfterString.hashCode);
    _$hash = $jc(_$hash, setPriceBeforeString.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'VolumeDiscountTier')
          ..add('discountPercentage', discountPercentage)
          ..add('nudge', nudge)
          ..add('quantity', quantity)
          ..add('setPriceAfterString', setPriceAfterString)
          ..add('setPriceBeforeString', setPriceBeforeString))
        .toString();
  }
}

class VolumeDiscountTierBuilder
    implements Builder<VolumeDiscountTier, VolumeDiscountTierBuilder> {
  _$VolumeDiscountTier? _$v;

  num? _discountPercentage;
  num? get discountPercentage => _$this._discountPercentage;
  set discountPercentage(num? discountPercentage) =>
      _$this._discountPercentage = discountPercentage;

  VolumeDiscountNudgeBuilder? _nudge;
  VolumeDiscountNudgeBuilder get nudge =>
      _$this._nudge ??= VolumeDiscountNudgeBuilder();
  set nudge(VolumeDiscountNudgeBuilder? nudge) => _$this._nudge = nudge;

  int? _quantity;
  int? get quantity => _$this._quantity;
  set quantity(int? quantity) => _$this._quantity = quantity;

  String? _setPriceAfterString;
  String? get setPriceAfterString => _$this._setPriceAfterString;
  set setPriceAfterString(String? setPriceAfterString) =>
      _$this._setPriceAfterString = setPriceAfterString;

  String? _setPriceBeforeString;
  String? get setPriceBeforeString => _$this._setPriceBeforeString;
  set setPriceBeforeString(String? setPriceBeforeString) =>
      _$this._setPriceBeforeString = setPriceBeforeString;

  VolumeDiscountTierBuilder() {
    VolumeDiscountTier._defaults(this);
  }

  VolumeDiscountTierBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _discountPercentage = $v.discountPercentage;
      _nudge = $v.nudge?.toBuilder();
      _quantity = $v.quantity;
      _setPriceAfterString = $v.setPriceAfterString;
      _setPriceBeforeString = $v.setPriceBeforeString;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(VolumeDiscountTier other) {
    _$v = other as _$VolumeDiscountTier;
  }

  @override
  void update(void Function(VolumeDiscountTierBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  VolumeDiscountTier build() => _build();

  _$VolumeDiscountTier _build() {
    _$VolumeDiscountTier _$result;
    try {
      _$result =
          _$v ??
          _$VolumeDiscountTier._(
            discountPercentage: BuiltValueNullFieldError.checkNotNull(
              discountPercentage,
              r'VolumeDiscountTier',
              'discountPercentage',
            ),
            nudge: _nudge?.build(),
            quantity: BuiltValueNullFieldError.checkNotNull(
              quantity,
              r'VolumeDiscountTier',
              'quantity',
            ),
            setPriceAfterString: BuiltValueNullFieldError.checkNotNull(
              setPriceAfterString,
              r'VolumeDiscountTier',
              'setPriceAfterString',
            ),
            setPriceBeforeString: BuiltValueNullFieldError.checkNotNull(
              setPriceBeforeString,
              r'VolumeDiscountTier',
              'setPriceBeforeString',
            ),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'nudge';
        _nudge?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'VolumeDiscountTier',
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
