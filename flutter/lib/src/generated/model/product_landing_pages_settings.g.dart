// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_landing_pages_settings.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ProductLandingPagesSettings extends ProductLandingPagesSettings {
  @override
  final bool? isEnabled;

  factory _$ProductLandingPagesSettings([
    void Function(ProductLandingPagesSettingsBuilder)? updates,
  ]) => (ProductLandingPagesSettingsBuilder()..update(updates))._build();

  _$ProductLandingPagesSettings._({this.isEnabled}) : super._();
  @override
  ProductLandingPagesSettings rebuild(
    void Function(ProductLandingPagesSettingsBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  ProductLandingPagesSettingsBuilder toBuilder() =>
      ProductLandingPagesSettingsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ProductLandingPagesSettings && isEnabled == other.isEnabled;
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
      r'ProductLandingPagesSettings',
    )..add('isEnabled', isEnabled)).toString();
  }
}

class ProductLandingPagesSettingsBuilder
    implements
        Builder<
          ProductLandingPagesSettings,
          ProductLandingPagesSettingsBuilder
        > {
  _$ProductLandingPagesSettings? _$v;

  bool? _isEnabled;
  bool? get isEnabled => _$this._isEnabled;
  set isEnabled(bool? isEnabled) => _$this._isEnabled = isEnabled;

  ProductLandingPagesSettingsBuilder() {
    ProductLandingPagesSettings._defaults(this);
  }

  ProductLandingPagesSettingsBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _isEnabled = $v.isEnabled;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ProductLandingPagesSettings other) {
    _$v = other as _$ProductLandingPagesSettings;
  }

  @override
  void update(void Function(ProductLandingPagesSettingsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ProductLandingPagesSettings build() => _build();

  _$ProductLandingPagesSettings _build() {
    final _$result =
        _$v ?? _$ProductLandingPagesSettings._(isEnabled: isEnabled);
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
