// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'store_colors.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$StoreColors extends StoreColors {
  @override
  final String? onPrimary;
  @override
  final String? onSecondary;
  @override
  final String? primary;
  @override
  final String? primaryVariant;
  @override
  final String? secondary;
  @override
  final String? secondaryVariant;

  factory _$StoreColors([void Function(StoreColorsBuilder)? updates]) =>
      (StoreColorsBuilder()..update(updates))._build();

  _$StoreColors._({
    this.onPrimary,
    this.onSecondary,
    this.primary,
    this.primaryVariant,
    this.secondary,
    this.secondaryVariant,
  }) : super._();
  @override
  StoreColors rebuild(void Function(StoreColorsBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  StoreColorsBuilder toBuilder() => StoreColorsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is StoreColors &&
        onPrimary == other.onPrimary &&
        onSecondary == other.onSecondary &&
        primary == other.primary &&
        primaryVariant == other.primaryVariant &&
        secondary == other.secondary &&
        secondaryVariant == other.secondaryVariant;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, onPrimary.hashCode);
    _$hash = $jc(_$hash, onSecondary.hashCode);
    _$hash = $jc(_$hash, primary.hashCode);
    _$hash = $jc(_$hash, primaryVariant.hashCode);
    _$hash = $jc(_$hash, secondary.hashCode);
    _$hash = $jc(_$hash, secondaryVariant.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'StoreColors')
          ..add('onPrimary', onPrimary)
          ..add('onSecondary', onSecondary)
          ..add('primary', primary)
          ..add('primaryVariant', primaryVariant)
          ..add('secondary', secondary)
          ..add('secondaryVariant', secondaryVariant))
        .toString();
  }
}

class StoreColorsBuilder implements Builder<StoreColors, StoreColorsBuilder> {
  _$StoreColors? _$v;

  String? _onPrimary;
  String? get onPrimary => _$this._onPrimary;
  set onPrimary(String? onPrimary) => _$this._onPrimary = onPrimary;

  String? _onSecondary;
  String? get onSecondary => _$this._onSecondary;
  set onSecondary(String? onSecondary) => _$this._onSecondary = onSecondary;

  String? _primary;
  String? get primary => _$this._primary;
  set primary(String? primary) => _$this._primary = primary;

  String? _primaryVariant;
  String? get primaryVariant => _$this._primaryVariant;
  set primaryVariant(String? primaryVariant) =>
      _$this._primaryVariant = primaryVariant;

  String? _secondary;
  String? get secondary => _$this._secondary;
  set secondary(String? secondary) => _$this._secondary = secondary;

  String? _secondaryVariant;
  String? get secondaryVariant => _$this._secondaryVariant;
  set secondaryVariant(String? secondaryVariant) =>
      _$this._secondaryVariant = secondaryVariant;

  StoreColorsBuilder() {
    StoreColors._defaults(this);
  }

  StoreColorsBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _onPrimary = $v.onPrimary;
      _onSecondary = $v.onSecondary;
      _primary = $v.primary;
      _primaryVariant = $v.primaryVariant;
      _secondary = $v.secondary;
      _secondaryVariant = $v.secondaryVariant;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(StoreColors other) {
    _$v = other as _$StoreColors;
  }

  @override
  void update(void Function(StoreColorsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  StoreColors build() => _build();

  _$StoreColors _build() {
    final _$result =
        _$v ??
        _$StoreColors._(
          onPrimary: onPrimary,
          onSecondary: onSecondary,
          primary: primary,
          primaryVariant: primaryVariant,
          secondary: secondary,
          secondaryVariant: secondaryVariant,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
