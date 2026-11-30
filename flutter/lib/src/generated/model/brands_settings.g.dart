// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'brands_settings.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$BrandsSettings extends BrandsSettings {
  @override
  final bool? isEnabled;

  factory _$BrandsSettings([void Function(BrandsSettingsBuilder)? updates]) =>
      (BrandsSettingsBuilder()..update(updates))._build();

  _$BrandsSettings._({this.isEnabled}) : super._();
  @override
  BrandsSettings rebuild(void Function(BrandsSettingsBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  BrandsSettingsBuilder toBuilder() => BrandsSettingsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is BrandsSettings && isEnabled == other.isEnabled;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, isEnabled.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
      r'BrandsSettings',
    )..add('isEnabled', isEnabled)).toString();
  }
}

class BrandsSettingsBuilder
    implements Builder<BrandsSettings, BrandsSettingsBuilder> {
  _$BrandsSettings? _$v;

  bool? _isEnabled;
  bool? get isEnabled => _$this._isEnabled;
  set isEnabled(bool? isEnabled) => _$this._isEnabled = isEnabled;

  BrandsSettingsBuilder() {
    BrandsSettings._defaults(this);
  }

  BrandsSettingsBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _isEnabled = $v.isEnabled;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(BrandsSettings other) {
    _$v = other as _$BrandsSettings;
  }

  @override
  void update(void Function(BrandsSettingsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  BrandsSettings build() => _build();

  _$BrandsSettings _build() {
    final _$result = _$v ?? _$BrandsSettings._(isEnabled: isEnabled);
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
