// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'volume_discount_nudge.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$VolumeDiscountNudge extends VolumeDiscountNudge {
  @override
  final String extraSavingString;
  @override
  final int quantity;

  factory _$VolumeDiscountNudge([
    void Function(VolumeDiscountNudgeBuilder)? updates,
  ]) => (VolumeDiscountNudgeBuilder()..update(updates))._build();

  _$VolumeDiscountNudge._({
    required this.extraSavingString,
    required this.quantity,
  }) : super._();
  @override
  VolumeDiscountNudge rebuild(
    void Function(VolumeDiscountNudgeBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  VolumeDiscountNudgeBuilder toBuilder() =>
      VolumeDiscountNudgeBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is VolumeDiscountNudge &&
        extraSavingString == other.extraSavingString &&
        quantity == other.quantity;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, extraSavingString.hashCode);
    _$hash = $jc(_$hash, quantity.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'VolumeDiscountNudge')
          ..add('extraSavingString', extraSavingString)
          ..add('quantity', quantity))
        .toString();
  }
}

class VolumeDiscountNudgeBuilder
    implements Builder<VolumeDiscountNudge, VolumeDiscountNudgeBuilder> {
  _$VolumeDiscountNudge? _$v;

  String? _extraSavingString;
  String? get extraSavingString => _$this._extraSavingString;
  set extraSavingString(String? extraSavingString) =>
      _$this._extraSavingString = extraSavingString;

  int? _quantity;
  int? get quantity => _$this._quantity;
  set quantity(int? quantity) => _$this._quantity = quantity;

  VolumeDiscountNudgeBuilder() {
    VolumeDiscountNudge._defaults(this);
  }

  VolumeDiscountNudgeBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _extraSavingString = $v.extraSavingString;
      _quantity = $v.quantity;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(VolumeDiscountNudge other) {
    _$v = other as _$VolumeDiscountNudge;
  }

  @override
  void update(void Function(VolumeDiscountNudgeBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  VolumeDiscountNudge build() => _build();

  _$VolumeDiscountNudge _build() {
    final _$result =
        _$v ??
        _$VolumeDiscountNudge._(
          extraSavingString: BuiltValueNullFieldError.checkNotNull(
            extraSavingString,
            r'VolumeDiscountNudge',
            'extraSavingString',
          ),
          quantity: BuiltValueNullFieldError.checkNotNull(
            quantity,
            r'VolumeDiscountNudge',
            'quantity',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
