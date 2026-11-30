// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_script.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$AppScript extends AppScript {
  @override
  final JsonObject? id;
  @override
  final JsonObject? src;

  factory _$AppScript([void Function(AppScriptBuilder)? updates]) =>
      (AppScriptBuilder()..update(updates))._build();

  _$AppScript._({this.id, this.src}) : super._();
  @override
  AppScript rebuild(void Function(AppScriptBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  AppScriptBuilder toBuilder() => AppScriptBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AppScript && id == other.id && src == other.src;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, src.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'AppScript')
          ..add('id', id)
          ..add('src', src))
        .toString();
  }
}

class AppScriptBuilder implements Builder<AppScript, AppScriptBuilder> {
  _$AppScript? _$v;

  JsonObject? _id;
  JsonObject? get id => _$this._id;
  set id(JsonObject? id) => _$this._id = id;

  JsonObject? _src;
  JsonObject? get src => _$this._src;
  set src(JsonObject? src) => _$this._src = src;

  AppScriptBuilder() {
    AppScript._defaults(this);
  }

  AppScriptBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _src = $v.src;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(AppScript other) {
    _$v = other as _$AppScript;
  }

  @override
  void update(void Function(AppScriptBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AppScript build() => _build();

  _$AppScript _build() {
    final _$result = _$v ?? _$AppScript._(id: id, src: src);
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
