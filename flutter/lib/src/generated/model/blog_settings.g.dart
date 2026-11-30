// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'blog_settings.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$BlogSettings extends BlogSettings {
  @override
  final bool? isEnabled;

  factory _$BlogSettings([void Function(BlogSettingsBuilder)? updates]) =>
      (BlogSettingsBuilder()..update(updates))._build();

  _$BlogSettings._({this.isEnabled}) : super._();
  @override
  BlogSettings rebuild(void Function(BlogSettingsBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  BlogSettingsBuilder toBuilder() => BlogSettingsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is BlogSettings && isEnabled == other.isEnabled;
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
      r'BlogSettings',
    )..add('isEnabled', isEnabled)).toString();
  }
}

class BlogSettingsBuilder
    implements Builder<BlogSettings, BlogSettingsBuilder> {
  _$BlogSettings? _$v;

  bool? _isEnabled;
  bool? get isEnabled => _$this._isEnabled;
  set isEnabled(bool? isEnabled) => _$this._isEnabled = isEnabled;

  BlogSettingsBuilder() {
    BlogSettings._defaults(this);
  }

  BlogSettingsBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _isEnabled = $v.isEnabled;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(BlogSettings other) {
    _$v = other as _$BlogSettings;
  }

  @override
  void update(void Function(BlogSettingsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  BlogSettings build() => _build();

  _$BlogSettings _build() {
    final _$result = _$v ?? _$BlogSettings._(isEnabled: isEnabled);
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
