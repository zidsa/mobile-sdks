// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'logo.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$Logo extends Logo {
  @override
  final String? icon;
  @override
  final String? name;

  factory _$Logo([void Function(LogoBuilder)? updates]) =>
      (LogoBuilder()..update(updates))._build();

  _$Logo._({this.icon, this.name}) : super._();
  @override
  Logo rebuild(void Function(LogoBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  LogoBuilder toBuilder() => LogoBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is Logo && icon == other.icon && name == other.name;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, icon.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'Logo')
          ..add('icon', icon)
          ..add('name', name))
        .toString();
  }
}

class LogoBuilder implements Builder<Logo, LogoBuilder> {
  _$Logo? _$v;

  String? _icon;
  String? get icon => _$this._icon;
  set icon(String? icon) => _$this._icon = icon;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  LogoBuilder() {
    Logo._defaults(this);
  }

  LogoBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _icon = $v.icon;
      _name = $v.name;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(Logo other) {
    _$v = other as _$Logo;
  }

  @override
  void update(void Function(LogoBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  Logo build() => _build();

  _$Logo _build() {
    final _$result = _$v ?? _$Logo._(icon: icon, name: name);
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
